import asyncio
import websockets
import json
import cv2
import numpy as np
import requests
import torch
import torch.nn as nn
import base64
import time

# ================= MODEL =================
class FaceModel(nn.Module):
    def __init__(self):
        super().__init__()
        self.conv = nn.Sequential(
            nn.Conv2d(1, 32, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
            nn.Conv2d(32, 64, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2),
            nn.Conv2d(64, 128, 3, padding=1), nn.ReLU(), nn.MaxPool2d(2)
        )
        self.fc = nn.Sequential(
            nn.Flatten(),
            nn.Linear(128 * 12 * 12, 256), nn.ReLU(),
            nn.Linear(256, 128)
        )

    def forward(self, x):
        x = self.conv(x)
        x = self.fc(x)
        x = x / torch.norm(x, dim=1, keepdim=True)
        return x

print("🔄 Loading model...")
model = FaceModel()
model.load_state_dict(torch.load("model.pt", map_location="cpu"))
model.eval()
print("✅ Model ready")

# ================= GLOBAL =================
face_cascade = cv2.CascadeClassifier(
    cv2.data.haarcascades + 'haarcascade_frontalface_default.xml'
)

faces_db = []
clients = set()

running = False
cap = None

# ================= LOAD DB =================
def load_faces():
    global faces_db
    try:
        res = requests.get("http://localhost:5030/api/members/faces")
        data = res.json()

        faces_db = []
        for item in data:
            enc = np.array(item["encoding"], dtype=np.float32)
            enc = enc / np.linalg.norm(enc)

            faces_db.append({
                "phone": item["phone"],
                "encoding": enc
            })

        print("✅ Loaded", len(faces_db), "faces")

    except Exception as e:
        print("❌ Load faces error:", e)

# ================= ENCODE =================
def encode_face(face):
    try:
        face = cv2.resize(face, (100, 100))
        gray = cv2.cvtColor(face, cv2.COLOR_BGR2GRAY)

        img = gray.astype(np.float32) / 255.0
        img = torch.tensor(img).unsqueeze(0).unsqueeze(0)

        with torch.no_grad():
            emb = model(img)

        emb = emb.squeeze().numpy()

        if np.isnan(emb).any():
            return None

        return emb
    except:
        return None

# ================= FIND =================
def find_user(emb, threshold=0.13):
    best_user = None
    best_dist = 999

    for user in faces_db:
        dist = np.linalg.norm(user["encoding"] - emb)

        if dist < best_dist:
            best_dist = dist
            best_user = user

    print("DIST:", best_dist)

    if best_dist < threshold:
        return best_user, best_dist

    return None, best_dist

# ================= SAFE SEND =================
async def safe_send(ws, data):
    try:
        await ws.send(data)
        return True
    except:
        return False

# ================= CROP =================
def crop_face(img, x, y, w, h):
    pad = int(w * 0.3)

    x1 = max(0, x - pad)
    y1 = max(0, y - pad)
    x2 = min(img.shape[1], x + w + pad)
    y2 = min(img.shape[0], y + h + pad)

    return img[y1:y2, x1:x2]

# ================= CAMERA LOOP =================
async def camera_loop():
    global running, cap

    last_frame_time = 0
    last_checkin_time = 0

    stable_start = None
    last_box = None

    STABLE_TIME = 0.8
    COOLDOWN = 1.2

    last_result_time = 0
    RESULT_LOCK = 2.0

    while True:
        # ✅ GIỮ NGUYÊN LOGIC GỐC
        if not running or cap is None:
            await asyncio.sleep(0.1)
            continue

        ret, frame = cap.read()
        if not ret:
            continue

        frame = cv2.resize(frame, (640, 480))
        h_frame, w_frame = frame.shape[:2]
        now = time.time()

        # ===== STREAM =====
        if now - last_frame_time > 0.05:
            _, buffer = cv2.imencode('.jpg', frame)
            frame_base64 = base64.b64encode(buffer).decode('utf-8')

            msg = json.dumps({
                "type": "frame",
                "image": f"data:image/jpeg;base64,{frame_base64}"
            })

            dead = []
            for ws in list(clients):
                if not await safe_send(ws, msg):
                    dead.append(ws)

            for ws in dead:
                clients.discard(ws)

            last_frame_time = now

        # ===== DETECT =====
        gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
        faces = face_cascade.detectMultiScale(gray, 1.3, 5)

        if len(faces) == 0:
            stable_start = None
            last_box = None
            await asyncio.sleep(0.01)
            continue

        (x, y, w, h) = faces[0]

        cx = x + w/2
        cy = y + h/2

        if abs(cx - w_frame/2) > w_frame*0.25 or abs(cy - h_frame/2) > h_frame*0.25:
            stable_start = None
            last_box = None
            await asyncio.sleep(0.01)
            continue

        ratio = (w*h)/(w_frame*h_frame)

        if ratio < 0.02 or ratio > 0.5:
            stable_start = None
            last_box = None
            await asyncio.sleep(0.01)
            continue

        # ===== STABLE =====
        if last_box is None:
            last_box = (x, y)
            stable_start = now
            continue

        move = ((x-last_box[0])**2 + (y-last_box[1])**2)**0.5

        if move > 25:
            last_box = (x, y)
            stable_start = now
            continue

        if now - stable_start < STABLE_TIME:
            continue

        # ===== COOLDOWN =====
        if now - last_checkin_time < COOLDOWN:
            continue

        if now - last_result_time < RESULT_LOCK:
            continue

        # ===== SCAN =====
        face = crop_face(frame, x, y, w, h)
        emb = encode_face(face)

        if emb is not None:
            user, dist = find_user(emb)

            if user:
                msg = {
                    "status": "recognized",
                    "phone": user["phone"],
                    "dist": float(dist)
                }

                # 🔥 THÊM ĐOẠN NÀY (LƯU DB)
                try:
                    res = requests.post("http://localhost:5030/api/checkin", json={
                        "phone": user["phone"],
                        "deviceId": 1,
                        "confidence": float(dist),
                        "imagePath": None
                    })

                    print("CHECKIN STATUS:", res.status_code)
                    print("CHECKIN RESPONSE:", res.text)

                except Exception as e:
                    print("CHECKIN ERROR:", e)
            else:
                msg = {
                    "status": "unknown",
                    "dist": float(dist)
                }

            for ws in list(clients):
                await safe_send(ws, json.dumps(msg))

            last_result_time = now
            last_checkin_time = now

        stable_start = None
        last_box = None

        await asyncio.sleep(0.3)

# ================= WS =================
async def handler(ws):
    global running, cap

    clients.add(ws)

    try:
        async for message in ws:
            data = json.loads(message)
            action = data.get("action")

            # ✅ FIX DUY NHẤT: KHÔNG PHỤ THUỘC CLIENT
            if action == "start_camera":
                if not running:
                    if cap is None:
                        cap = cv2.VideoCapture(data.get("deviceIndex", 0))
                        print("🎥 START CAMERA")

                    running = True
                    print("▶️ START SCAN")

            elif action == "stop_camera":
                running = False

                if cap is not None:
                    cap.release()
                    cap = None
                    print("🛑 STOP CAMERA")

            elif action == "reload":
                load_faces()

            elif action == "encode":
                try:
                    img_base64 = data["image"].split(",")[1]
                    img_bytes = base64.b64decode(img_base64)

                    np_arr = np.frombuffer(img_bytes, np.uint8)
                    img = cv2.imdecode(np_arr, cv2.IMREAD_COLOR)

                    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
                    faces = face_cascade.detectMultiScale(gray, 1.3, 5)

                    if len(faces) == 0:
                        await ws.send(json.dumps({"type": "error"}))
                        continue

                    (x, y, w, h) = faces[0]

                    h_img, w_img = img.shape[:2]

                    cx = x + w/2
                    cy = y + h/2

                    if abs(cx - w_img/2) > w_img*0.25 or abs(cy - h_img/2) > h_img*0.25:
                        await ws.send(json.dumps({"type": "error"}))
                        continue

                    ratio = (w*h)/(w_img*h_img)

                    if ratio < 0.02 or ratio > 0.5:
                        await ws.send(json.dumps({"type": "error"}))
                        continue

                    face = crop_face(img, x, y, w, h)
                    emb = encode_face(face)

                    if emb is not None:
                        await ws.send(json.dumps({
                            "type": "encoding",
                            "encoding": emb.tolist()
                        }))
                    else:
                        await ws.send(json.dumps({"type": "error"}))

                except:
                    await ws.send(json.dumps({"type": "error"}))

    finally:
        # ❗ CHỈ remove client, KHÔNG ĐỤNG CAMERA
        clients.discard(ws)

# ================= MAIN =================
async def main():
    load_faces()
    asyncio.create_task(camera_loop())

    async with websockets.serve(handler, "0.0.0.0", 8765):
        print("🚀 WS running...")
        await asyncio.Future()

if __name__ == "__main__":
    asyncio.run(main())
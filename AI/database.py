import requests
import numpy as np

API = "http://localhost:5030/api/members/faces"

known_faces = []

# ================= LOAD =================
def load_faces():
    global known_faces

    print("Calling API:", API)

    try:
        res = requests.get(API, timeout=5)

        if res.status_code != 200:
            print("❌ API error:", res.status_code)
            print(res.text)
            return

        data = res.json()

        if not isinstance(data, list):
            print("❌ API format wrong")
            return

        new_faces = []

        for x in data:
            try:
                emb = np.array(x["encoding"], dtype=np.float32)

                # 🔥 NORMALIZE NGAY TỪ ĐẦU
                norm = np.linalg.norm(emb)
                if norm == 0:
                    continue
                emb = emb / norm

                new_faces.append({
                    "phone": x["phone"],
                    "embedding": emb
                })

            except Exception as e:
                print("⚠️ Skip invalid row:", x)

        known_faces = new_faces

        print(f"✅ Loaded {len(known_faces)} faces")

    except Exception as e:
        print("❌ Load faces error:", e)


# ================= FIND =================
def find_user(emb):
    global known_faces

    if len(known_faces) == 0:
        print("No faces in DB ❌")
        return None

    # 🔥 normalize input
    norm = np.linalg.norm(emb)
    if norm == 0:
        return None
    emb = emb / norm

    best_user = None
    best_sim = -1

    print("----COMPARE----")

    for f in known_faces:
        ref = f["embedding"]

        # 🔥 cosine similarity
        sim = np.dot(emb, ref)

        print(f["phone"], "SIM =", round(sim, 4))

        if sim > best_sim:
            best_sim = sim
            best_user = f

    print("BEST SIM:", round(best_sim, 4))

    # 🔥 THRESHOLD CHUẨN (QUAN TRỌNG)
    if best_sim > 0.4:
        print("MATCH ✅")
        return best_user
    else:
        print("UNKNOWN ❌")
        return None
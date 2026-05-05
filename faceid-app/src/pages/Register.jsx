import { useEffect, useRef, useState } from "react";

function Register() {
    const videoRef = useRef(null);
    const canvasRef = useRef(null);
    const wsRef = useRef(null);
    const imageRef = useRef(null);
    const streamRef = useRef(null);

    const isSavingRef = useRef(false);
    const hasEncodedRef = useRef(false);
    const formRef = useRef(null); // 🔥 FIX CHÍNH

    const [devices, setDevices] = useState([]);
    const [selectedDevice, setSelectedDevice] = useState("");

    const [isRunning, setIsRunning] = useState(false);
    const [image, setImage] = useState(null);

    const [status, setStatus] = useState("");
    const [loading, setLoading] = useState(false);

    const [form, setForm] = useState({
        fullName: "",
        phone: "",
        branchId: 0,
        gender: "Male"
    });

    // ===== LOAD CAMERA =====
    useEffect(() => {
        navigator.mediaDevices.enumerateDevices().then(devs => {
            const cams = devs.filter(d => d.kind === "videoinput");
            setDevices(cams);
            if (cams.length > 0) setSelectedDevice(cams[0].deviceId);
        });
    }, []);

    // ===== WS =====
    useEffect(() => {
        const ws = new WebSocket("ws://localhost:8765");
        wsRef.current = ws;

        ws.onmessage = async (event) => {
            const data = JSON.parse(event.data);

            // 🔥 chỉ xử lý 1 lần duy nhất
            if (data.type === "encoding") {

                if (hasEncodedRef.current) return;
                hasEncodedRef.current = true;

                if (isSavingRef.current) return;
                isSavingRef.current = true;

                const safeEncoding = [...data.encoding];

                await saveToDB(safeEncoding);
            }

            if (data.type === "error") {
                setStatus("Encode lỗi ❌");
                setLoading(false);
                isSavingRef.current = false;
                hasEncodedRef.current = false;
            }
        };

        return () => ws.close();
    }, []);

    // ===== CAMERA =====
    useEffect(() => {
        const start = async () => {
            try {
                const stream = await navigator.mediaDevices.getUserMedia({
                    video: {
                        deviceId: selectedDevice
                            ? { exact: selectedDevice }
                            : undefined
                    }
                });

                streamRef.current = stream;
                videoRef.current.srcObject = stream;
            } catch (err) {
                console.log(err);
                setStatus("Camera lỗi ❌");
            }
        };

        if (isRunning) start();

        return () => {
            if (streamRef.current) {
                streamRef.current.getTracks().forEach(t => t.stop());
                streamRef.current = null;
            }
        };
    }, [isRunning, selectedDevice]);

    // ===== CAPTURE =====
    const capture = () => {
        const video = videoRef.current;
        const canvas = canvasRef.current;

        const size = Math.min(video.videoWidth, video.videoHeight);

        canvas.width = size;
        canvas.height = size;

        const ctx = canvas.getContext("2d");

        ctx.drawImage(
            video,
            (video.videoWidth - size) / 2,
            (video.videoHeight - size) / 2,
            size,
            size,
            0,
            0,
            size,
            size
        );

        const base64 = canvas.toDataURL("image/jpeg", 0.9);

        setImage(base64);
        imageRef.current = base64;

        setStatus("Captured ✅");
    };

    // ===== RETAKE =====
    const retake = () => {
        setImage(null);
        imageRef.current = null;
        setStatus("");

        hasEncodedRef.current = false;
        isSavingRef.current = false;

        if (streamRef.current) {
            streamRef.current.getTracks().forEach(t => t.stop());
            streamRef.current = null;
        }

        setIsRunning(false);
        setTimeout(() => setIsRunning(true), 200);
    };

    // ===== SUBMIT =====
    const submit = () => {
        if (!imageRef.current) return alert("Chưa chụp ảnh");
        if (!form.fullName || !form.phone) return alert("Thiếu info");

        // 🔥 FIX QUAN TRỌNG NHẤT
        formRef.current = { ...form };

        setLoading(true);
        setStatus("Encoding...");

        hasEncodedRef.current = false;
        isSavingRef.current = false;

        wsRef.current.send(JSON.stringify({
            action: "encode",
            image: imageRef.current
        }));
    };

    // ===== SAVE =====
    const saveToDB = async (encoding) => {
        try {
            setStatus("Saving...");

            const f = formRef.current; // 🔥 snapshot

            const payload = {
                fullName: f.fullName,
                phone: f.phone,
                gender: f.gender.toUpperCase(),
                branchId: 1,
                imageBase64: imageRef.current,
                encoding: encoding
            };

            console.log("🔥 PAYLOAD:", payload);

            const res = await fetch("http://localhost:5030/api/members", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(payload)
            });

            const text = await res.text();

            if (!res.ok) throw new Error(text);
            if (text !== "true") throw new Error("Trùng phone hoặc lỗi backend");

            setStatus("Done ✅");
            alert("Đăng ký thành công");

            setImage(null);
        } catch (err) {
            console.log(err);
            alert("Lỗi: " + err.message);
            setStatus("Lỗi ❌");
        } finally {
            setLoading(false);
            isSavingRef.current = false;
        }
    };

    return (
        <div style={container}>
            <h1 style={title}>Register Face</h1>

            <select
                value={selectedDevice}
                onChange={e => setSelectedDevice(e.target.value)}
                style={select}
            >
                {devices.map(d => (
                    <option key={d.deviceId} value={d.deviceId}>
                        {d.label || "Camera"}
                    </option>
                ))}
            </select>

            {!image && <video ref={videoRef} autoPlay style={video} />}
            {image && <img src={image} style={preview} />}

            <canvas ref={canvasRef} style={{ display: "none" }} />

            <div style={controls}>
                <button onClick={() => setIsRunning(true)} style={btnStart}>Start</button>
                <button onClick={() => setIsRunning(false)} style={btnStop}>Stop</button>

                {!image && <button onClick={capture} style={btnCapture}>Capture</button>}
                {image && <button onClick={retake} style={btnRetake}>Retake</button>}
            </div>

            <input
                placeholder="Full Name"
                style={input}
                value={form.fullName}
                onChange={e => setForm({ ...form, fullName: e.target.value })}
            />

            <input
                placeholder="Phone"
                style={input}
                value={form.phone}
                onChange={e => setForm({ ...form, phone: e.target.value })}
            />

            <select
                style={input}
                value={form.gender}
                onChange={e => setForm({ ...form, gender: e.target.value })}
            >
                <option>Male</option>
                <option>Female</option>
            </select>

            <button onClick={submit} disabled={loading} style={submitBtn}>
                {loading ? "Processing..." : "Submit"}
            </button>

            <p>{status}</p>
        </div>
    );
}

export default Register;

// ===== STYLE =====
const container = {
    display: "flex",
    flexDirection: "column",
    alignItems: "center",
    gap: 16,
    padding: 40,
    background: "#f8fafc",
    minHeight: "100vh"
};

const title = { fontSize: 26, fontWeight: "bold" };

const select = { padding: 10, borderRadius: 8 };

const video = {
    width: 300,
    borderRadius: 16,
    border: "3px solid #ddd"
};

const preview = {
    width: 220,
    height: 220,
    borderRadius: 16,
    objectFit: "cover"
};

const controls = { display: "flex", gap: 10 };

const btnStart = {
    padding: 10,
    background: "#22c55e",
    color: "white",
    border: "none",
    borderRadius: 8
};

const btnStop = {
    padding: 10,
    background: "#ef4444",
    color: "white",
    border: "none",
    borderRadius: 8
};

const btnCapture = {
    padding: 10,
    background: "#3b82f6",
    color: "white",
    border: "none",
    borderRadius: 8
};

const btnRetake = {
    padding: 10,
    background: "#f59e0b",
    color: "white",
    border: "none",
    borderRadius: 8
};

const input = {
    padding: 10,
    borderRadius: 8,
    border: "1px solid #ddd",
    width: 220
};

const submitBtn = {
    padding: 12,
    background: "#10b981",
    border: "none",
    borderRadius: 10,
    color: "white",
    width: 150
};
import { useEffect, useRef, useState } from "react";
import { useNavigate } from "react-router-dom";

const API_URL = "http://localhost:5030";

function Home() {
    const navigate = useNavigate();
    const wsRef = useRef(null);
    const lastRef = useRef(null);
    const clearRef = useRef(null);
    const syncRef = useRef(null); // 🔥 chống spam fetch

    const [devices, setDevices] = useState([]);
    const [selectedDevice, setSelectedDevice] = useState(0);

    const [frame, setFrame] = useState(null);
    const [result, setResult] = useState("Idle");
    const [user, setUser] = useState(null);
    const [history, setHistory] = useState([]);

    const [isRunning, setIsRunning] = useState(false);

    // ===== IMAGE =====
    const getImage = (path) => {
        if (!path) return "/no-avatar.png";
        if (path.startsWith("http")) return path;
        return API_URL + path;
    };

    // ===== LOAD CAMERA =====
    useEffect(() => {
        navigator.mediaDevices.enumerateDevices().then(devices => {
            const cams = devices.filter(d => d.kind === "videoinput");
            setDevices(cams);
        });
    }, []);

    // ===== LOAD HISTORY (INIT) =====
    const loadHistory = () => {
        fetch(`${API_URL}/api/checkin`)
            .then(res => res.json())
            .then(data => setHistory(data))
            .catch(err => console.error("LOAD HISTORY ERROR:", err));
    };

    useEffect(() => {
        loadHistory();
    }, []);

    // ===== WEBSOCKET =====
    useEffect(() => {
        const ws = new WebSocket("ws://localhost:8765");
        wsRef.current = ws;

        ws.onopen = () => {
            if (isRunning) {
                ws.send(JSON.stringify({
                    action: "start_camera",
                    deviceIndex: selectedDevice
                }));
            }
        };

        ws.onmessage = async (e) => {
            const data = JSON.parse(e.data);

            // ===== STREAM =====
            if (data.type === "frame") {
                setFrame(data.image);
                return;
            }

            // ===== RECOGNIZED =====
            if (data.status === "recognized") {

                if (lastRef.current === data.phone) return;
                lastRef.current = data.phone;
                setTimeout(() => (lastRef.current = null), 2000);

                if (clearRef.current) clearTimeout(clearRef.current);

                setResult("✅ Recognized");

                try {
                    const res = await fetch(`${API_URL}/api/members/${data.phone}`);
                    if (!res.ok) throw new Error("API FAIL");

                    const u = await res.json();
                    setUser(u);

                    const log = {
                        phone: u.phone,
                        name: u.fullName,
                        avatar: u.faceImagePath,
                        checkinTime: new Date(),
                        confidence: data.dist,
                        deviceId: selectedDevice
                    };

                    // ✅ realtime (GIỮ NGUYÊN)
                    setHistory(prev => [log, ...prev.slice(0, 19)]);

                    // 🔥 SYNC DB (QUAN TRỌNG NHẤT)
                    if (syncRef.current) clearTimeout(syncRef.current);

                    syncRef.current = setTimeout(() => {
                        loadHistory();
                    }, 1000); // delay 1s cho BE save xong

                } catch (err) {
                    console.error("FETCH USER ERROR:", err);
                }
            }

            // ===== UNKNOWN =====
            if (data.status === "unknown") {

                setResult("❌ Unknown");

                if (clearRef.current) clearTimeout(clearRef.current);

                clearRef.current = setTimeout(() => {
                    setUser(null);
                }, 2000);
            }
        };

        return () => {
            ws.close();
        };
    }, [selectedDevice, isRunning]);

    // ===== CHANGE CAMERA =====
    useEffect(() => {
        if (!isRunning) return;
        if (!wsRef.current || wsRef.current.readyState !== 1) return;

        wsRef.current.send(JSON.stringify({
            action: "start_camera",
            deviceIndex: selectedDevice
        }));
    }, [selectedDevice]);

    // ===== CONTROL =====
    const startCamera = () => {
        wsRef.current.send(JSON.stringify({
            action: "start_camera",
            deviceIndex: selectedDevice
        }));
        setIsRunning(true);
    };

    const stopCamera = () => {
        wsRef.current.send(JSON.stringify({
            action: "stop_camera"
        }));
        setIsRunning(false);
        setFrame(null);
    };

    return (
        <div style={app}>
            {/* SIDEBAR */}
            <div style={sidebar}>
                <h2 style={{ marginBottom: 30 }}>🏋️ VT Gym</h2>

                <div style={menuItemActive} onClick={() => navigate("/")}>
                    Check-in
                </div>

                <div style={menuItem} onClick={() => navigate("/register")}>
                    Register
                </div>
            </div>

            {/* MAIN */}
            <div style={container}>
                {/* LEFT */}
                <div style={left}>
                    <div style={cameraBox}>
                        {frame ? (
                            <img src={frame} style={camera} />
                        ) : (
                            <span style={{ color: "#94a3b8" }}>No Camera</span>
                        )}
                    </div>

                    <select
                        value={selectedDevice}
                        onChange={(e) => setSelectedDevice(Number(e.target.value))}
                        style={select}
                    >
                        {devices.map((d, i) => (
                            <option key={i} value={i}>
                                {d.label || `Camera ${i}`}
                            </option>
                        ))}
                    </select>

                    <div style={controls}>
                        <button style={btnStart} onClick={startCamera}>Start</button>
                        <button style={btnStop} onClick={stopCamera}>Stop</button>
                    </div>

                    <div style={{
                        ...status,
                        color:
                            result === "✅ Recognized" ? "#22c55e" :
                                result === "❌ Unknown" ? "#ef4444" :
                                    "#64748b"
                    }}>
                        {result}
                    </div>
                </div>

                {/* RIGHT */}
                <div style={right}>
                    {/* USER */}
                    <div style={infoCard}>
                        {user ? (
                            <div style={userRow}>

                                <img
                                    src={getImage(user.faceImagePath)}
                                    style={avatar}
                                    onError={(e) => e.target.src = "/no-avatar.png"}
                                />
                                <div>
                                    <h3>{user.fullName}</h3>
                                    <p>{user.phone}</p>
                                    <p style={{ fontSize: 12, color: "#64748b" }}>
                                        Branch: {user.branchId}
                                    </p>
                                </div>
                            </div>
                        ) : (
                            <h2 style={{ color: "#ef4444" }}>
                                {result === "❌ Unknown" ? "UNKNOWN" : "Waiting..."}
                            </h2>
                        )}
                    </div>

                    {/* HISTORY */}
                    <div style={historyCard}>
                        <h3 style={{ marginBottom: 10 }}>Check-in History</h3>

                        <div style={historyList}>
                            {history.length === 0 && (
                                <p style={{ color: "#94a3b8" }}>No check-in yet</p>
                            )}

                            {history.map((h, i) => (
                                <div key={i} style={row}>
                                    <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
                                        <img
                                            src={getImage(h.avatar)}
                                            style={miniAvatar}
                                            onError={(e) => e.target.src = "/no-avatar.png"}
                                        />
                                        <div>
                                            <div>{h.name}</div>
                                            <div style={{ fontSize: 12, color: "#64748b" }}>
                                                {h.phone}
                                            </div>
                                        </div>
                                    </div>

                                    <div style={{ textAlign: "right" }}>
                                        <div>{new Date(h.checkinTime).toLocaleTimeString()}</div>
                                        <div style={{ fontSize: 12, color: "#64748b" }}>
                                            {(h.confidence || 0).toFixed(3)}
                                        </div>
                                    </div>
                                </div>
                            ))}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    );
}

export default Home;
//
// ===== STYLE =====
//

const app = {
    display: "flex",
    height: "100vh",
    background: "#f1f5f9"
};

const sidebar = {
    width: 220,
    background: "#0f172a",
    color: "white",
    padding: 20,
    display: "flex",
    flexDirection: "column"
};

const menuItem = {
    padding: 12,
    borderRadius: 10,
    marginBottom: 10,
    cursor: "pointer"
};

const menuItemActive = {
    ...menuItem,
    background: "#1e293b"
};

const container = {
    flex: 1,
    display: "flex"
};

const left = {
    flex: 1.2,
    display: "flex",
    flexDirection: "column",
    alignItems: "center",
    justifyContent: "center",
    gap: 20
};

const right = {
    flex: 1,
    padding: 30,
    display: "flex",
    flexDirection: "column",
    gap: 20
};

const cameraBox = {
    width: 480,
    height: 320,
    background: "#0f172a",
    borderRadius: 20,
    overflow: "hidden",
    display: "flex",
    alignItems: "center",
    justifyContent: "center",
    boxShadow: "0 15px 30px rgba(0,0,0,0.2)"
};

const camera = {
    width: "100%",
    height: "100%",
    objectFit: "cover"
};

const select = {
    padding: 10,
    borderRadius: 10,
    border: "1px solid #ddd"
};

const controls = {
    display: "flex",
    gap: 10
};

const btnStart = {
    padding: "10px 16px",
    background: "#22c55e",
    color: "white",
    border: "none",
    borderRadius: 10,
    cursor: "pointer"
};

const btnStop = {
    padding: "10px 16px",
    background: "#ef4444",
    color: "white",
    border: "none",
    borderRadius: 10,
    cursor: "pointer"
};

const status = {
    fontWeight: "bold",
    fontSize: 18
};

const infoCard = {
    background: "white",
    padding: 20,
    borderRadius: 20,
    boxShadow: "0 10px 25px rgba(0,0,0,0.08)",
    minHeight: 120,
    display: "flex",
    alignItems: "center"
};

const userRow = {
    display: "flex",
    alignItems: "center",
    gap: 16
};

const avatar = {
    width: 80,
    height: 80,
    borderRadius: "50%",
    objectFit: "cover"
};

const historyCard = {
    background: "white",
    padding: 20,
    borderRadius: 20,
    boxShadow: "0 10px 25px rgba(0,0,0,0.08)"
};

const historyList = {
    maxHeight: 300,
    overflowY: "auto"
};

const row = {
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center",
    padding: "10px 0",
    borderBottom: "1px solid #eee"
};

const miniAvatar = {
    width: 36,
    height: 36,
    borderRadius: 10,
    objectFit: "cover"
};
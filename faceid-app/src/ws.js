let ws = null;

export function connectWS(onMessage) {
  if (ws) return ws;

  ws = new WebSocket("ws://localhost:8765");

  ws.onopen = () => {
    console.log("✅ WS connected");
  };

  ws.onmessage = (event) => {
    const data = JSON.parse(event.data);
    onMessage && onMessage(data);
  };

  ws.onclose = () => {
    console.log("❌ WS closed");
    ws = null;
  };

  return ws;
}

export function startScan() {
  if (ws) {
    ws.send(JSON.stringify({ action: "start" }));
  }
}

export function stopScan() {
  if (ws) {
    ws.send(JSON.stringify({ action: "stop" }));
  }
}
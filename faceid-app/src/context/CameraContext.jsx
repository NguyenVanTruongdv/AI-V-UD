import { createContext, useContext, useRef } from "react";

const CameraContext = createContext();

export const useCamera = () => useContext(CameraContext);

export const CameraProvider = ({ children }) => {
    const streamRef = useRef(null);   // giữ camera stream
    const deviceRef = useRef(null);   // giữ camera đã chọn

    return (
        <CameraContext.Provider value={{ streamRef, deviceRef }}>
            {children}
        </CameraContext.Provider>
    );
};
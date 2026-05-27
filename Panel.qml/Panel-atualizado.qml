function closeDashboardPanel() {
    // Força o fechamento direto pelo utilitário IPC, evitando TypeError de tipagem no QML
    Quickshell.execDetached(["qs", "-c", "noctalia-shell", "ipc", "call", "plugin:raell-dashboard", "toggle"]);
}

function takeDashboardScreenshot(mode) {
    root.closeDashboardPanel();
    // Inicia um bash isolado que aguarda 300ms para evitar bloqueio de foco do mouse no Wayland
    Quickshell.execDetached(["bash", "-c", "sleep 0.3 && bash " + root.screenshotScriptPath + " " + mode]);
}

function startDashboardRecording(format) {
    if (root.toolkitRecordState !== "" || root.lastRecordStatus === "selecting" || root.lastRecordStatus === "recording" || root.lastRecordStatus === "converting")
        return;

    root.toolkitRecordState = "selecting";
    root.closeDashboardPanel();
    // Mesma lógica de proteção de foco para iniciar a gravação de vídeo
    Quickshell.execDetached(["bash", "-c", "sleep 0.3 && bash " + root.captureScriptPath + " start " + (format === "mp4" ? "mp4" : "gif")]);
}

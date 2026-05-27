function closeDashboardPanel() {
    if (PanelService.openedPanel && !PanelService.openedPanel.isClosing) {
        PanelService.openedPanel.close();
    }
}

function takeDashboardScreenshot(mode) {
    root.screenshotMode = mode;
    deferredCaptureTimer.restart();
}

function startDashboardRecording(format) {
    if (root.toolkitRecordState !== "" || root.lastRecordStatus === "selecting" || root.lastRecordStatus === "recording" || root.lastRecordStatus === "converting")
        return;

    root.toolkitRecordState = "selecting";
    root.captureFormat = format;
    deferredCaptureTimer.restart();
}

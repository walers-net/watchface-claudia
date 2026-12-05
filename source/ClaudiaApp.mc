using Toybox.Application;
using Toybox.WatchUi;

class ClaudiaApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        ClaudiaSettings.load();
        return [new ClaudiaView()];
    }

    function onSettingsChanged() as Void {
        ClaudiaSettings.load();
        WatchUi.requestUpdate();
    }
}

function getApp() as ClaudiaApp {
    return Application.getApp() as ClaudiaApp;
}

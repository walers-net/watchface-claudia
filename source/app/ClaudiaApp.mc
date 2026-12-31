using Toybox.Application;

class ClaudiaApp extends Application.AppBase {
	function initialize() {
		AppBase.initialize();
	}

	function getInitialView() {
		return [new ClaudiaView()];
	}
}

function getApp() as ClaudiaApp {
	return Application.getApp() as ClaudiaApp;
}

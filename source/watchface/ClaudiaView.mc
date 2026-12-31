import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class ClaudiaView extends WatchUi.WatchFace {

	var layout;
	var clock = new ClaudiaClock();
	var fields = new ClaudiaFields();
	var distanceUnits = 0;

	var displayEnabled = true;
	var displayCleared = false;

	var supportsPartialUpdate = false;
	var lowPower = false;

	function initialize() {
		WatchFace.initialize();

		if (Toybox.WatchUi.WatchFace has :onPartialUpdate) {
			supportsPartialUpdate = true;
		}
	}

	function onLayout(dc as Dc) as Void {
		var deviceSettings = System.getDeviceSettings();
		distanceUnits = deviceSettings.distanceUnits;
		layout = new ClaudiaLayout(
			deviceSettings.screenWidth, deviceSettings.screenHeight,
			dc.getFontHeight(clock.dateFont), dc.getFontHeight(clock.boldDateFont)
		);

		displayEnabled = true;
		displayCleared = false;
		lowPower = false;
	}

	function onShow() as Void {
		displayEnabled = true;
		lowPower = false;
	}

	function onUpdate(dc as Dc) as Void {
		if (!displayEnabled) {
			if (!displayCleared) {
				dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
				dc.clear();

				displayCleared = true;
			}

			return;
		}

		dc.setColor(ClaudiaSettings.backgroundColor, ClaudiaSettings.backgroundColor);
		dc.clear();

		var clockTime = System.getClockTime();
		var deviceSettings = System.getDeviceSettings();

		clock.draw(dc, layout, clockTime);

		var activityInfo = ClaudiaActivity.readInfo();
		var heartRate = ClaudiaActivity.readHeartRate();
		fields.draw(dc, layout, activityInfo, heartRate, distanceUnits, lowPower, deviceSettings.notificationCount, clockTime.sec);
	}

	function onExitSleep() as Void {
		displayEnabled = true;
		displayCleared = false;
		lowPower = false;

		if (!supportsPartialUpdate) {
			WatchUi.requestUpdate();
		}
	}

	function onEnterSleep() as Void {
		var deviceSettings = System.getDeviceSettings();

		if (deviceSettings has :requiresBurnInProtection && deviceSettings.requiresBurnInProtection) {
			displayEnabled = false;
		} else {
			displayEnabled = true;
		}

		displayCleared = false;
		lowPower = true;

		if (!supportsPartialUpdate) {
			WatchUi.requestUpdate();
		}
	}
}

import Toybox.Graphics;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;

class ClaudiaView extends WatchUi.WatchFace {
	var layout;
	var clock = new ClaudiaClock();
	var wellness = new ClaudiaWellness();
	var fields = new ClaudiaFields();

	var displayEnabled = true;
	var displayCleared = false;

	var supportsPartialUpdate = false;
	var lowPower = false;

	function initialize() {
		WatchFace.initialize();

		supportsPartialUpdate = (Toybox.WatchUi.WatchFace has :onPartialUpdate);
	}

	function onLayout(dc as Dc) as Void {
		layout = new ClaudiaLayout(
			dc.getWidth(), dc.getHeight(),
			dc.getFontHeight(clock.dateFont), dc.getFontHeight(clock.boldDateFont)
		);

		displayEnabled = true;
		displayCleared = false;
		lowPower = false;
	}

	function onShow() as Void {
		wellness.invalidate();
		displayEnabled = true;
		lowPower = false;
	}

	function onUpdate(dc as Dc) as Void {
		// Blank a burn-in protected display once per sleep cycle.
		if (!displayEnabled) {
			if (!displayCleared) {
				dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
				dc.clear();

				displayCleared = true;
			}

			return;
		}

		dc.setColor(ClaudiaSettings.BACKGROUND, ClaudiaSettings.BACKGROUND);
		dc.clear();

		// Keep the clock, calendar and sensor age on the same instant.
		var now = Time.now();
		var clockTime = Gregorian.info(now, Time.FORMAT_SHORT);
		var deviceSettings = System.getDeviceSettings();

		clock.draw(dc, layout, clockTime, deviceSettings.is24Hour);

		wellness.refresh(now.value());
		fields.drawWellness(dc, layout, wellness);

		var activityInfo = ClaudiaActivity.readInfo();
		var liveRate = ClaudiaActivity.liveHeartRate();
		var heartRate = liveRate != null ? liveRate : ClaudiaActivity.historicalHeartRate();
		var heartIcon = ClaudiaFormatting.heartIcon(liveRate != null, lowPower, clockTime.sec);
		fields.draw(dc, layout, activityInfo, heartRate, deviceSettings.distanceUnits, heartIcon);
	}

	function onExitSleep() as Void {
		wellness.invalidate();
		setSleepState(false, true);
	}

	function onEnterSleep() as Void {
		var settings = System.getDeviceSettings();
		var blankScreen = (settings has :requiresBurnInProtection) && settings.requiresBurnInProtection;
		setSleepState(true, !blankScreen);
	}

	private function setSleepState(sleeping, enabled) as Void {
		displayEnabled = enabled;
		displayCleared = false;
		lowPower = sleeping;

		if (!supportsPartialUpdate) {
			WatchUi.requestUpdate();
		}
	}
}

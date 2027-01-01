import Toybox.Graphics;
import Toybox.System;

module ClaudiaSettings {
	// Ignore legacy preferences, including missing or invalid palette indices.
	const BACKGROUND = Graphics.COLOR_BLACK;
	const HOUR = Graphics.COLOR_WHITE;
	const MINUTES = Graphics.COLOR_LT_GRAY;
	const WEEKDAY = 0x80CCFF;
	const DATE = 0x33AAFF;
	const DATAFIELDS = Graphics.COLOR_WHITE;
	const AOD_HOUR = 0xAAAAAA;
	const AOD_MINUTES = 0x888888;
	const HEART = Graphics.COLOR_RED;
	const BATTERY = Graphics.COLOR_WHITE;
	const GOAL = Graphics.COLOR_GREEN;
	const STAIRS = Graphics.COLOR_LT_GRAY;
	const ALTITUDE = 0xFFD166;

	const X1_WIDTH = 448;
	const X1_HEIGHT = 486;
	const X1_DATE_OVERLAP = 16;
	const REGULAR_FACE = "RobotoRegular";
	const BOLD_FACE = "RobotoCondensedBold";
	const X1_HOUR_SIZE = 88;
	const X1_MINUTE_SIZE = 64;
	const X1_WEEKDAY_SIZE = 40;
	const X1_DATE_SIZE = 56;
	const X1_FIELD_SIZE = 36;
	const X1_BATTERY_SIZE = 16;

	const SECONDS_PER_MINUTE = 60;
	const ACTIVITY_INTERVAL_SECONDS = 2;

	function isX1(width, height) {
		return width == X1_WIDTH && height == X1_HEIGHT;
	}

	function isX1Device() {
		var device = System.getDeviceSettings();
		return isX1(device.screenWidth, device.screenHeight);
	}
}

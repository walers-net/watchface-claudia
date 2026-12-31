using Toybox.Application.Properties;
using Toybox.Graphics;
using Toybox.Lang;

module ClaudiaSettings {
	const COLORS = [
		Graphics.COLOR_WHITE,
		Graphics.COLOR_LT_GRAY,
		Graphics.COLOR_DK_GRAY,
		Graphics.COLOR_BLACK,
		Graphics.COLOR_DK_RED,
		Graphics.COLOR_RED,
		Graphics.COLOR_ORANGE,
		Graphics.COLOR_YELLOW,
		Graphics.COLOR_GREEN,
		Graphics.COLOR_DK_GREEN,
		Graphics.COLOR_BLUE,
		Graphics.COLOR_DK_BLUE,
		Graphics.COLOR_PURPLE,
		Graphics.COLOR_PINK
	];

	var backgroundColor = COLORS[3];
	var hourColor = COLORS[0];
	var minutesColor = COLORS[1];
	var dateColor = COLORS[7];
	var datafieldsColor = COLORS[0];
	var iconsColored = true;
	var iconStepsColor = datafieldsColor;
	var iconDistanceColor = datafieldsColor;
	var iconHrmColor = datafieldsColor;
	var iconCaloriesColor = datafieldsColor;
	var iconNotifsColor = datafieldsColor;
	var iconBatteryColor = datafieldsColor;

	function paletteColor(value, fallback) {
		if (value instanceof Lang.Number && value >= 0 && value < COLORS.size()) {
			return COLORS[value];
		}
		return fallback;
	}

	function readColor(key, fallback) {
		var value;
		try {
			value = Properties.getValue(key);
		} catch (error) {
			// A key can be absent or unreadable after a version change.
			return fallback;
		}
		return paletteColor(value, fallback);
	}

	function load() as Void {
		backgroundColor = readColor("background_color", Graphics.COLOR_BLACK);
		hourColor = readColor("hour_color", Graphics.COLOR_WHITE);
		minutesColor = readColor("minutes_color", Graphics.COLOR_LT_GRAY);
		dateColor = readColor("date_color", Graphics.COLOR_YELLOW);
		datafieldsColor = readColor("datafields_color", Graphics.COLOR_WHITE);

		if (iconsColored) {
			iconStepsColor = COLORS[10];
			iconDistanceColor = COLORS[10];
			iconHrmColor = COLORS[5];
			iconCaloriesColor = COLORS[6];
			iconNotifsColor = COLORS[9];
			iconBatteryColor = COLORS[0];
		} else {
			iconStepsColor = datafieldsColor;
			iconDistanceColor = datafieldsColor;
			iconHrmColor = datafieldsColor;
			iconCaloriesColor = datafieldsColor;
			iconNotifsColor = datafieldsColor;
			iconBatteryColor = datafieldsColor;
		}
	}
}

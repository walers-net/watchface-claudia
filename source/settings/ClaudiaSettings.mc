using Toybox.Application.Properties;
using Toybox.Graphics;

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

	function load() as Void {
		backgroundColor = COLORS[Properties.getValue("background_color")];
		hourColor = COLORS[Properties.getValue("hour_color")];
		minutesColor = COLORS[Properties.getValue("minutes_color")];
		dateColor = COLORS[Properties.getValue("date_color")];
		datafieldsColor = COLORS[Properties.getValue("datafields_color")];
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

import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class ClaudiaFields {
	var heartFrames as Array = ["h", "i"];

	var fieldFont = WatchUi.loadResource(Rez.Fonts.fnt_datafields);
	var iconFont = WatchUi.loadResource(Rez.Fonts.fnt_icons);

	function draw(dc as Dc, layout as ClaudiaLayout, activityInfo as ActivityMonitor.Info, heartRate, distanceUnits, lowPower, notificationCount, second) as Void {
		dc.setColor(ClaudiaSettings.datafieldsColor, Graphics.COLOR_TRANSPARENT);

		dc.drawText(layout.leftX, layout.firstY, fieldFont, activityInfo.steps.format("%d"), Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

		var distanceText = ClaudiaFormatting.distanceText(activityInfo.distance, distanceUnits);
		dc.drawText(layout.rightX, layout.firstY, fieldFont, distanceText, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

		if (heartRate != null) {
			dc.drawText(layout.leftX, layout.secondY, fieldFont, heartRate.format("%d") + "bpm", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
		}

		dc.drawText(layout.rightX, layout.secondY, fieldFont, activityInfo.calories.format("%d"), Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

		dc.drawText(layout.leftX, layout.thirdY, fieldFont, notificationCount.format("%d"), Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

		var batteryLevel = System.getSystemStats().battery;
		dc.drawText(layout.rightX, layout.thirdY, fieldFont, batteryLevel.format("%d") + "%", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

		dc.setColor(ClaudiaSettings.iconStepsColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.screenGap + 1, layout.firstY - 1, iconFont, "S", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

		if ((activityInfo has :stepGoal) && activityInfo.steps >= activityInfo.stepGoal) {
			dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
			dc.drawText(layout.screenGap + 3, layout.firstY - 2, iconFont, "V", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
		}

		dc.setColor(ClaudiaSettings.iconDistanceColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.screenWidth - layout.screenGap - 2, layout.firstY - 1, iconFont, "d", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

		if (heartRate != null) {
			var heartIcon = lowPower ? "H" : heartFrames[second % 2];

			dc.setColor(ClaudiaSettings.iconHrmColor, Graphics.COLOR_TRANSPARENT);
			dc.drawText(layout.screenGap + 1, layout.secondY, iconFont, heartIcon, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
		}

		dc.setColor(ClaudiaSettings.iconCaloriesColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.screenWidth - layout.screenGap - 2, layout.secondY, iconFont, "C", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

		var notificationIcon = notificationCount == 0 ? "M" : "m";

		dc.setColor(ClaudiaSettings.iconNotifsColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.screenGap + 1, layout.thirdY, iconFont, notificationIcon, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

		dc.setColor(ClaudiaSettings.iconBatteryColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.screenWidth - layout.screenGap - 2, layout.thirdY, iconFont, "B", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
	}
}

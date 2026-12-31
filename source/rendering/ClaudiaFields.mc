import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.System;
import Toybox.WatchUi;

class ClaudiaFields {
	const LEFT = Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER;
	const RIGHT = Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER;

	const HEART_COLOR = Graphics.COLOR_RED;
	const BATTERY_COLOR = Graphics.COLOR_WHITE;

	var stepsIcon = WatchUi.loadResource(Rez.Drawables.StepsIcon);
	var distanceIcon = WatchUi.loadResource(Rez.Drawables.DistanceIcon);
	var caloriesIcon = WatchUi.loadResource(Rez.Drawables.CaloriesIcon);
	var stressIcon = WatchUi.loadResource(Rez.Drawables.StressIcon);
	var bodyBatteryIcon = WatchUi.loadResource(Rez.Drawables.BodyBatteryIcon);
	var batteryFont = WatchUi.loadResource(Rez.Fonts.fnt_battery);
	var bpmFont = WatchUi.loadResource(Rez.Fonts.fnt_bpm);
	var fieldFont = WatchUi.loadResource(Rez.Fonts.fnt_datafields);
	var iconFont = WatchUi.loadResource(Rez.Fonts.fnt_icons);

	var lastDistance, lastUnits, distanceLabel;
	var lastRate, rateDigits, rateWidth;

	function drawWellness(dc as Dc, layout as ClaudiaLayout, wellness as ClaudiaWellness) as Void {
		var y = layout.wellnessY;
		var iconY = y - layout.fieldIconSize / 2;
		dc.drawBitmap(layout.SCREEN_GAP, iconY, stressIcon);
		dc.drawBitmap(layout.rightEdge - layout.fieldIconSize, iconY, bodyBatteryIcon);
		dc.setColor(ClaudiaSettings.DATAFIELDS, Graphics.COLOR_TRANSPARENT);
		drawScore(dc, layout.fieldIconSize, layout.leftX, y, wellness.stress, LEFT);
		drawScore(dc, layout.fieldIconSize, layout.rightX, y, wellness.bodyBattery, RIGHT);
	}

	private function drawScore(dc as Dc, iconSize, x, y, score, alignment) as Void {
		if (score == null) {
			// The data field font has no dash glyph.
			var scale = iconSize / 18;
			dc.fillRectangle(alignment == LEFT ? x : x - 10 * scale, y - scale, 10 * scale, 2 * scale);
		} else {
			dc.drawText(x, y, fieldFont, score.format("%d"), alignment);
		}
	}

	function draw(dc as Dc, layout as ClaudiaLayout, activityInfo as ActivityMonitor.Info,
		heartRate, distanceUnits, heartIcon) as Void {
		var distanceText = formatDistance(activityInfo.distance, distanceUnits);
		drawValues(dc, layout, activityInfo, heartRate, distanceText);
		drawIcons(dc, layout, activityInfo, heartRate, heartIcon, distanceText != null);
	}

	function formatDistance(distance, units) {
		if (distance != lastDistance || units != lastUnits) {
			lastDistance = distance;
			lastUnits = units;
			distanceLabel = ClaudiaFormatting.distanceText(distance, units);
		}
		return distanceLabel;
	}

	// Draw values together so they share a single foreground color.
	private function drawValues(dc as Dc, layout as ClaudiaLayout, activityInfo as ActivityMonitor.Info,
		heartRate, distanceText) as Void {
		dc.setColor(ClaudiaSettings.DATAFIELDS, Graphics.COLOR_TRANSPARENT);

		dc.drawText(layout.leftX, layout.firstY, fieldFont, activityInfo.steps.format("%d"), LEFT);
		if (distanceText != null) {
			dc.drawText(layout.rightX, layout.firstY, fieldFont, distanceText, RIGHT);
		}

		if (heartRate != null) {
			if (lastRate != heartRate) {
				lastRate = heartRate;
				rateDigits = heartRate.format("%d");
				rateWidth = dc.getTextWidthInPixels(rateDigits, fieldFont);
			}
			var unitX = layout.bpmX(rateWidth, heartRate);
			dc.drawText(layout.leftX, layout.secondY, fieldFont, rateDigits, LEFT);
			dc.drawText(unitX, layout.bpmY, bpmFont, "bpm", Graphics.TEXT_JUSTIFY_LEFT);
		}

		dc.drawText(layout.rightX, layout.secondY, fieldFont, activityInfo.calories.format("%d"), RIGHT);

		drawBattery(dc, layout);
	}

	// Pixel-aligned version of assets/icons/proposal/watch-battery.svg.
	private function drawBattery(dc as Dc, layout as ClaudiaLayout) as Void {
		var level = System.getSystemStats().battery.toNumber();
		var x = layout.rightEdge - layout.batteryWidth;
		var y = layout.SCREEN_GAP;
		var body = layout.batteryBodyWidth;
		var stroke = layout.BATTERY_STROKE;
		var inset = layout.BATTERY_RADIUS;
		var height = layout.batteryHeight;
		dc.drawText(x - layout.batteryTextInset, layout.BATTERY_TEXT_Y, batteryFont,
			level.format("%d") + "%", Graphics.TEXT_JUSTIFY_RIGHT);

		dc.setColor(BATTERY_COLOR, Graphics.COLOR_TRANSPARENT);
		dc.fillRoundedRectangle(x, y, body, height, inset);
		dc.fillRectangle(layout.rightEdge - layout.terminalWidth, y + layout.terminalInset,
			layout.terminalWidth, height - 2 * layout.terminalInset);
		dc.setColor(ClaudiaSettings.BACKGROUND, Graphics.COLOR_TRANSPARENT);
		dc.fillRoundedRectangle(x + stroke, y + stroke, body - 2 * stroke,
			height - 2 * stroke, inset - stroke);

		var width = ClaudiaFormatting.batteryFillWidth(level, body - 2 * inset);
		if (width > 0) {
			dc.setColor(BATTERY_COLOR, Graphics.COLOR_TRANSPARENT);
			dc.fillRectangle(x + inset, y + inset, width, height - 2 * inset);
		}
	}

	private function drawIcons(dc as Dc, layout as ClaudiaLayout, activityInfo as ActivityMonitor.Info,
		heartRate, heartIcon, showDistance) as Void {
		var right = layout.rightEdge - layout.fieldIconSize;
		var half = layout.fieldIconSize / 2;
		dc.drawBitmap(layout.SCREEN_GAP, layout.firstY - half, stepsIcon);
		if (showDistance) {
			dc.drawBitmap(right, layout.firstY - half, distanceIcon);
		}
		dc.drawBitmap(right, layout.secondY - half, caloriesIcon);

		if ((activityInfo has :stepGoal) && activityInfo.steps >= activityInfo.stepGoal) {
			dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
			dc.drawText(layout.SCREEN_GAP, layout.goalY, iconFont, "V", LEFT);
		}

		if (heartRate != null) {
			dc.setColor(HEART_COLOR, Graphics.COLOR_TRANSPARENT);
			dc.drawText(layout.SCREEN_GAP, layout.secondY, iconFont, heartIcon, LEFT);
		}
	}
}

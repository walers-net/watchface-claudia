import Toybox.Graphics;
import Toybox.WatchUi;

class ClaudiaFields {
	const LEFT = Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER;
	const RIGHT = Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER;

	var stepsIcon = WatchUi.loadResource(Rez.Drawables.StepsIcon);
	var distanceIcon = WatchUi.loadResource(Rez.Drawables.DistanceIcon);
	var caloriesIcon = WatchUi.loadResource(Rez.Drawables.CaloriesIcon);
	var stressIcon = WatchUi.loadResource(Rez.Drawables.StressIcon);
	var bodyBatteryIcon = WatchUi.loadResource(Rez.Drawables.BodyBatteryIcon);
	var batteryFont, fieldFont;
	var bpmFont = WatchUi.loadResource(Rez.Fonts.fnt_bpm);
	var iconFont = WatchUi.loadResource(Rez.Fonts.fnt_icons);

	var lastDistance, lastUnits, distanceLabel;
	var lastRate, rateDigits, rateWidth;

	function initialize() {
		if (ClaudiaSettings.isX1Device() && (Graphics has :getVectorFont)) {
			fieldFont = Graphics.getVectorFont({ :face => ClaudiaSettings.BOLD_FACE, :size => ClaudiaSettings.X1_FIELD_SIZE });
			batteryFont = Graphics.getVectorFont({ :face => ClaudiaSettings.REGULAR_FACE, :size => ClaudiaSettings.X1_BATTERY_SIZE });
		}

		if (fieldFont == null) {
			fieldFont = WatchUi.loadResource(Rez.Fonts.fnt_datafields);
		}
		if (batteryFont == null) {
			batteryFont = WatchUi.loadResource(Rez.Fonts.fnt_battery);
		}
	}

	function drawWellness(dc as Dc, layout as ClaudiaLayout, wellness as ClaudiaWellness) as Void {
		var y = layout.wellnessY;
		var iconY = y - layout.fieldIconSize / 2;
		dc.drawBitmap(layout.screenGap, iconY, stressIcon);
		dc.drawBitmap(layout.rightEdge - layout.fieldIconSize, iconY, bodyBatteryIcon);
		dc.setColor(ClaudiaSettings.DATAFIELDS, Graphics.COLOR_TRANSPARENT);
		drawNumber(dc, layout.fieldIconSize, layout.leftX, y, wellness.stress, LEFT);
		drawNumber(dc, layout.fieldIconSize, layout.rightX, y, wellness.bodyBattery, RIGHT);
	}

	function drawElevation(dc as Dc, layout as ClaudiaLayout, floors, altitude) as Void {
		var y = layout.elevationY;
		var x = layout.screenGap;
		dc.setColor(ClaudiaSettings.STAIRS, Graphics.COLOR_TRANSPARENT);
		dc.fillRectangle(x, y + 5, 11, 8);
		dc.fillRectangle(x + 11, y - 4, 11, 17);
		dc.fillRectangle(x + 22, y - 13, 12, 26);

		x = layout.rightEdge - 18;
		dc.setColor(ClaudiaSettings.ALTITUDE, Graphics.COLOR_TRANSPARENT);
		dc.fillPolygon([[x - 18, y + 13], [x - 8, y - 7], [x + 2, y + 13]]);
		dc.fillPolygon([[x - 9, y + 13], [x + 4, y - 15], [x + 17, y + 13]]);

		dc.setColor(ClaudiaSettings.DATAFIELDS, Graphics.COLOR_TRANSPARENT);
		drawNumber(dc, layout.fieldIconSize, layout.leftX, y, floors, LEFT);
		if (altitude == null) {
			drawNumber(dc, layout.fieldIconSize, layout.rightX, y, null, RIGHT);
		} else {
			var label = ((altitude < 0) ? -altitude : altitude).format("%d") + "m";
			if (altitude < 0) {
				// Draw the missing minus glyph immediately before the digits.
				dc.fillRectangle(layout.rightX - dc.getTextWidthInPixels(label, fieldFont) - 14, y - 2, 11, 4);
			}
			dc.drawText(layout.rightX, y, fieldFont, label, RIGHT);
		}
	}

	private function drawNumber(dc as Dc, iconSize, x, y, score, alignment) as Void {
		if (score == null) {
			// The data field font has no dash glyph.
			var scale = iconSize / 18;
			dc.fillRectangle(alignment == LEFT ? x : x - 10 * scale, y - scale, 10 * scale, 2 * scale);
		} else {
			dc.drawText(x, y, fieldFont, score.format("%d"), alignment);
		}
	}

	function formatDistance(distance, units) {
		if (distance != lastDistance || units != lastUnits) {
			lastDistance = distance;
			lastUnits = units;
			distanceLabel = ClaudiaFormatting.distanceText(distance, units);
		}
		return distanceLabel;
	}

	function drawSteps(dc as Dc, layout as ClaudiaLayout, steps, goalReached, distanceText) as Void {
		dc.setColor(ClaudiaSettings.DATAFIELDS, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.leftX, layout.firstY, fieldFont, steps.format("%d"), LEFT);
		var top = layout.firstY - layout.fieldIconSize / 2;
		dc.drawBitmap(layout.screenGap, top, stepsIcon);
		if (distanceText != null) {
			dc.drawText(layout.rightX, layout.firstY, fieldFont, distanceText, RIGHT);
			dc.drawBitmap(layout.rightEdge - layout.fieldIconSize, top, distanceIcon);
		}
		if (goalReached) {
			dc.setColor(ClaudiaSettings.GOAL, Graphics.COLOR_TRANSPARENT);
			dc.drawText(layout.screenGap, layout.goalY, iconFont, "V", LEFT);
		}
	}

	function drawHeartIcon(dc as Dc, layout as ClaudiaLayout, heartIcon) as Void {
		dc.setColor(ClaudiaSettings.HEART, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.screenGap, layout.heartY, iconFont, heartIcon, LEFT);
	}

	function drawHeartRow(dc as Dc, layout as ClaudiaLayout, heartRate, heartIcon, calories) as Void {
		dc.setColor(ClaudiaSettings.DATAFIELDS, Graphics.COLOR_TRANSPARENT);
		if (heartRate != null) {
			if (lastRate != heartRate) {
				lastRate = heartRate;
				rateDigits = heartRate.format("%d");
				rateWidth = dc.getTextWidthInPixels(rateDigits, fieldFont);
			}
			var unitX = layout.bpmX(rateWidth, heartRate);
			dc.drawText(layout.leftX, layout.heartY, fieldFont, rateDigits, LEFT);
			dc.drawText(unitX, layout.bpmY, bpmFont, "bpm", Graphics.TEXT_JUSTIFY_LEFT);
		}

		dc.drawText(layout.rightX, layout.heartY, fieldFont, calories.format("%d"), RIGHT);

		dc.drawBitmap(layout.rightEdge - layout.fieldIconSize, layout.heartY - layout.fieldIconSize / 2, caloriesIcon);
		if (heartRate != null) {
			drawHeartIcon(dc, layout, heartIcon);
		}
	}

	// Pixel-aligned version of assets/icons/proposal/watch-battery.svg.
	function drawBattery(dc as Dc, layout as ClaudiaLayout, level) as Void {
		var x = layout.rightEdge - layout.batteryWidth;
		var y = layout.screenGap;
		var body = layout.batteryBodyWidth;
		var stroke = layout.BATTERY_STROKE;
		var inset = layout.BATTERY_RADIUS;
		var height = layout.batteryHeight;
		dc.setColor(ClaudiaSettings.DATAFIELDS, Graphics.COLOR_TRANSPARENT);
		dc.drawText(x - layout.batteryTextInset, layout.batteryTextY, batteryFont,
			level.format("%d") + "%", Graphics.TEXT_JUSTIFY_RIGHT);

		dc.setColor(ClaudiaSettings.BATTERY, Graphics.COLOR_TRANSPARENT);
		dc.fillRoundedRectangle(x, y, body, height, inset);
		dc.fillRectangle(layout.rightEdge - layout.terminalWidth, y + layout.terminalInset,
			layout.terminalWidth, height - 2 * layout.terminalInset);
		dc.setColor(ClaudiaSettings.BACKGROUND, Graphics.COLOR_TRANSPARENT);
		dc.fillRoundedRectangle(x + stroke, y + stroke, body - 2 * stroke,
			height - 2 * stroke, inset - stroke);

		var width = ClaudiaFormatting.batteryFillWidth(level, body - 2 * inset);
		if (width > 0) {
			dc.setColor(ClaudiaSettings.BATTERY, Graphics.COLOR_TRANSPARENT);
			dc.fillRectangle(x + inset, y + inset, width, height - 2 * inset);
		}
	}
}

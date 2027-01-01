import Toybox.Math;

class ClaudiaLayout {
	var screenGap, batteryTextY, clockX;
	var rightEdge;
	var batteryTextInset, batteryWidth, batteryHeight, batteryBodyWidth;
	var terminalWidth, terminalInset;
	const BATTERY_RADIUS = 3;
	const BATTERY_STROKE = 2;
	var hourY, minutesY;
	var dayY, monthY;
	var leftX, rightX;
	var fieldHeight, fieldIconSize, bpmY, goalY;
	var firstY, elevationY, heartY, wellnessY;

	function initialize(width, height, dateHeight, boldDateHeight) {
		var isSmall = width == 240;
		var isX1 = ClaudiaSettings.isX1(width, height);
		// Inset the corner elements on the rounded X1 display.
		screenGap = isX1 ? 24 : 2;
		batteryTextY = screenGap - 1;
		clockX = screenGap + 1;

		fieldIconSize = isSmall ? 18 : 36;
		var iconGap = isSmall ? 10 : (isX1 ? 6 : 8);
		fieldHeight = isSmall ? 23 : (isX1 ? 40 : 42);
		var centerY = Math.round(height / 2);

		rightEdge = width - screenGap;
		// Match the visible percentage glyphs, excluding font padding.
		// Pre-rounded bounds of watch-battery.svg at the two supported heights.
		batteryHeight = isSmall ? 10 : 13;
		batteryWidth = isSmall ? 16 : 21;
		batteryBodyWidth = isSmall ? 14 : 18;
		terminalWidth = isSmall ? 1 : 2;
		terminalInset = isSmall ? 3 : 4;
		// The large percent glyph already includes one trailing pixel.
		batteryTextInset = isSmall ? 4 : 3;

		// Reserve the battery row and keep both clock lines fixed.
		hourY = screenGap + (isSmall ? 9 : 11);
		// X1 hour ink ends near 86 px and minute ink starts near 9 px.
		minutesY = hourY + (isSmall ? 39 : (isX1 ? 69 : 54));

		// Center the visible date bounds with up to 5 px of overlap.
		var weekdayTop = centerY - (isSmall ? 24 : 35);
		var monthTop = centerY - (isSmall ? 8 : 11);
		dayY = weekdayTop + Math.round(dateHeight / 2);
		monthY = monthTop + Math.round(boldDateHeight / 2);

		// Center the overlapping native X1 date lines as a pair.
		if (isX1 && dateHeight == ClaudiaSettings.X1_WEEKDAY_SIZE && boldDateHeight == ClaudiaSettings.X1_DATE_SIZE) {
			dayY = centerY - (boldDateHeight - ClaudiaSettings.X1_DATE_OVERLAP) / 2;
			monthY = centerY + (dateHeight - ClaudiaSettings.X1_DATE_OVERLAP) / 2;
		}

		leftX = screenGap + fieldIconSize + iconGap;
		rightX = rightEdge - fieldIconSize - iconGap;
		var bottomGap = isX1 ? 16 : screenGap;
		wellnessY = height - bottomGap - fieldIconSize / 2;
		heartY = wellnessY - fieldHeight;
		elevationY = isX1 ? heartY - fieldHeight : null;
		firstY = heartY - (isX1 ? 2 : 1) * fieldHeight;
		goalY = firstY + (isSmall ? 1 : 0);
		bpmY = heartY - (isSmall ? 13 : 18);
	}

	// Start each row at the same offset as the raised bpm label.
	function rowTop(y) {
		return y - (heartY - bpmY);
	}

	function alwaysOnY(height, compact, hasMinutes) {
		var isSmall = height == 240;
		var isX1 = height == ClaudiaSettings.X1_HEIGHT;
		var top = compact ? (isSmall ? 11 : (isX1 ? 8 : 14)) : (isSmall ? 3 : (isX1 ? 6 : 5));
		var bottom = compact ? (isSmall ? 44 : (isX1 ? 77 : 58)) : (isSmall ? 50 : (isX1 ? 80 : 67));
		if (hasMinutes) {
			bottom = minutesY - hourY + (isSmall ? 38 : (isX1 ? 69 : 50));
		}
		return (height - top - bottom) / 2;
	}

	function bpmX(digitWidth, heartRate) {
		// Account for the final digit’s side bearing in each field font.
		var lastDigit = heartRate % 10;
		var correction;
		if (fieldIconSize == 36) {
			correction = lastDigit == 1 ? -3 : (lastDigit == 4 ? 1 : 0);
		} else {
			correction = lastDigit == 1 ? -3 : (lastDigit == 7 ? 1 : 0);
		}
		// The b supplies the second pixel of the gap.
		return leftX + digitWidth + correction + 1;
	}
}

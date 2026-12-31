import Toybox.Math;

class ClaudiaLayout {
	const SCREEN_GAP = 2;
	// Both battery fonts have one blank pixel above the visible glyphs.
	const BATTERY_TEXT_Y = SCREEN_GAP - 1;
	// Some clock glyphs extend one pixel left of the text origin.
	const CLOCK_X = SCREEN_GAP + 1;

	var rightEdge;
	var batteryTextInset, batteryWidth, batteryHeight, batteryBodyWidth;
	var terminalWidth, terminalInset;
	const BATTERY_RADIUS = 3;
	const BATTERY_STROKE = 2;
	var hourY, minutesY;
	var dayY, monthY;
	var leftX, rightX;
	var fieldIconSize, bpmY, goalY;
	var firstY, secondY, wellnessY;

	function initialize(width, height, dateHeight, boldDateHeight) {
		var small = width == 240;
		fieldIconSize = small ? 18 : 36;
		var iconGap = small ? 28 : 42;
		var fieldHeight = small ? 23 : 42;
		var centerY = Math.round(height / 2);

		rightEdge = width - SCREEN_GAP;
		// Match the visible percentage glyphs, excluding font padding.
		// Pre-rounded bounds of watch-battery.svg at the two supported heights.
		batteryHeight = small ? 10 : 13;
		batteryWidth = small ? 16 : 21;
		batteryBodyWidth = small ? 14 : 18;
		terminalWidth = small ? 1 : 2;
		terminalInset = small ? 3 : 4;
		// The large percent glyph already includes one trailing pixel.
		batteryTextInset = small ? 4 : 3;

		// Reserve the battery row and keep both clock lines fixed.
		hourY = small ? 11 : 13;
		minutesY = hourY + (small ? 39 : 54);

		// Center the visible date bounds with up to 5 px of overlap.
		var weekdayTop = centerY - (small ? 24 : 35);
		var monthTop = centerY - (small ? 8 : 11);
		dayY = weekdayTop + Math.round(dateHeight / 2);
		monthY = monthTop + Math.round(boldDateHeight / 2);

		leftX = SCREEN_GAP + iconGap;
		rightX = rightEdge - iconGap;
		wellnessY = height - SCREEN_GAP - fieldIconSize / 2;
		secondY = wellnessY - fieldHeight;
		firstY = secondY - fieldHeight;
		goalY = firstY + (small ? 1 : 0);
		bpmY = secondY - (small ? 13 : 18);
	}

	function bpmX(digitWidth, heartRate) {
		// Account for the final digit’s side bearing in each field font.
		var lastDigit = heartRate % 10;
		var correction;
		if (fieldIconSize == 36) {
			correction = lastDigit == 1 ? -3 : (lastDigit == 4 ? 0 : -1);
		} else {
			correction = lastDigit == 1 ? -3 : (lastDigit == 7 ? 1 : 0);
		}
		// The b supplies the second pixel of the gap.
		return leftX + digitWidth + correction + 1;
	}
}

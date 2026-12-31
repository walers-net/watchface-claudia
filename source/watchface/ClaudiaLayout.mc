import Toybox.Math;

class ClaudiaLayout {
	var screenGap = 2;
	var screenWidth;

	var hourX, hourY;
	var minutesX, minutesY;

	var dayX, dayY;
	var monthX, monthY;

	var leftX, rightX;
	var firstY, secondY, thirdY;

	function initialize(width, height, dateHeight, boldDateHeight) {
		screenWidth = width;
		switch (screenWidth) {
			case 240:
				positionFields(height, dateHeight, boldDateHeight, 28, 4, 46, 25);
				break;
			case 320:
				positionFields(height, dateHeight, boldDateHeight, 30, 5, 64, 28);
				break;
		}
	}

	private function positionFields(screenHeight, dateHeight, boldDateHeight, iconGap, hourInset, lineHeight, fieldHeight) as Void {
		var centerY = Math.round(screenHeight / 2);
		// Some clock glyphs extend one pixel left of the text origin.
		hourX = screenGap + 1;
		hourY = screenGap - hourInset;
		minutesX = hourX;
		minutesY = hourY + lineHeight;
		dayX = screenWidth - screenGap;
		dayY = centerY - Math.round(dateHeight / 2) + 2;
		// The final e in June can extend one pixel past the small display’s date anchor.
		monthX = dayX - (screenWidth == 240 ? 1 : 0);
		monthY = centerY + Math.round(boldDateHeight / 2) - 2;
		leftX = screenGap + iconGap;
		rightX = screenWidth - screenGap - iconGap;
		// The bottom icons extend eight pixels below their center anchor.
		thirdY = screenHeight - screenGap - 8;
		secondY = thirdY - fieldHeight;
		firstY = secondY - fieldHeight;
	}
}

import Toybox.Math;

class ClaudiaLayout {
	var screenWidth, screenGap;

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
				positionFields(height, dateHeight, boldDateHeight, 10, 28, 4, 46, 25);
				break;
			case 320:
				positionFields(height, dateHeight, boldDateHeight, 15, 30, 5, 64, 28);
				break;
		}
	}

	private function positionFields(screenHeight, dateHeight, boldDateHeight, gap, iconGap, hourInset, lineHeight, fieldHeight) as Void {
		screenGap = gap;
		var centerY = Math.round(screenHeight / 2);
		hourX = gap;
		hourY = gap - hourInset;
		minutesX = gap;
		minutesY = hourY + lineHeight;
		dayX = screenWidth - gap - 1;
		dayY = centerY - Math.round(dateHeight / 2) + 2;
		monthX = screenWidth - gap;
		monthY = centerY + Math.round(boldDateHeight / 2) - 2;
		leftX = gap + iconGap;
		rightX = screenWidth - gap - iconGap;
		thirdY = screenHeight - gap - 9;
		secondY = thirdY - fieldHeight;
		firstY = secondY - fieldHeight;
	}
}

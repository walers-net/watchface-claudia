import Toybox.Graphics;
import Toybox.WatchUi;

class ClaudiaClock {
	const WEEKDAY_NAMES = ["sunday", "monday", "tuesday", "wednesday", "thursday", "friday", "saturday"];

	var hourFont, compactHourFont;
	var lastHour, lastMinute, lastMode, shownHour;
	var hourText, minutesText, compact;
	var lastDay, lastMonth, dateText;
	var minuteFont, dateFont, boldDateFont;
	var bitmapHour, bitmapCompact, bitmapMinute;

	function initialize() {
		if (ClaudiaSettings.isX1Device() && (Graphics has :getVectorFont)) {
			hourFont = Graphics.getVectorFont({ :face => ClaudiaSettings.BOLD_FACE, :size => ClaudiaSettings.X1_HOUR_SIZE });
			compactHourFont = hourFont;
			minuteFont = Graphics.getVectorFont({ :face => ClaudiaSettings.REGULAR_FACE, :size => ClaudiaSettings.X1_MINUTE_SIZE });
			dateFont = Graphics.getVectorFont({ :face => ClaudiaSettings.REGULAR_FACE, :size => ClaudiaSettings.X1_WEEKDAY_SIZE });
			boldDateFont = Graphics.getVectorFont({ :face => ClaudiaSettings.BOLD_FACE, :size => ClaudiaSettings.X1_DATE_SIZE });
		}

		if (minuteFont == null) {
			minuteFont = bitmapMinuteFont();
		}
		if (dateFont == null || boldDateFont == null) {
			dateFont = WatchUi.loadResource(Rez.Fonts.fnt_date);
			boldDateFont = WatchUi.loadResource(Rez.Fonts.fnt_date_bold);
		}
	}

	function draw(dc as Dc, layout as ClaudiaLayout, clockTime, is24Hour) as Void {
		updateTime(clockTime.hour, clockTime.min, is24Hour);
		drawTime(dc, layout, layout.hourY, false);
		drawDate(dc, layout, clockTime);
	}

	// A settings change can alter both lines even within the same minute.
	function updateTime(hour, minute, is24Hour) as Void {
		var hourChanged = lastHour != hour || lastMode != is24Hour;
		if (!hourChanged && lastMinute == minute) {
			return;
		}
		if (hourChanged) {
			shownHour = ClaudiaFormatting.displayHour(hour, is24Hour);
			compact = shownHour == 17 || shownHour >= 21;
		}

		// Restore the ordinary hour after a single-line noon or midnight.
		var special = minute == 0 ? ClaudiaFormatting.specialHourText(hour, minute) : null;
		if (special != null) {
			hourText = special;
			minutesText = null;
		} else {
			if (hourChanged || minutesText == null) {
				hourText = ClaudiaFormatting.shownHourText(shownHour);
			}
			minutesText = ClaudiaFormatting.minuteText(minute, shownHour);
		}
		lastHour = hour;
		lastMinute = minute;
		lastMode = is24Hour;
	}

	private function drawTime(dc as Dc, layout as ClaudiaLayout, y, alwaysOn) as Void {
		var font = alwaysOn ? bitmapHourFont() : (compact ? compactHourFont : hourFont);
		if (font == null) {
			font = bitmapHourFont();
			if (compact) {
				compactHourFont = font;
			} else {
				hourFont = font;
			}
		}
		dc.setColor(alwaysOn ? ClaudiaSettings.AOD_HOUR : ClaudiaSettings.HOUR, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.clockX, y, font, hourText, Graphics.TEXT_JUSTIFY_LEFT);
		if (minutesText != null) {
			var minuteY = y + (layout.minutesY - layout.hourY);
			dc.setColor(alwaysOn ? ClaudiaSettings.AOD_MINUTES : ClaudiaSettings.MINUTES, Graphics.COLOR_TRANSPARENT);
			dc.drawText(layout.clockX, minuteY, alwaysOn ? bitmapMinuteFont() : minuteFont, minutesText, Graphics.TEXT_JUSTIFY_LEFT);
		}
	}

	private function bitmapMinuteFont() {
		if (bitmapMinute == null) {
			bitmapMinute = WatchUi.loadResource(Rez.Fonts.fnt_minutes);
		}
		return bitmapMinute;
	}

	private function bitmapHourFont() {
		if (compact && bitmapCompact == null) {
			bitmapCompact = WatchUi.loadResource(Rez.Fonts.fnt_hours_compact);
		} else if (!compact && bitmapHour == null) {
			bitmapHour = WatchUi.loadResource(Rez.Fonts.fnt_hours);
		}
		return compact ? bitmapCompact : bitmapHour;
	}

	function drawAlwaysOn(dc as Dc, layout as ClaudiaLayout, phase) as Void {
		// Bitmap ink bounds keep centering and pixel usage predictable on every model.
		var height = dc.getHeight();
		var width = dc.getWidth();
		var y = layout.alwaysOnY(height, compact, minutesText != null);
		dc.setColor(ClaudiaSettings.BACKGROUND, ClaudiaSettings.BACKGROUND);
		dc.clear();
		drawTime(dc, layout, y, true);

		// Alternate absolute scanlines so consecutive minutes share no lit pixels.
		dc.setColor(ClaudiaSettings.BACKGROUND, ClaudiaSettings.BACKGROUND);
		var end = height - y;
		for (var row = y + ((y + phase) % 2); row < end; row += 2) {
			dc.fillRectangle(0, row, width, 1);
		}
	}

	private function drawDate(dc as Dc, layout as ClaudiaLayout, dateTime) as Void {
		if (lastDay != dateTime.day || lastMonth != dateTime.month) {
			lastDay = dateTime.day;
			lastMonth = dateTime.month;
			dateText = ClaudiaFormatting.dateText(lastDay, lastMonth);
		}
		var dayName = WEEKDAY_NAMES[dateTime.day_of_week - 1];

		dc.setColor(ClaudiaSettings.DATE, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.rightEdge, layout.monthY, boldDateFont, dateText, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

		dc.setColor(ClaudiaSettings.WEEKDAY, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.rightEdge, layout.dayY, dateFont, dayName, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
	}
}

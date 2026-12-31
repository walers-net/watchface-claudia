import Toybox.Graphics;
import Toybox.WatchUi;

class ClaudiaClock {
	const WEEK_DAY = ["sunday", "monday", "tuesday", "wednesday", "thursday", "friday", "saturday"];

	var hourFont, compactHourFont;
	var lastHour, lastMinute, lastMode;
	var hourText, minutesText, compact;
	var lastDay, lastMonth, dateText;
	var minuteFont = WatchUi.loadResource(Rez.Fonts.fnt_minutes);
	var dateFont = WatchUi.loadResource(Rez.Fonts.fnt_date);
	var boldDateFont = WatchUi.loadResource(Rez.Fonts.fnt_date_bold);

	function draw(dc as Dc, layout as ClaudiaLayout, clockTime, is24Hour) as Void {
		updateTime(clockTime.hour, clockTime.min, is24Hour);
		drawTime(dc, layout);
		drawDate(dc, layout, clockTime);
	}

	// A settings change can alter both lines even within the same minute.
	function updateTime(hour, minute, is24Hour) as Void {
		if (lastMinute == minute && lastHour == hour && lastMode == is24Hour) {
			return;
		}

		lastHour = hour;
		lastMinute = minute;
		lastMode = is24Hour;
		var shownHour = ClaudiaFormatting.displayHour(hour, is24Hour);
		compact = shownHour == 17 || shownHour >= 21;
		hourText = ClaudiaFormatting.specialHourText(hour, minute);
		if (hourText == null) {
			hourText = ClaudiaFormatting.shownHourText(shownHour);
			minutesText = ClaudiaFormatting.minuteText(minute, shownHour);
		} else {
			minutesText = null;
		}
	}

	private function drawTime(dc as Dc, layout as ClaudiaLayout) as Void {
		// Most users only need the regular hour font.
		if (compact && compactHourFont == null) {
			compactHourFont = WatchUi.loadResource(Rez.Fonts.fnt_hours_compact);
		} else if (!compact && hourFont == null) {
			hourFont = WatchUi.loadResource(Rez.Fonts.fnt_hours);
		}

		dc.setColor(ClaudiaSettings.HOUR, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.CLOCK_X, layout.hourY, compact ? compactHourFont : hourFont, hourText, Graphics.TEXT_JUSTIFY_LEFT);
		if (minutesText != null) {
			dc.setColor(ClaudiaSettings.MINUTES, Graphics.COLOR_TRANSPARENT);
			dc.drawText(layout.CLOCK_X, layout.minutesY, minuteFont, minutesText, Graphics.TEXT_JUSTIFY_LEFT);
		}
	}

	private function drawDate(dc as Dc, layout as ClaudiaLayout, dateTime) as Void {
		if (lastDay != dateTime.day || lastMonth != dateTime.month) {
			lastDay = dateTime.day;
			lastMonth = dateTime.month;
			dateText = ClaudiaFormatting.dateText(lastDay, lastMonth);
		}
		var dayName = WEEK_DAY[dateTime.day_of_week - 1];

		dc.setColor(ClaudiaSettings.DATE, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.rightEdge, layout.monthY, boldDateFont, dateText, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

		dc.setColor(ClaudiaSettings.WEEKDAY, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.rightEdge, layout.dayY, dateFont, dayName, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
	}
}

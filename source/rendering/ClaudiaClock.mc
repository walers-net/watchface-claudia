import Toybox.Graphics;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;

class ClaudiaClock {
	const WEEK_DAY = ["sunday", "monday", "tuesday", "wednesday", "thursday", "friday", "saturday"];
	const MONTH_NAME = ["january", "february", "march", "april", "may", "june", "july", "august", "september", "october", "november", "december"];

	var hourFont = WatchUi.loadResource(Rez.Fonts.fnt_hours);
	var minuteFont = WatchUi.loadResource(Rez.Fonts.fnt_minutes);
	var dateFont = WatchUi.loadResource(Rez.Fonts.fnt_date);
	var boldDateFont = WatchUi.loadResource(Rez.Fonts.fnt_date_bold);

	function draw(dc as Dc, layout as ClaudiaLayout, clockTime) as Void {
		drawTime(dc, layout, clockTime);
		drawDate(dc, layout);
	}

	private function drawTime(dc as Dc, layout as ClaudiaLayout, clockTime) as Void {
		var hourText = ClaudiaFormatting.hourText(clockTime.hour);
		var minutesText = ClaudiaFormatting.minuteText(clockTime.min);
		dc.setColor(ClaudiaSettings.hourColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.hourX, layout.hourY, hourFont, hourText, Graphics.TEXT_JUSTIFY_LEFT);

		dc.setColor(ClaudiaSettings.minutesColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.minutesX, layout.minutesY, minuteFont, minutesText, Graphics.TEXT_JUSTIFY_LEFT);
	}

	private function drawDate(dc as Dc, layout as ClaudiaLayout) as Void {
		var dateTime = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
		var dayName = WEEK_DAY[dateTime.day_of_week - 1];
		var dayNumber = dateTime.day.format("%d");
		var monthName = MONTH_NAME[dateTime.month - 1];

		dc.setColor(ClaudiaSettings.dateColor, Graphics.COLOR_TRANSPARENT);
		dc.drawText(layout.dayX, layout.dayY, dateFont, dayName, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
		dc.drawText(layout.monthX, layout.monthY, boldDateFont, monthName + " " + dayNumber, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
	}
}

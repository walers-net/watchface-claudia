import Toybox.System;

module ClaudiaFormatting {
	const CM_PER_METER = 100;
	const CM_PER_KILOMETER = 100000;
	const CM_PER_FOOT = 30.48;
	const CM_PER_MILE = 160934.4;

	const MIDNIGHT = "midnight";

	const TIME_TEXT = {
		1 => "one",
		2 => "two",
		3 => "three",
		4 => "four",
		5 => "five",
		6 => "six",
		7 => "seven",
		8 => "eight",
		9 => "nine",
		10 => "ten",
		11 => "eleven",
		12 => "twelve",
		13 => "thirteen",
		14 => "fourteen",
		15 => "fifteen",
		16 => "sixteen",
		17 => "seventeen",
		18 => "eighteen",
		19 => "nineteen"
	};

	const TIME_TEXT_TENS = { 20 => "twenty", 30 => "thirty", 40 => "forty", 50 => "fifty" };

	const MONTH_NAMES = ["january", "february", "march", "april", "may", "june", "july", "august", "september", "october", "november", "december"];

	function labelChanged(previous, current) {
		return previous == null ? current != null : !previous.equals(current);
	}

	function dateText(day, month) {
		return day.format("%d") + " " + MONTH_NAMES[month - 1];
	}

	function specialHourText(hour, minute) {
		if (minute == 0) {
			if (hour == 0) {
				return MIDNIGHT;
			}
			if (hour == 12) {
				return "noon";
			}
		}
		return null;
	}

	function displayHour(hour, is24Hour) {
		// Shift before wrapping so both midnight and noon map to twelve.
		return is24Hour ? hour : (hour + 11) % 12 + 1;
	}

	function hourText(hour, is24Hour) {
		return shownHourText(displayHour(hour, is24Hour));
	}

	function shownHourText(shownHour) {
		if (shownHour == 0) {
			return MIDNIGHT;
		}
		return numberText(shownHour);
	}

	function minuteText(minute, shownHour) {
		if (minute == 0) {
			return shownHour > 12 ? null : "o'clock";
		}
		if (minute < 10) {
			return "oh " + TIME_TEXT[minute];
		}
		return numberText(minute);
	}

	function numberText(value) {
		if (value < 20) {
			return TIME_TEXT[value];
		}
		var remainder = value % 10;
		var tens = value - remainder;
		if (remainder > 0) {
			return TIME_TEXT_TENS[tens] + "-" + TIME_TEXT[remainder];
		}
		return TIME_TEXT_TENS[tens];
	}

	// The static heart and the two pulse frames are glyphs in fnt_icons.
	function heartIcon(isLive, lowPower, second) {
		if (!isLive || lowPower) {
			return "H";
		}
		return second % 2 == 0 ? "h" : "i";
	}

	// Keep one pixel visible until empty and reserve the full bar for 100%.
	function batteryFillWidth(level, capacity) {
		if (level <= 0) {
			return 0;
		}
		if (level >= 100) {
			return capacity;
		}
		return 1 + (level.toNumber() * (capacity - 1) / 100);
	}

	// Garmin reports daily distance in centimeters regardless of the display unit.
	function distanceText(centimeters, distanceUnits) {
		if (centimeters == null || centimeters < 0) {
			return null;
		}

		if (distanceUnits == System.UNIT_STATUTE) {
			if (centimeters < CM_PER_MILE) {
				return (centimeters / CM_PER_FOOT).toNumber().format("%d") + "ft";
			}
			return (centimeters / CM_PER_MILE).format("%.1f") + "mi";
		}

		// Use metric units if the device supplies an unknown setting.
		if (centimeters < CM_PER_KILOMETER) {
			return (centimeters / CM_PER_METER).toNumber().format("%d") + "m";
		}
		return (centimeters.toFloat() / CM_PER_KILOMETER).format("%.1f") + "km";
	}
}

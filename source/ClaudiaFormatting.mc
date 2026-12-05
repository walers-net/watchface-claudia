using Toybox.Math;

module ClaudiaFormatting {
    const TIME_TEXT = {
        0  => "o'clock",
        1  => "one",
        2  => "two",
        3  => "three",
        4  => "four",
        5  => "five",
        6  => "six",
        7  => "seven",
        8  => "eight",
        9  => "nine",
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

    function hourText(hour) {
        if (hour == 0) {
            hour = 12;
        } else if (hour > 12) {
            hour -= 12;
        }
        return TIME_TEXT[hour];
    }

    function minuteText(minute) {
        if (minute == 0 || (minute >= 10 && minute < 20)) {
            return TIME_TEXT[minute];
        }
        if (minute < 10) {
            return "o'" + TIME_TEXT[minute];
        }

        var tens = Math.round(minute / 10) * 10;
        var remainder = minute - tens;
        if (remainder > 0) {
            return TIME_TEXT_TENS[tens] + " " + TIME_TEXT[remainder];
        }
        return TIME_TEXT_TENS[tens];
    }

    function distanceText(distance, distanceUnits) {
        var centimeters = distance.toNumber().toFloat();
        if (distanceUnits == 0) {
            if (centimeters < 100000) {
                return (centimeters / 100).format("%d") + "m";
            }
            return (centimeters.toNumber().toFloat() / 100000).format("%.1f") + "km";
        }

        if (centimeters < 160934.4) {
            return (centimeters / 30.48).format("%d") + "ft";
        }
        return (centimeters.toNumber().toFloat() / 160934.4).format("%.1f") + "mi";
    }
}

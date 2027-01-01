import Toybox.SensorHistory;
import Toybox.Time;

class ClaudiaWellness {
	const MAX_AGE_SECONDS = 15 * ClaudiaSettings.SECONDS_PER_MINUTE;

	var altitude = null;
	var stress = null;
	var bodyBattery = null;
	var stressUntil, bodyBatteryUntil;

	function refresh(now, includeAltitude, minuteChanged) as Void {
		if (includeAltitude) {
			altitude = readAltitude(now);
		}
		if (minuteChanged) {
			stress = readHistory(true, now);
			bodyBattery = readHistory(false, now);
		} else {
			// Hide expired scores without polling history again before the next minute.
			if (stress != null && now > stressUntil) {
				stress = null;
			}
			if (bodyBattery != null && now > bodyBatteryUntil) {
				bodyBattery = null;
			}
		}
	}

	function altitudeMeters(value, age) {
		if (value == null || age < 0 || age > MAX_AGE_SECONDS) {
			return null;
		}
		return Toybox.Math.round(value).toNumber();
	}

	private function readAltitude(now) {
		try {
			if (SensorHistory has :getElevationHistory) {
				var options = { :period => new Time.Duration(MAX_AGE_SECONDS) };
				return latestReading(SensorHistory.getElevationHistory(options), now, :altitude);
			}
		} catch (error) {
			return null;
		}
		return null;
	}

	// Query independently so one unavailable sensor cannot hide the other.
	private function readHistory(isStress, now) {
		try {
			var options = { :period => new Time.Duration(MAX_AGE_SECONDS) };
			if (isStress) {
				if (SensorHistory has :getStressHistory) {
					return latestReading(SensorHistory.getStressHistory(options), now, :stress);
				}
			} else if (SensorHistory has :getBodyBatteryHistory) {
				return latestReading(SensorHistory.getBodyBatteryHistory(options), now, :bodyBattery);
			}
		} catch (error) {
			// History access may be restricted by the device.
			return null;
		}
		return null;
	}

	// SensorHistory returns newest first. Skip gaps without discarding a valid zero.
	private function latestReading(history, now, sensor) {
		var sample = history.next();
		while (sample != null) {
			var age = now - sample.when.value();
			if (age > MAX_AGE_SECONDS) {
				break;
			}
			var reading = sensor == :altitude ? altitudeMeters(sample.data, age) : validScore(sample.data, age);
			if (reading != null) {
				if (sensor == :stress) {
					stressUntil = sample.when.value() + MAX_AGE_SECONDS;
				} else if (sensor == :bodyBattery) {
					bodyBatteryUntil = sample.when.value() + MAX_AGE_SECONDS;
				}
				return reading;
			}
			sample = history.next();
		}
		return null;
	}

	function validScore(value, age) {
		if (age >= 0 && age <= MAX_AGE_SECONDS && value != null && value >= 0 && value <= 100) {
			return value.toNumber();
		}
		return null;
	}
}

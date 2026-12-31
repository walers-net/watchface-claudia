import Toybox.SensorHistory;
import Toybox.Time;

class ClaudiaWellness {
	const MAX_AGE = 15 * 60;
	const REFRESH_INTERVAL = 60;

	var stress = null;
	var bodyBattery = null;
	var nextRead = null;

	function invalidate() as Void {
		nextRead = null;
	}

	function needsRefresh(now) {
		return nextRead == null || now >= nextRead || now + REFRESH_INTERVAL < nextRead;
	}

	function refresh(now) as Void {
		if (needsRefresh(now)) {
			nextRead = now + REFRESH_INTERVAL;
			stress = readHistory(true, now);
			bodyBattery = readHistory(false, now);
		}
	}

	// Query independently so one unavailable sensor cannot hide the other.
	private function readHistory(isStress, now) {
		try {
			var options = { :period => new Time.Duration(MAX_AGE) };
			if (isStress) {
				if (SensorHistory has :getStressHistory) {
					return latestScore(SensorHistory.getStressHistory(options), now);
				}
			} else if (SensorHistory has :getBodyBatteryHistory) {
				return latestScore(SensorHistory.getBodyBatteryHistory(options), now);
			}
		} catch (error) {
			// History access may be restricted by the device.
			return null;
		}
		return null;
	}

	// SensorHistory returns newest first. Skip gaps without discarding a valid zero.
	private function latestScore(history, now) {
		var sample = history.next();
		while (sample != null) {
			var age = now - sample.when.value();
			if (age > MAX_AGE) {
				break;
			}
			var score = validScore(sample.data, age);
			if (score != null) {
				// Recheck before either cached score becomes stale.
				var expires = now + MAX_AGE - age + 1;
				if (expires < nextRead) {
					nextRead = expires;
				}
				return score;
			}
			sample = history.next();
		}
		return null;
	}

	function validScore(value, age) {
		if (age >= 0 && age <= MAX_AGE && value != null && value >= 0 && value <= 100) {
			return value.toNumber();
		}
		return null;
	}
}

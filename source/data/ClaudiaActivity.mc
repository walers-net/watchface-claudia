import Toybox.Activity;
import Toybox.ActivityMonitor;

module ClaudiaActivity {
	function readInfo() {
		return ActivityMonitor.getInfo();
	}

	function validHeartRate(value) {
		if (value != null && value > 0 && value != ActivityMonitor.INVALID_HR_SAMPLE) {
			return value;
		}
		return null;
	}

	function liveHeartRate() {
		var activity = Activity.getActivityInfo();
		if (activity != null && (activity has :currentHeartRate)) {
			return validHeartRate(activity.currentHeartRate);
		}
		return null;
	}

	function historicalHeartRate() {
		if (ActivityMonitor has :getHeartRateHistory) {
			var sample = ActivityMonitor.getHeartRateHistory(1, true).next();
			if (sample != null) {
				return validHeartRate(sample.heartRate);
			}
		}
		return null;
	}
}

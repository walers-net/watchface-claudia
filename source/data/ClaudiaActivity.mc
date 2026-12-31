import Toybox.Activity;
import Toybox.ActivityMonitor;

module ClaudiaActivity {
	function readInfo() {
		return ActivityMonitor.getInfo();
	}

	function readHeartRate() {
		var heartRate = null;

		var activity = Activity.getActivityInfo();
		if (activity has :currentHeartRate) {
			heartRate = activity.currentHeartRate;
		}

		if ((heartRate == null or heartRate == 0) and ActivityMonitor has :getHeartRateHistory) {
			var sample = ActivityMonitor.getHeartRateHistory(1, true).next();

			if (sample != null and sample.heartRate != ActivityMonitor.INVALID_HR_SAMPLE) {
				heartRate = sample.heartRate;
			}
		}

		return heartRate;
	}
}

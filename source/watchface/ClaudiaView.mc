import Toybox.Graphics;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;

class ClaudiaRefresh {
	var lastSecond, nextMinuteAt;
	var minuteChanged, activityDue, lastActivityRefresh;

	function invalidate() as Void {
		lastSecond = null;
	}

	function advance(now) {
		if (now == lastSecond) {
			return false;
		}
		var restart = lastSecond == null || now < lastSecond;
		minuteChanged = restart || now >= nextMinuteAt;
		if (minuteChanged) {
			nextMinuteAt = now - now % ClaudiaSettings.SECONDS_PER_MINUTE + ClaudiaSettings.SECONDS_PER_MINUTE;
		}
		activityDue = restart || now - lastActivityRefresh >= ClaudiaSettings.ACTIVITY_INTERVAL_SECONDS;
		if (activityDue) {
			lastActivityRefresh = now;
		}
		lastSecond = now;
		return true;
	}
}

class ClaudiaView extends WatchUi.WatchFace {
	var layout;
	var clock = new ClaudiaClock();
	var wellness = new ClaudiaWellness();
	var fields = new ClaudiaFields();

	var refresh = new ClaudiaRefresh();
	var distanceUnits, distance, calories;
	var heartRate, heartIcon, steps, goalReached, distanceText, floors;

	var aodMinute;
	var lowPower = false;

	function initialize() {
		WatchFace.initialize();
	}

	function onLayout(dc as Dc) as Void {
		layout = new ClaudiaLayout(
			dc.getWidth(), dc.getHeight(),
			dc.getFontHeight(clock.dateFont), dc.getFontHeight(clock.boldDateFont)
		);

		refresh.invalidate();
		aodMinute = null;
	}

	function onShow() as Void {
		refresh.invalidate();
		aodMinute = null;
	}

	function onUpdate(dc as Dc) as Void {
		var now = Time.now();
		if (lowPower) {
			var minute = now.value() / ClaudiaSettings.SECONDS_PER_MINUTE;
			if (minute != aodMinute) {
				var time = Gregorian.info(now, Time.FORMAT_SHORT);
				clock.updateTime(time.hour, time.min, System.getDeviceSettings().is24Hour);
				clock.drawAlwaysOn(dc, layout, minute % 2);
				aodMinute = minute;
			}
			return;
		}

		var seconds = now.value();
		if (!refresh.advance(seconds)) {
			return;
		}

		var fullRedraw = refresh.minuteChanged;
		if (fullRedraw) {
			var settings = System.getDeviceSettings();
			distanceUnits = settings.distanceUnits;
			dc.setColor(ClaudiaSettings.BACKGROUND, ClaudiaSettings.BACKGROUND);
			dc.clear();
			clock.draw(dc, layout, Gregorian.info(now, Time.FORMAT_SHORT), settings.is24Hour);
			fields.drawBattery(dc, layout, System.getSystemStats().battery.toNumber());
		}

		var activityInfo = ClaudiaActivity.readInfo();
		var caloriesChanged = refreshActivity(dc, activityInfo, fullRedraw);
		refreshWellness(dc, activityInfo, seconds, fullRedraw);
		refreshHeart(dc, seconds, fullRedraw || caloriesChanged);
	}

	private function refreshActivity(dc as Dc, activityInfo, fullRedraw) {
		var newSteps = activityInfo.steps;
		var newGoal = (activityInfo has :stepGoal) && newSteps >= activityInfo.stepGoal;
		var stepsChanged = fullRedraw || steps != newSteps || goalReached != newGoal;
		var caloriesChanged = false;
		if (refresh.activityDue) {
			distance = activityInfo.distance;
			caloriesChanged = calories != activityInfo.calories;
			calories = activityInfo.calories;
		}
		if (refresh.activityDue || fullRedraw) {
			var label = fields.formatDistance(distance, distanceUnits);
			stepsChanged = stepsChanged || ClaudiaFormatting.labelChanged(distanceText, label);
			distanceText = label;
		}
		if (stepsChanged) {
			steps = newSteps;
			goalReached = newGoal;
			clearRow(dc, layout.firstY);
			fields.drawSteps(dc, layout, steps, goalReached, distanceText);
		}
		return caloriesChanged;
	}

	private function refreshWellness(dc as Dc, activityInfo, seconds, fullRedraw) as Void {
		var oldStress = wellness.stress;
		var oldBodyBattery = wellness.bodyBattery;
		var oldAltitude = wellness.altitude;
		wellness.refresh(seconds, refresh.activityDue && layout.elevationY != null, fullRedraw);
		if (layout.elevationY != null) {
			var newFloors = (activityInfo has :floorsClimbed) ? activityInfo.floorsClimbed : null;
			if (fullRedraw || floors != newFloors || oldAltitude != wellness.altitude) {
				floors = newFloors;
				clearRow(dc, layout.elevationY);
				fields.drawElevation(dc, layout, floors, wellness.altitude);
			}
		}
		if (fullRedraw || oldStress != wellness.stress || oldBodyBattery != wellness.bodyBattery) {
			clearRow(dc, layout.wellnessY);
			fields.drawWellness(dc, layout, wellness);
		}
	}

	private function refreshHeart(dc as Dc, seconds, redrawRow) as Void {
		var liveRate = ClaudiaActivity.liveHeartRate();
		var newRate = liveRate != null ? liveRate : ClaudiaActivity.historicalHeartRate();
		var oldIcon = heartIcon;
		if (newRate != null) {
			heartIcon = ClaudiaFormatting.heartIcon(liveRate != null, false, seconds);
		}
		if (redrawRow || newRate != heartRate) {
			heartRate = newRate;
			clearRow(dc, layout.heartY);
			fields.drawHeartRow(dc, layout, heartRate, heartIcon, calories);
		} else if (heartRate != null && ClaudiaFormatting.labelChanged(oldIcon, heartIcon)) {
			dc.setColor(ClaudiaSettings.BACKGROUND, Graphics.COLOR_TRANSPARENT);
			dc.fillRectangle(layout.screenGap, layout.bpmY, layout.leftX - layout.screenGap, layout.fieldHeight);
			fields.drawHeartIcon(dc, layout, heartIcon);
		}
	}

	private function clearRow(dc as Dc, y) as Void {
		if (!refresh.minuteChanged) {
			dc.setColor(ClaudiaSettings.BACKGROUND, Graphics.COLOR_TRANSPARENT);
			dc.fillRectangle(0, layout.rowTop(y), dc.getWidth(), layout.fieldHeight);
		}
	}

	function onExitSleep() as Void {
		refresh.invalidate();
		lowPower = false;
		WatchUi.requestUpdate();
	}

	function onEnterSleep() as Void {
		lowPower = true;
		aodMinute = null;
		WatchUi.requestUpdate();
	}
}

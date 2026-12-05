import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

import Toybox.Activity;
import Toybox.ActivityMonitor;

import Toybox.Math;

import Toybox.Time;
import Toybox.Time.Gregorian;

class ClaudiaView extends WatchUi.WatchFace {

    var screen_width, screen_gap;

    var dist_metrics = 0;            // 0 = Metric, 1 = Statute

    var hour_x, hour_y;
    var minutes_x, minutes_y;

    const WEEK_DAY = ["sunday", "monday", "tuesday", "wednesday", "thursday", "friday", "saturday"];
    const MONTH_NAME = ["january", "february", "march", "april", "may", "june", "july", "august", "september", "october", "november", "december"];

    var day_x, day_y;
    var month_x, month_y;

    var fields_left_x, fields_right_x;
    var fields_l1_y, fields_l2_y, fields_l3_y;

    var hrm_beating as Array = ["h", "i"];

    var fnt_hours = WatchUi.loadResource(Rez.Fonts.fnt_hours);
    var fnt_minutes = WatchUi.loadResource(Rez.Fonts.fnt_minutes);
    var fnt_date = WatchUi.loadResource(Rez.Fonts.fnt_date);
    var fnt_date_bold = WatchUi.loadResource(Rez.Fonts.fnt_date_bold);
    var fnt_datafields = WatchUi.loadResource(Rez.Fonts.fnt_datafields);
    var fnt_icons = WatchUi.loadResource(Rez.Fonts.fnt_icons);

    var is_display = true;
    var is_display_clear = false;

    var is_1hz = false;
    var is_lowpower = false;

    function initialize() {
        WatchFace.initialize();

        if (Toybox.WatchUi.WatchFace has :onPartialUpdate) {
            is_1hz = true;
        }
    }

    function onLayout(dc as Dc) as Void {
        var deviceSettings = System.getDeviceSettings();
        screen_width = deviceSettings.screenWidth;
        dist_metrics = deviceSettings.distanceUnits;

        switch (screen_width) {
            case 240:
                positionFields(dc, deviceSettings.screenHeight, 10, 28, 4, 46, 25);
                break;
            case 320:
                positionFields(dc, deviceSettings.screenHeight, 15, 30, 5, 64, 28);
                break;
        }

        is_display = true;
        is_display_clear = false;
        is_lowpower = false;
    }

    private function positionFields(dc as Dc, screenHeight, gap, iconGap, hourInset, lineHeight, fieldHeight) as Void {
        screen_gap = gap;
        var centerY = Math.round(screenHeight / 2);
        hour_x = gap;
        hour_y = gap - hourInset;
        minutes_x = gap;
        minutes_y = hour_y + lineHeight;
        day_x = screen_width - gap - 1;
        day_y = centerY - Math.round(dc.getFontHeight(fnt_date) / 2) + 2;
        month_x = screen_width - gap;
        month_y = centerY + Math.round(dc.getFontHeight(fnt_date_bold) / 2) - 2;
        fields_left_x = gap + iconGap;
        fields_right_x = screen_width - gap - iconGap;
        fields_l3_y = screenHeight - gap - 9;
        fields_l2_y = fields_l3_y - fieldHeight;
        fields_l1_y = fields_l2_y - fieldHeight;
    }

    function onShow() as Void {
        is_display = true;
        is_lowpower = false;
    }

    function onUpdate(dc as Dc) as Void {
        if (is_display == false) {

            if (is_display_clear == false) {
                dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
                dc.clear();

                is_display_clear = true;
            }

            return;
        }

        dc.setColor(ClaudiaSettings.background_color, ClaudiaSettings.background_color);
        dc.clear();

        var clockTime = System.getClockTime();
        var deviceSettings = System.getDeviceSettings();
        var activityInfo = ActivityMonitor.getInfo();

        drawTime(dc, clockTime);
        drawDate(dc);
        drawActivity(dc, activityInfo, deviceSettings.notificationCount, clockTime.sec);
    }

    private function drawTime(dc as Dc, clockTime) as Void {
        var hour_text = ClaudiaFormatting.hourText(clockTime.hour);
        var minutes_text = ClaudiaFormatting.minuteText(clockTime.min);
        dc.setColor(ClaudiaSettings.hour_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(hour_x, hour_y, fnt_hours, hour_text, Graphics.TEXT_JUSTIFY_LEFT);

        dc.setColor(ClaudiaSettings.minutes_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(minutes_x, minutes_y, fnt_minutes, minutes_text, Graphics.TEXT_JUSTIFY_LEFT);
    }

    private function drawDate(dc as Dc) as Void {
        var date_time = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        var day_name = WEEK_DAY[date_time.day_of_week - 1];
        var day_number = date_time.day.format("%d");
        var month_name = MONTH_NAME[date_time.month - 1];

        dc.setColor(ClaudiaSettings.date_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(day_x, day_y, fnt_date, day_name, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
        dc.drawText(month_x, month_y, fnt_date_bold, month_name + " " + day_number, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    private function drawActivity(dc as Dc, activity_info as ActivityMonitor.Info, notificationCount, second) as Void {
        var hrm_value = readHeartRate();
        dc.setColor(ClaudiaSettings.datafields_color, Graphics.COLOR_TRANSPARENT);

        dc.drawText(fields_left_x, fields_l1_y, fnt_datafields, activity_info.steps.format("%d"), Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

        var distanceText = ClaudiaFormatting.distanceText(activity_info.distance, dist_metrics);
        dc.drawText(fields_right_x, fields_l1_y, fnt_datafields, distanceText, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

        if (hrm_value != null) {
            dc.drawText(fields_left_x, fields_l2_y, fnt_datafields, hrm_value.format("%d") + "bpm", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
        }

        dc.drawText(fields_right_x, fields_l2_y, fnt_datafields, activity_info.calories.format("%d"), Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

        dc.drawText(fields_left_x, fields_l3_y, fnt_datafields, notificationCount.format("%d"), Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

        var battery_level = System.getSystemStats().battery;
        dc.drawText(fields_right_x, fields_l3_y, fnt_datafields, battery_level.format("%d") + "%", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

        dc.setColor(ClaudiaSettings.icon_steps_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(screen_gap + 1, fields_l1_y - 1, fnt_icons, "S", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

        if (activity_info has :stepGoal) {
            if (activity_info.steps >= activity_info.stepGoal) {
                dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
                dc.drawText(screen_gap + 3, fields_l1_y - 2, fnt_icons, "V", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
            }
        }

        dc.setColor(ClaudiaSettings.icon_distance_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(screen_width - screen_gap - 2, fields_l1_y - 1, fnt_icons, "d", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

        if (hrm_value != null) {
            var hrm_string = is_lowpower ? "H" : hrm_beating[second % 2];

            dc.setColor(ClaudiaSettings.icon_hrm_color, Graphics.COLOR_TRANSPARENT);
            dc.drawText(screen_gap + 1, fields_l2_y, fnt_icons, hrm_string, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
        }

        dc.setColor(ClaudiaSettings.icon_calories_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(screen_width - screen_gap - 2, fields_l2_y, fnt_icons, "C", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);

        var notif_icon = notificationCount == 0 ? "M" : "m";

        dc.setColor(ClaudiaSettings.icon_notifs_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(screen_gap + 1, fields_l3_y, fnt_icons, notif_icon, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

        dc.setColor(ClaudiaSettings.icon_battery_color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(screen_width - screen_gap - 2, fields_l3_y, fnt_icons, "B", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    private function readHeartRate() {
        var hrm_value = null;

        var activity_hrm = Activity.getActivityInfo();
        if (activity_hrm has :currentHeartRate) {
            hrm_value = activity_hrm.currentHeartRate;
        }

        if ((hrm_value == null or hrm_value == 0) and ActivityMonitor has :getHeartRateHistory) {
            var hrm_sample = ActivityMonitor.getHeartRateHistory(1, true).next();

            if (hrm_sample != null and hrm_sample.heartRate != ActivityMonitor.INVALID_HR_SAMPLE) {
                hrm_value = hrm_sample.heartRate;
            }
        }

        return hrm_value;
    }

    function onExitSleep() as Void {
        is_display = true;
        is_display_clear = false;
        is_lowpower = false;

        if (is_1hz == false) {
            WatchUi.requestUpdate();
        }
    }

    function onEnterSleep() as Void {
        var device_settings = System.getDeviceSettings();

        if (device_settings has :requiresBurnInProtection && device_settings.requiresBurnInProtection) {
            is_display = false;
        } else {
            is_display = true;
        }

        is_display_clear = false;
        is_lowpower = true;

        if (is_1hz == false) {
            WatchUi.requestUpdate();
        }
    }
}

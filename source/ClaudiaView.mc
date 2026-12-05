import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

import Toybox.UserProfile;
import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.SensorHistory;

import Toybox.Math;

import Toybox.Time;
import Toybox.Time.Gregorian;


class ClaudiaView extends WatchUi.WatchFace {

	// -- Screen vars ...
	var screen_width, screen_height, center_x, center_y;
	var screen_gap;


	// -- Metrics default settings ...
	var dist_metrics			= 0;			// 0 = Metric, 1 = Statute


	// -- Time stuff ...
	var hour_text, minutes_text;
	var hour_now, minutes_now;
	var minutes_tens, minutes;

	var hour_x, hour_y;
	var minutes_x, minutes_y;


	// -- Date stuff ...
	const WEEK_DAY			= ["sunday", "monday", "tuesday", "wednesday", "thursday", "friday", "saturday"];
	const MONTH_NAME		= ["january", "february", "march", "april", "may", "june", "july", "august", "september", "october", "november", "december"];

	var day_x, day_y;
	var month_x, month_y;


	// -- Elements & fields vars ...
	var field_size, field_gap;
	var fields_left_x, fields_right_x;
	var fields_l1_y, fields_l2_y, fields_l3_y;

	var icon_gap;


	// -- Notification default icon ...
	var notif_icon = "M";


	// -- HRM: Default + animation icons..
	var hrm_value, hrm_sample;

	var hrm_string		= "H";
	var hrm_beating as Array	= ["h", "i"];



	// -- Fonts and bitmaps ---------------------------------------------------
	var fnt_hours			= WatchUi.loadResource(Rez.Fonts.fnt_hours);
	var fnt_minutes			= WatchUi.loadResource(Rez.Fonts.fnt_minutes);
	var fnt_date			= WatchUi.loadResource(Rez.Fonts.fnt_date);
	var fnt_date_bold		= WatchUi.loadResource(Rez.Fonts.fnt_date_bold);
	var fnt_datafields		= WatchUi.loadResource(Rez.Fonts.fnt_datafields);
	var fnt_icons			= WatchUi.loadResource(Rez.Fonts.fnt_icons);



	// -- Diplay behaviour vars -----------------------------------------------

	// -- Screen display on/off ...
	var is_display			= true;
	var is_display_clear	= false;


	// -- 1Hz mode ...
	var is_1hz				= false;
	var is_lowpower			= false;




    function initialize() {
        WatchFace.initialize();

 		// -- is 1hz mode supported ?
		if ( Toybox.WatchUi.WatchFace has :onPartialUpdate ) {
			is_1hz = true;
		}
    }



    // Load your resources here
    function onLayout(dc as Dc) as Void {
    	// setLayout(Rez.Layouts.WatchFace(dc));

		// -- Prepare device settings collections -----------------------------
		var device_settings		= System.getDeviceSettings();


		// -- Get screen dimensions ...
		// screen_shape			= device_settings.screenShape;
		screen_width			= device_settings.screenWidth;
		screen_height			= device_settings.screenHeight;

		// -- Compute screen center ...
		center_x				= Math.round(screen_width / 2);
		center_y				= Math.round(screen_height / 2);

		// -- Get metric ...
		dist_metrics			= device_settings.distanceUnits;


		switch ( screen_width ) {
			// -- Venu Sq (240x240)
			case 240:
				// -- Screen postion settings ...
				screen_gap				= 10;
				icon_gap				= 28;

				// Time ...
				hour_x					= screen_gap;
				hour_y					= screen_gap - 4;
				minutes_x				= screen_gap;
				minutes_y				= hour_y + 46;

				// Date ...
				day_x					= screen_width - screen_gap - 1;
				day_y					= center_y - Math.round(dc.getFontHeight(fnt_date) / 2) + 2;
				month_x					= screen_width - screen_gap;
				month_y					= center_y + Math.round(dc.getFontHeight(fnt_date_bold) / 2) - 2;

				// -- vars ...
				field_size		= 25;				// font size
				field_gap		= 9;				// gap

				// -- fields X poistion ...
				fields_left_x	= screen_gap + icon_gap;
				fields_right_x	= screen_width - screen_gap - icon_gap;

				// -- fields Y position ...
				fields_l1_y		= screen_height - screen_gap - 2 * field_size - field_gap;
				fields_l2_y		= screen_height - screen_gap - field_size - field_gap;
				fields_l3_y		= screen_height - screen_gap - field_gap;

				break;

			// -- Venu Sq2 (320x360) > (1.33 x 1.5)
			case 320:
				// -- Screen postion settings ...
				screen_gap				= 15;
				icon_gap				= 30;

				// Time ...
				hour_x					= screen_gap;
				hour_y					= screen_gap - 5;
				minutes_x				= screen_gap;
				minutes_y				= hour_y + 64;

				// Date ...
				day_x					= screen_width - screen_gap - 1;
				day_y					= center_y - Math.round(dc.getFontHeight(fnt_date) / 2) + 2;
				month_x					= screen_width - screen_gap;
				month_y					= center_y + Math.round(dc.getFontHeight(fnt_date_bold) / 2) - 2;

				// -- vars ...
				field_size		= 28;				// font size
				field_gap		= 9;				// gap

				// -- fields X poistion ...
				fields_left_x	= screen_gap + icon_gap;
				fields_right_x	= screen_width - screen_gap - icon_gap;

				// -- fields Y position ...
				fields_l1_y		= screen_height - screen_gap - 2 * field_size - field_gap;
				fields_l2_y		= screen_height - screen_gap - field_size - field_gap;
				fields_l3_y		= screen_height - screen_gap - field_gap;

				break;
		}
// System.println(screen_width);
// System.println(screen_height);


		// -- Display On / 1hz mode on ...
		is_display			= true;
		is_display_clear	= false;
		is_lowpower			= false;
    }



    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() as Void {
		is_display	= true;
		is_lowpower	= false;
    }



    // Update the view
    function onUpdate(dc as Dc) as Void {

		// -- Display is set to off, clear the screen, do nothing -------------
		if ( is_display	== false ) {

			if ( is_display_clear == false ) {
				dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
				dc.clear();

				is_display_clear = true;
			}

			return;
		}

		// -- Clear screen ----------------------------------------------------
		dc.setColor(stp_background_color, stp_background_color);
		dc.clear();

// -- Debug square ...
//dc.setPenWidth(1);
//dc.setColor(stp_hour_color, Graphics.COLOR_TRANSPARENT);
//dc.drawRectangle(screen_gap, screen_gap, screen_width - screen_gap * 2, screen_height - screen_gap * 2);
//dc.drawRoundedRectangle(screen_gap, screen_gap, screen_width, screen_height, 2);



		// -- Get all needed data ---------------------------------------------
		var clock_time		= System.getClockTime();
		var device_settings	= System.getDeviceSettings();
		var activity_info	= ActivityMonitor.getInfo();



		// -- Converte time to text -------------------------------------------
		hour_now		= clock_time.hour;
		minutes_now		= clock_time.min;

		// -- Convert hours to text ...
		if ( hour_now == 0 ) {
			hour_now = 12;
		}

		if ( hour_now > 12 ) {
			hour_now = hour_now - 12;
		}

		hour_text = TIME_TEXT[hour_now];


		// -- Convert minutes to text ...
		if ( minutes_now == 0 )
		{
			minutes_text = TIME_TEXT[minutes_now];
		}
		else if ( minutes_now > 0 and minutes_now < 10 )
		{
			minutes_text = "o'" + TIME_TEXT[minutes_now];
		}
		else if ( minutes_now < 20 )
		{
			minutes_text = TIME_TEXT[minutes_now];
		}
		else
		{
			minutes_tens 	= Math.round(minutes_now / 10);
			minutes_tens	= minutes_tens * 10;
			minutes			= minutes_now - minutes_tens;

			if (minutes > 0) {
				minutes_text = TIME_TEXT_TENS[minutes_tens] + " " + TIME_TEXT[minutes];
			} else {
				minutes_text = TIME_TEXT_TENS[minutes_tens];
			}
		}

		dc.setColor(stp_hour_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(hour_x, hour_y, fnt_hours, hour_text, Graphics.TEXT_JUSTIFY_LEFT);

		dc.setColor(stp_minutes_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(minutes_x, minutes_y, fnt_minutes, minutes_text, Graphics.TEXT_JUSTIFY_LEFT);


		// -- Date ------------------------------------------------------------
		// -- Get actual date ...
		var date_time			= Gregorian.info(Time.now(), Time.FORMAT_SHORT);
		var day_name			= WEEK_DAY[date_time.day_of_week - 1];
		var day_number			= date_time.day.format("%d");
		var month_name			= MONTH_NAME[date_time.month - 1];
//		var year_number			= date_time.year.toString();

		dc.setColor(stp_date_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(day_x, day_y, fnt_date, day_name, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
		dc.drawText(month_x, month_y, fnt_date_bold, month_name + " " + day_number, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);


		// == Data fields =====================================================
		dc.setColor(stp_datafields_color, Graphics.COLOR_TRANSPARENT);
//		dc.drawText(screen_width - screen_gap, 133, fnt_icons, "ABCDEFG", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);
//		dc.drawText(screen_gap, 145, fnt_icons, "BbCDdHhiMmSV", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- Steps -----------------------------------------------------------
		dc.drawText(fields_left_x, fields_l1_y, fnt_datafields, activity_info.steps.format(steps_format), Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
// dc.drawText(screen_gap + icon_gap, fields_l1_y - 21, fnt_datafields, "pmbpmbpmbpmbpmbpmb", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- Distance --------------------------------------------------------
		var display_string = null;

		// -- Display as distance ... (in cm)
		var distance_value = activity_info.distance.toNumber().toFloat();

		// -- Compute in metric ...
		if ( dist_metrics == 0 ) {

			if ( distance_value < 100000 ) {
				// Convert distance to m ...
				display_string = (distance_value / 100).format(m_format) + "m";
			} else {
				// convert distance to Km ...
				display_string = (distance_value.toNumber().toFloat() / 100000).format(km_format) + "km";
			}

		} else {

			if ( distance_value < 160934.4 ) {
				// Convert distance to foot/feet ...
				display_string = (distance_value / 30.48).format(ft_format) + "ft";
			} else {
				// convert distance to mile(s) ...
				display_string = (distance_value.toNumber().toFloat() / 160934.4).format(mi_format) + "mi";
			}
		}

		dc.drawText(fields_right_x, fields_l1_y, fnt_datafields, display_string, Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- HRM -------------------------------------------------------------
		hrm_value		= null;
		hrm_sample		= null;

		// -- Get realtime HR ...
		var activity_hrm	= Activity.getActivityInfo();
		if (activity_hrm has :currentHeartRate)
		{
			hrm_value = activity_hrm.currentHeartRate;
		}

		// -- Fall back to historical measurements ...
		if ( (hrm_value == null or hrm_value == 0) and ActivityMonitor has :getHeartRateHistory)
		{
			hrm_sample = ActivityMonitor.getHeartRateHistory(1, true).next();

			if ( hrm_sample != null and hrm_sample.heartRate != ActivityMonitor.INVALID_HR_SAMPLE ) {
				hrm_value = hrm_sample.heartRate;
			}
		}

		if ( hrm_value != null ) {
			dc.drawText(fields_left_x, fields_l2_y, fnt_datafields, hrm_value.format(hrm_format) + "bpm", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
		}


		// -- Calories --------------------------------------------------------
		dc.drawText(fields_right_x, fields_l2_y, fnt_datafields, activity_info.calories.format(cals_format), Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- Notifications ---------------------------------------------------
		dc.drawText(fields_left_x, fields_l3_y, fnt_datafields, device_settings.notificationCount.format(notif_format), Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- Battery level ---------------------------------------------------
		var battery_level	= System.getSystemStats().battery;
		dc.drawText(fields_right_x, fields_l3_y, fnt_datafields, battery_level.format(battery_format) + "%", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);



		// == Draw Icons ======================================================

		// -- Steps -----------------------------------------------------------
		dc.setColor(icon_steps_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(screen_gap + 1, fields_l1_y - 1, fnt_icons , "S", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);

		// -- Check mark when goal is reached ...
		if ( activity_info has :stepGoal ) {
			if ( activity_info.steps >= activity_info.stepGoal ) {
				dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
				dc.drawText(screen_gap + 3, fields_l1_y - 2, fnt_icons, "V", Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
			}
		}


		// -- Distance --------------------------------------------------------
		dc.setColor(icon_distance_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(screen_width - screen_gap - 2, fields_l1_y - 1, fnt_icons, "d", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- HRM -------------------------------------------------------------
		if ( hrm_value != null ) {
			if ( is_lowpower == true ) {
				hrm_string		= "H";
			} else {
				hrm_string 		= hrm_beating[ clock_time.sec % 2 ];
			}

			dc.setColor(icon_hrm_color, Graphics.COLOR_TRANSPARENT);
			dc.drawText(screen_gap + 1, fields_l2_y, fnt_icons, hrm_string, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
		}


		// -- Calories --------------------------------------------------------
		dc.setColor(icon_calories_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(screen_width - screen_gap - 2, fields_l2_y, fnt_icons, "C", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- Notifications ---------------------------------------------------
		if ( device_settings.notificationCount == 0 ) { 
			notif_icon = "M";
		} else {
			notif_icon = "m";
		}

		dc.setColor(icon_notifs_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(screen_gap + 1, fields_l3_y, fnt_icons, notif_icon, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);


		// -- Battery ---------------------------------------------------------
		dc.setColor(icon_battery_color, Graphics.COLOR_TRANSPARENT);
		dc.drawText(screen_width - screen_gap - 2, fields_l3_y, fnt_icons, "B", Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER);


        // Call the parent onUpdate function to redraw the layout
		//	View.onUpdate(dc);
    }



    // Called when this View is removed from the screen. Save the
    // state of this View here. This includes freeing resources from
    // memory.
    function onHide() as Void {
    }



    // The user has just looked at their watch. Timers and animations may be started here.
    function onExitSleep() as Void {
		is_display			= true;
		is_display_clear	= false;
		is_lowpower			= false;

		if ( is_1hz == false ) {
			WatchUi.requestUpdate();
		}
    }



    // Terminate any active timers and prepare for slow updates.
    function onEnterSleep() as Void {
		var device_settings		= System.getDeviceSettings();

		if ( device_settings has :requiresBurnInProtection && device_settings.requiresBurnInProtection ) {
			is_display	= false;
		} else {
			is_display	= true;
		}

		is_display_clear	= false;
		is_lowpower			= true;

		if ( is_1hz == false ) {
			WatchUi.requestUpdate();
		}
    }


/*
	// Set clipping region to previously-displayed seconds text only.
	// Clear background, clear clipping region, then draw new seconds.
	function onPartialUpdate(dc) {
	}
*/

	// -- Create a fake outline ...
//	function draw_outline(dc, which_x, which_y, which_font, which_string, which_color, which_align, is_outline) {

		// -- Draw oultine ...
//		if ( is_outline == true ) {
//			dc.setColor(stp_fx_color, Graphics.COLOR_TRANSPARENT);

//			for ( var outline_x = -2; outline_x <= 2; outline_x += 2 ) {
//				for ( var outline_y = -2; outline_y <= 2; outline_y += 2 ) {
//					if ( outline_x != 0 or outline_y != 0 ) {
//						dc.drawText(which_x + outline_x, which_y + outline_y, which_font, which_string, which_align);
//					}
//				}
//			}
//		}

//		// -- draw text ...
//		dc.setColor(which_color, Graphics.COLOR_TRANSPARENT);
//		dc.drawText(which_x, which_y, which_font, which_string, which_align);
//	}
}

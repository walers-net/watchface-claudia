using Toybox.Application;
using Toybox.Application.Properties;
using Toybox.Graphics;


/* ============================================================================
-- Color list definitions ...
============================================================================ */
const COLOR_LIST_ALL		= [Graphics.COLOR_WHITE, Graphics.COLOR_LT_GRAY, Graphics.COLOR_DK_GRAY, Graphics.COLOR_BLACK, Graphics.COLOR_DK_RED, Graphics.COLOR_RED, Graphics.COLOR_ORANGE, Graphics.COLOR_YELLOW, Graphics.COLOR_GREEN, Graphics.COLOR_DK_GREEN, Graphics.COLOR_BLUE, Graphics.COLOR_DK_BLUE, Graphics.COLOR_PURPLE, Graphics.COLOR_PINK];

/* ============================================================================
-- Time to Text constants ...
============================================================================ */
const TIME_TEXT =
	{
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


const TIME_TEXT_TENS = { 20 => "twenty", 30 => "thirty", 40 => "forty", 50 => "fifty"};



/* ============================================================================
-- Settings defaults ...
============================================================================ */
var stp_background_color		= COLOR_LIST_ALL[3];		// black

var stp_hour_color				= COLOR_LIST_ALL[0];		// white
var stp_minutes_color			= COLOR_LIST_ALL[1];		// light gray
var stp_date_color				= COLOR_LIST_ALL[7];		// yellow
var stp_datafields_color		= COLOR_LIST_ALL[0];		// white


// -- Icons colors ...
var stp_icons_colored		= true;

var icon_steps_color		= stp_datafields_color;
var icon_distance_color		= stp_datafields_color;
var icon_hrm_color			= stp_datafields_color;
var icon_calories_color		= stp_datafields_color;
//var icon_stress_color		= stp_datafields_color;
//var icon_bodybattery_color	= stp_datafields_color;
var icon_notifs_color		= stp_datafields_color;
var icon_battery_color		= stp_datafields_color;


// -- Default Fields format ...
var notif_format	= "%d";
var battery_format	= "%d";
var hrm_format		= "%d";
var steps_format	= "%d";
var cals_format		= "%d";


// -- Default Distances format ...
var m_format		= "%d";
var km_format		= "%.1f";
var ft_format		= "%d";
var mi_format		= "%.1f";



class ClaudiaApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    function onStart(state) as Void {
    }

    // onStop() is called when your application is exiting
    function onStop(state) as Void {
    }

    // Return the initial view of your application here
    function getInitialView() {
		load_settings();
        return [ new ClaudiaView() ];
    }

    // New app settings have been received so trigger a UI update
    function onSettingsChanged() as Void {
		load_settings();
        WatchUi.requestUpdate();
    }


	// -- Load settings ...
	function load_settings() {
		stp_background_color	= COLOR_LIST_ALL[Application.Properties.getValue("background_color")];

		stp_hour_color			= COLOR_LIST_ALL[Application.Properties.getValue("hour_color")];
		stp_minutes_color		= COLOR_LIST_ALL[Application.Properties.getValue("minutes_color")];
		stp_date_color			= COLOR_LIST_ALL[Application.Properties.getValue("date_color")];

		stp_datafields_color	= COLOR_LIST_ALL[Application.Properties.getValue("datafields_color")];

		if ( stp_icons_colored == true ) {
			icon_steps_color		= COLOR_LIST_ALL[10];			// light blue
			icon_distance_color		= COLOR_LIST_ALL[10];			// light blue
			icon_hrm_color			= COLOR_LIST_ALL[5];			// light red
			icon_calories_color		= COLOR_LIST_ALL[6];			// orange
//			icon_stress_color		= COLOR_LIST_ALL[7];			// yellow
//			icon_bodybattery_color	= COLOR_LIST_ALL[7];			// yellow
			icon_notifs_color		= COLOR_LIST_ALL[9];			// light green
			icon_battery_color		= COLOR_LIST_ALL[0];			// white
		} else {
			icon_steps_color		= stp_datafields_color;
			icon_distance_color		= stp_datafields_color;
			icon_hrm_color			= stp_datafields_color;
			icon_calories_color		= stp_datafields_color;
//			icon_stress_color		= stp_datafields_color;
//			icon_bodybattery_color	= stp_datafields_color;
			icon_notifs_color		= stp_datafields_color;
			icon_battery_color		= stp_datafields_color;
		}
	}
}



function getApp() as ClaudiaApp {
    return Application.getApp() as ClaudiaApp;
}
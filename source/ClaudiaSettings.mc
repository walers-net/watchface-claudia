using Toybox.Application.Properties;
using Toybox.Graphics;

module ClaudiaSettings {
    const COLORS = [Graphics.COLOR_WHITE, Graphics.COLOR_LT_GRAY, Graphics.COLOR_DK_GRAY, Graphics.COLOR_BLACK, Graphics.COLOR_DK_RED, Graphics.COLOR_RED, Graphics.COLOR_ORANGE, Graphics.COLOR_YELLOW, Graphics.COLOR_GREEN, Graphics.COLOR_DK_GREEN, Graphics.COLOR_BLUE, Graphics.COLOR_DK_BLUE, Graphics.COLOR_PURPLE, Graphics.COLOR_PINK];

    var background_color = COLORS[3];
    var hour_color = COLORS[0];
    var minutes_color = COLORS[1];
    var date_color = COLORS[7];
    var datafields_color = COLORS[0];
    var icons_colored = true;
    var icon_steps_color = datafields_color;
    var icon_distance_color = datafields_color;
    var icon_hrm_color = datafields_color;
    var icon_calories_color = datafields_color;
    var icon_notifs_color = datafields_color;
    var icon_battery_color = datafields_color;

    function load() as Void {
        background_color = COLORS[Properties.getValue("background_color")];
        hour_color = COLORS[Properties.getValue("hour_color")];
        minutes_color = COLORS[Properties.getValue("minutes_color")];
        date_color = COLORS[Properties.getValue("date_color")];
        datafields_color = COLORS[Properties.getValue("datafields_color")];
        if (icons_colored) {
            icon_steps_color = COLORS[10];
            icon_distance_color = COLORS[10];
            icon_hrm_color = COLORS[5];
            icon_calories_color = COLORS[6];
            icon_notifs_color = COLORS[9];
            icon_battery_color = COLORS[0];
        } else {
            icon_steps_color = datafields_color;
            icon_distance_color = datafields_color;
            icon_hrm_color = datafields_color;
            icon_calories_color = datafields_color;
            icon_notifs_color = datafields_color;
            icon_battery_color = datafields_color;
        }
    }
}

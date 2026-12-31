# Cláudia

Cláudia displays the time in English words on a 12-hour clock, with the date,
steps, distance, heart rate, calories, notifications and battery level.

In Garmin Connect, open Cláudia’s settings and scroll to **About** to see
the version, build number and developer. Cláudia is free and always will be.

The weekday appears above the day and month, for example `thursday` above `31 december`.
By default, hours are bold white and minutes are regular light gray.
For example, 08:05 reads “eight oh five” and 08:27 reads “eight twenty-seven”.
To regenerate the regular minute bitmaps on macOS, run `swift tools/minutes.swift`
from the project root using Helvetica Neue.

## Features by model

**Shown** means Cláudia displays the value or indicator. **Watch** means the
watch supports the feature but Cláudia does not display it. Connect IQ may
restrict which watch features a watch face can access. **No** means the model
lacks the feature.

| Feature | Venu Sq | Sq Music | Sq 2 | Sq 2 Music |
| --- | --- | --- | --- | --- |
| Time and date | Shown | Shown | Shown | Shown |
| Steps and daily goal check mark | Shown | Shown | Shown | Shown |
| Distance (metric or imperial) | Shown | Shown | Shown | Shown |
| Calories burned | Shown | Shown | Shown | Shown |
| Heart rate (bpm) | Shown | Shown | Shown | Shown |
| Battery percentage | Shown | Shown | Shown | Shown |
| Notification count | Shown | Shown | Shown | Shown |
| Intensity minutes and inactivity alerts | Watch | Watch | Watch | Watch |
| Resting heart rate | Watch | Watch | Watch | Watch |
| Body Battery and stress | Watch | Watch | Watch | Watch |
| Blood oxygen (SpO₂) | Watch | Watch | Watch | Watch |
| Sleep tracking | Watch | Watch | Watch | Watch |
| GPS and weather | Watch | Watch | Watch | Watch |
| Sunrise and sunset | Watch | Watch | Watch | Watch |
| Bluetooth connection | Watch | Watch | Watch | Watch |
| Alarms and Do Not Disturb | Watch | Watch | Watch | Watch |
| Health Snapshot | No | No | Watch | Watch |
| Offline music storage | No | Watch | No | Watch |
| Floors climbed or descended | No | No | No | No |
| Barometric altitude | No | No | No | No |

When a live heart rate is unavailable, Cláudia checks the latest heart rate
sample. It displays a single reading when available, without a history graph.

All four models count steps on stairs. None has a barometric altimeter to
measure how many floors you climb or descend.

## Displays and colors

The layout reserves a 2 px margin along all four screen edges.
All four models support 16-bit color (65,536 possible colors).

| Models | Display | Resolution |
| --- | --- | --- |
| Venu Sq and Venu Sq Music | LCD | 240 × 240 |
| Venu Sq 2 and Venu Sq 2 Music | AMOLED | 320 × 360 |

In Garmin Connect, choose a color separately for the background, hours,
minutes, date and data field text. All data fields share one text color.
The default background is black, with white hours, light gray minutes,
a yellow date and white data field text.

When Cláudia starts or reloads settings, each missing, unreadable or invalid
color uses its own default. Other saved choices stay intact. Cláudia ignores
settings from other versions that it does not recognize.

Each setting offers the same 14 colors. The palette includes white, light gray,
dark gray, black, dark red, red, orange, yellow, green, dark green, blue,
dark blue, purple and pink.

Icons use fixed colors. Steps and distance are blue, heart rate is red,
calories are orange, notifications are dark green and the battery is white.
Garmin Connect has no monochrome switch or individual icon color controls.

## Native fonts

Cláudia uses six custom bitmap fonts for hours, minutes, regular and bold
date text, data fields and icons. These native alternatives come from
Garmin’s worldwide (`ww`) simulator profiles.

| Toybox.Graphics constant | Venu Sq / Sq Music | Venu Sq 2 / Sq 2 Music |
| --- | --- | --- |
| `FONT_XTINY` | Roboto Medium Regular | Roboto Condensed XS |
| `FONT_TINY` | Roboto Medium Regular | Roboto Condensed Small |
| `FONT_SMALL` | Roboto Medium Regular | Roboto Condensed Medium |
| `FONT_MEDIUM` | Roboto Medium Regular | Roboto Condensed Large |
| `FONT_LARGE` | Roboto Large Bold | Roboto Condensed XL |
| `FONT_NUMBER_MILD` | Bold Number Font 1 | Yantramanav Number XS |
| `FONT_NUMBER_MEDIUM` | Bold Number Font 2 | Yantramanav Number Small |
| `FONT_NUMBER_HOT` | Bold Number Font 3 | Yantramanav Number Large |
| `FONT_NUMBER_THAI_HOT` | Bold Number Font 4 | Yantramanav Number XL |

Each row also has a `FONT_SYSTEM_*` equivalent with the same mapping, giving
18 shared constants. Only the Sq 2 profiles include `FONT_GLANCE` and
`FONT_GLANCE_NUMBER`.

On the original Sq, changing from `FONT_SMALL` to `FONT_XTINY` saves no space.
The Sq 2 has five distinct text sizes. When testing native fonts for dates
or data fields, check text width and height on both generations. Use text
fonts for the time in words and for values with units such as `72bpm`.

## Project layout

- `source/app` starts the watch face and reloads settings.
- `source/watchface` coordinates layout, display updates and sleep transitions.
- `source/data` reads activity totals and falls back to heart rate history when needed.
- `source/rendering` formats text and draws the clock, date, activity and status fields.
- `source/settings` maps stored color indices to the Garmin palette.
- `resources` contains shared settings, strings and the launcher icon.
- `overrides/fonts` contains the bitmap fonts selected by `monkey.jungle`.
  Venu Sq and Sq Music use separate 240 × 240 sets. Venu Sq 2 and Sq 2 Music
  share the 320 × 360 set.
- `assets` holds editable artwork, font projects and the original store history.

## Development

Use the Connect IQ SDK and the Monkey C extension.
The minimum supported API level is 2.4.0 for `Application.Properties.getValue()`.
The watch face checks for `requiresBurnInProtection` before using it.
Select **Run Tests** in VS Code for `venusq`, `venusqm`, `venusq2` and `venusq2m`.
The tests in `source/tests` cover clock wording, distance units and layout.
Use **Run App** to check colors, glyphs, sleep and wake on each model.

Read the development version with `python3 tools/version.py`. After verifying a
completed change, run `python3 tools/version.py --change refactor` once,
substituting `fix`, `feature` or `optimization` as appropriate. The script uses
Python 3.9+ on macOS or Linux and records the Luxembourg date and continuous
counter in `source/Version.mc`. Builds and test runs leave the version alone.
Run `python3 -B -m unittest discover -s tools` to check version handling.

See the [changelog](CHANGELOG.md) for the migration from legacy release numbers.

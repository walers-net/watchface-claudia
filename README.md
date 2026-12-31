# Cláudia

![Cláudia on a Garmin Venu Sq 2 showing eight fifteen, the date and six activity fields](assets/garmin-connect-iq/hero-venu-sq-2.png)

Cláudia is a Garmin watch face that spells out the time in English. It follows your
watch’s 12- or 24-hour clock and distance units. **Cláudia is free and always will be.**

Development resumed after nearly four years. The [unreleased checkpoint v26.1231 (6538)](CHANGELOG.md)
adds stress and Body Battery, enlarges activity fields on both Sq 2 models and removes
the notification count.

## Supported watches

The **minimum supported API level** is Connect IQ 2.4.0. Stress and Body Battery require
the corresponding SensorHistory methods introduced in 3.3.0 and recent sensor data.

| Model | SDK target | Display | Resolution |
| --- | --- | --- | --- |
| Venu Sq | `venusq` | LCD | 240 × 240 |
| Venu Sq Music | `venusqm` | LCD | 240 × 240 |
| Venu Sq 2 | `venusq2` | AMOLED | 320 × 360 |
| Venu Sq 2 Music | `venusq2m` | AMOLED | 320 × 360 |

All four models support 16-bit color (65,536 possible colors). The layout reserves
a 2 px margin along all four edges.

## Reading the watch face

The watch battery appears at the top right. Below the time and date, the six fields
stay in place even when a reading is unavailable.

| Row | Left | Right |
| --- | --- | --- |
| Top | Steps and goal check mark | Distance |
| Middle | Heart rate and raised `bpm` label | Calories |
| Bottom | Stress | Body Battery |

### Time and date

Cláudia uses English regardless of the watch language. The date shows the weekday
above the day and month, for example `thursday` above `31 december`.

| Watch time | 12-hour setting | 24-hour setting |
| --- | --- | --- |
| 00:00 | midnight | midnight |
| 00:05 | twelve oh five | midnight oh five |
| 08:00 | eight o’clock | eight o’clock |
| 12:00 | noon | noon |
| 13:00 | one o’clock | thirteen |
| 23:59 | eleven fifty-nine | twenty-three fifty-nine |

The hour and minute lines stay fixed. Minutes appear in front where the letters
overlap. In 24-hour mode, 17 and 21–23 use compact bold lettering to fit on one line.

The date uses Helvetica Neue with a regular weekday and a bold day and month.
The two lines form a vertically centered block with fixed positions. The weekday
appears in front of the day and month where the letters overlap by up to 5 px.
Both lines leave at least 48 px clear on the left and align 2 px from the right edge.

| Models | Weekday | Day and month |
| --- | ---: | ---: |
| Venu Sq and Sq Music | 24 px | 28 px |
| Venu Sq 2 and Sq 2 Music | 32 px | 40 px |

### Activity and wellness

Blue footprints mark steps, a cyan route marks distance and an orange flame marks calories.
A green check mark appears over the footprints when you reach your daily goal.

Cláudia reads Garmin’s distance units on every refresh. Metric mode shows whole meters
below 1 km, then kilometers to one decimal place. Statute mode shows whole feet below
1 mile, then miles to one decimal place. An unknown unit setting defaults to metric.
Missing or negative distances hide the field. A measured zero displays as `0m` or `0ft`.

While the watch is awake, the red heart pulses for a live reading. The animation indicates
the source of the reading and does not follow the measured BPM. A historical reading
uses a static heart. In low-power mode the heart stays still. If neither source has a
valid reading, Cláudia hides both the heart and the BPM value.

The purple gauge on the left shows stress. The green person and lightning bolt on the
right show Body Battery. Both are scores from 0 to 100. The top-right percentage
indicates the watch’s own charge.

Cláudia checks each score independently using SensorHistory on Connect IQ 3.3.0 or later.
It uses the newest valid sample from the past 15 minutes, checks again every minute
and refreshes on wake. A dash means the API or a recent reading is unavailable.
A measured zero appears as `0`.

### Settings and watch battery

In Garmin Connect, open Cláudia’s settings to view **About**, which lists the version,
build number and developer. This section is read-only. Saved color preferences from
earlier versions are ignored and require no reset.

The background is black. Hours and field values are white, minutes are light gray,
the weekday is sky blue (`#80CCFF`) and the day and month are electric blue (`#33AAFF`).

The white battery icon fills according to the percentage shown 4 px to its left.
Both share a vertical center and the same visible height. The icon measures 16 × 10 px
on Sq and Sq Music, and 21 × 13 px on Sq 2 and Sq 2 Music.

On watches that report burn-in protection, Cláudia clears the screen when entering
low-power mode. It refreshes wellness readings on wake.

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
| Watch battery percentage | Shown | Shown | Shown | Shown |
| Intensity minutes and inactivity alerts | Watch | Watch | Watch | Watch |
| Resting heart rate | Watch | Watch | Watch | Watch |
| Body Battery and stress | Shown | Shown | Shown | Shown |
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

All four models count steps on stairs. None has a barometric altimeter to
measure how many floors you climb or descend.

## Field sizes

The six lower fields use these sizes. The raised `bpm` label starts 2 px after the digits.

| Models | Values | Icons | bpm |
| --- | ---: | ---: | ---: |
| Venu Sq and Sq Music | 20 px | 18 px | 16 px |
| Venu Sq 2 and Sq 2 Music | 32 px | 36 px | 24 px |

The larger models use DIN Condensed Bold to fit long values in two columns.

Row centers are 23 px apart on Venu Sq models and 42 px apart on Venu Sq 2 models.

## Native fonts

Cláudia uses nine custom bitmap fonts for standard and compact hours, minutes, regular and bold
date text, battery percentage, data fields, the bpm label and icons. These native alternatives come from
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

- `source/app` starts the watch face.
- `source/watchface` coordinates layout, display updates and sleep transitions.
- `source/data` reads activity totals, heart rate and recent stress and Body Battery samples.
- `source/rendering` formats text and draws the clock, date, activity and status fields.
- `source/settings` defines the fixed display colors.
- `resources` contains read-only About metadata, strings and icons.
  Venu Sq and Sq Music use 36 × 36 launcher icons. Both Sq 2 models use the
  40 × 40 definition in `overrides/launcher-icons`.
- `overrides/fonts` contains the bitmap fonts selected by `monkey.jungle`.
  Venu Sq and Sq Music use separate 240 × 240 sets. Venu Sq 2 and Sq 2 Music
  share the 320 × 360 set.
- `assets` holds editable artwork, font projects and the original store history.

## Development

Use the Connect IQ SDK and the Monkey C extension for VS Code. Configure your
developer key locally and install the four device profiles listed above.

### Checks

Select **Run Tests** in VS Code for `venusq`, `venusqm`, `venusq2` and `venusq2m`.
The tests in `source/tests` cover clock wording, distance units, score validity, refresh timing and layout.
Use **Run App** to check colors, glyphs, sleep and wake on each model.

Run `python3 -B -m unittest discover -s tools` from the project root to check version handling, read-only settings, bitmap bounds and icon resources.

### Rendering

The watch face loads each hour font on first use. Each refresh uses one timestamp for
the clock, date and sensor ages. It reuses formatted labels and heart-rate digit widths
while their inputs stay unchanged. Time format and distance units are checked on every refresh.

To regenerate only the date bitmaps, run `swift tools/minutes.swift --dates-only`.
Run `swift tools/minutes.swift` on macOS from the project root to regenerate the bpm, battery,
date, minute, compact hour and Sq 2 field fonts using Helvetica Neue and DIN Condensed.
Run `swift tools/field_icons.swift` to regenerate the activity icons from `assets/icons/proposal/` and the Sq 2 heart frames and goal check mark from the Venu Sq icon font.

### Versions and checkpoints

Read the development version with `python3 tools/version.py`. After verifying a
completed change, run `python3 tools/version.py --change refactor` once,
substituting `fix`, `feature` or `optimization` as appropriate. The script uses
Python 3.9+ on macOS or Linux and records the Luxembourg date and continuous
counter in `source/Version.mc`. Builds and test runs leave the version alone.

Group changes in the [changelog](CHANGELOG.md) until the maintainer declares a checkpoint.
Update the [Connect IQ release notes](assets/garmin-connect-iq/whats-new.txt) to match.
The [original release history](assets/garmin-connect-iq/history.txt) preserves the legacy numbering.

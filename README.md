# Cláudia

Cláudia is a free Garmin Connect IQ watch face that spells out the time and date
in English. It follows your watch’s 12- or 24-hour format and distance units.

![Cláudia on a Venu Sq 2 showing eight fifteen, the date and six activity fields](assets/garmin-connect-iq/hero-venu-sq-2.png)

## Supported watches

| Model | SDK target | Display | Resolution |
| --- | --- | --- | --- |
| Venu Sq | `venusq` | LCD | 240 × 240 |
| Venu Sq Music | `venusqm` | LCD | 240 × 240 |
| Venu Sq 2 | `venusq2` | AMOLED | 320 × 360 |
| Venu Sq 2 Music | `venusq2m` | AMOLED | 320 × 360 |
| Venu X1 | `venux1` | AMOLED | 448 × 486 |

## Reading the watch face

The top-right percentage shows the watch’s charge. The green check mark appears
when you reach your daily step goal. **Floors and altitude appear only on Venu X1.**

| Active refresh | All models | Venu X1 extras |
| --- | --- | --- |
| Every second | Heart rate and steps | Floors climbed today |
| Every 2 seconds | Calories and distance | Altitude in whole meters |
| Every minute | Time, date, watch charge, stress and Body Battery | — |

These intervals describe how often Cláudia checks for changes. Garmin may supply
new readings less often.

- The **heart icon** pulses for a live reading. A steady heart indicates a historical
  reading. The field disappears when neither source has a valid value.
- **Distance** switches from meters to kilometers at 1 km or from feet to miles
  at 1 mile. Altitude stays in meters with either setting.
- **Stress and Body Battery** range from 0 to 100. These scores and altitude use
  the latest valid sample from the past 15 minutes. A dash means the reading
  is unavailable. Zero is a valid reading.

With **Always On** enabled, only the time remains visible. The hours and minutes
stay left-aligned and vertically centered in two shades of gray. Cláudia updates
once per minute, alternates lit pixel rows and pauses sensor reads. Waking the
watch refreshes all fields immediately.

Cláudia requests only the `SensorHistory` permission for stress, Body Battery
and Venu X1 altitude.

To check the installed version and developer, open **About** in Cláudia’s
Garmin Connect settings. The settings are read-only.

## Development

Use the Connect IQ SDK and the Monkey C extension for VS Code. Configure your
developer key locally and install the device profiles listed above.
The [manifest](manifest.xml) sets the minimum API level to 2.4.0. Stress and
Body Battery require the corresponding SensorHistory methods from API 3.3.0.

### Checks

Run the offline checks from the project root with Python 3.9 or later.

```sh
python3 -B -m unittest discover -s tools
```

For each supported target, select **Run Tests** in VS Code to run the
Monkey C tests. Use **Run App** to check
both time formats, text fit, Always On and the transition back to active mode.

### Display resources

[ClaudiaSettings.mc](source/settings/ClaudiaSettings.mc) defines colors, X1
typography and refresh intervals. [ClaudiaLayout.mc](source/watchface/ClaudiaLayout.mc)
positions the elements. The X1 uses native vector fonts in active mode.
Always On uses bitmap fonts on all models.

[monkey.jungle](monkey.jungle) selects resources for each target. Sq Music shares
the Sq fonts except for standard hours and data fields. Both Sq 2 models share
one set of resources.

Run these commands from the project root on macOS only when regenerating assets.

| Command | Output |
| --- | --- |
| `swift tools/minutes.swift` | Minute, compact hour, date, battery, bpm and shared field fonts |
| `swift tools/minutes.swift --dates-only` | Weekday and date bitmaps |
| `swift tools/minutes.swift --fields-only` | Shared Sq 2 and X1 field bitmap |
| `swift tools/minutes.swift --x1-clock-only` | X1 compact hours and minutes |
| `swift tools/x1_hours.swift` | X1 standard hour bitmaps |
| `swift tools/field_icons.swift` | Activity icons, heart frames and goal check mark |

### Versions

Read the current version with `python3 tools/version.py`. After verifying a code
change, run `python3 tools/version.py --change refactor` once, replacing
`refactor` with `fix`, `feature` or `optimization` as appropriate. Builds, tests
and documentation-only edits leave the counter unchanged.

Record changes in the [changelog](CHANGELOG.md). At release checkpoints, update
the [Connect IQ release notes](assets/garmin-connect-iq/whats-new.txt).

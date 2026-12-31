# Cláudia changelog

## v26.1231 (6538) — Development resumed

**Checkpoint** · Builds 3998–4000 and 6489–6538 · Unreleased

Development resumed after nearly four years. Cláudia remains free on all four Venu Sq models.

### Time and date

- Follow the watch’s 12- or 24-hour setting. Both formats show “midnight” and “noon” at 00:00 and 12:00. Other examples include “eight oh five” and “twenty-three fifty-nine”.
- Keep bold white hours and light gray minutes in fixed positions. Use compact lettering for long hour names.
- Center the English date vertically, with the sky-blue weekday above the electric-blue day and month. Leave at least 48 px clear on the left.

### Activity and battery

- Show stress and Body Battery on the bottom row. A dash means no valid reading was available in the last 15 minutes. A measured zero stays visible.
- Follow Garmin’s distance units on each refresh. Hide unavailable distances and invalid heart rates. Animate the heart only for live readings while awake.
- Use filled activity icons and a green check mark when the step goal is reached. Remove the notification count.
- Enlarge Venu Sq 2 and Sq 2 Music activity fields with a 32 px value font, 36 px icons and a raised 24 px bpm label. Row centers are 42 px apart on Sq 2 and 23 px apart on the original Sq models.
- Move the watch battery to the top right. Center the percentage and fill indicator vertically with a 4 px gap. Keep a 2 px screen margin.

### Settings and compatibility

- Use fixed colors for now. Saved color preferences are ignored. Garmin Connect shows the version and developer in a read-only About section.
- Correct the name to Cláudia, retain the app ID and lower the minimum Connect IQ API level from 3.3.0 to 2.4.0. Use 36 × 36 launcher icons on Sq and 40 × 40 on Sq 2.

### Implementation

- Load hour fonts on demand, use one timestamp for the clock and date, and reuse unchanged labels and heart-rate digit widths.
- Separate sensor readings, rendering and sleep handling. Fix a step count compilation error and expand the formatting and layout tests.
- Moved version tracking to `source/Version.mc`. Builds initially followed counter 3997 in the [original history](assets/garmin-connect-iq/history.txt). After build 4000, numbering resumed at 6489 to match the former manifest version 0.4.6489.

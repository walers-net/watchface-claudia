# Cláudia changelog

## v26.1231 (6496) — Development resumed

Builds 3998–4000 and 6489–6496

- Corrected the name to Cláudia and lowered the minimum Connect IQ API level from 3.3.0 to 2.4.0. All four Venu Sq models retain the same app ID and saved color keys.
- Set a 2 px margin on every screen. Minutes now use regular weight and read “oh five” or “twenty-seven”. The date shows the day first, as in “31 december”.
- Added a read-only About section in Garmin Connect with the version and developer. Missing or invalid colors revert individually to their defaults.
- Reorganized source, tests and assets. Separated activity readings, rendering and watch lifecycle handling, and fixed a step count compilation error.
- Moved version tracking to `source/Version.mc`. Builds initially followed counter 3997 in the [original history](assets/garmin-connect-iq/history.txt). After build 4000, numbering resumed at 6489 to match the former manifest version 0.4.6489.

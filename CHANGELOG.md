## 1.1.0

- Added `activeDotColor` and `inActiveDotColor` to `AnotherStepper`. The defaults keep the previous colors.
- **Visual change:** default title and subtitle colors now come from the theme (`onSurface` and `onSurfaceVariant`), so they are readable in dark mode. Steps with their own `textStyle` are unchanged.
- **Visual change:** a horizontal stepper with `inverted: true` now shows the title above the subtitle. They were in reverse order.
- Added parcel tracking and checkout screens to the example app.
- Added screenshots to the pub.dev page.

## 1.0.1

- Added an example app and README screenshots covering every option.
- Formatted the source with `dart format`.

## 1.0.0

- Initial release as a maintained fork of `another_stepper` 1.2.2.
- Removed the unused `scrollPhysics` parameter from `AnotherStepper`.

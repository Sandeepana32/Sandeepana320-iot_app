# iot_app

A new Flutter project.

## Firebase Realtime Database

The control page reads the IR sensor values from these top-level nodes:

```json
{
	"movement": "STOP",
	"left_ir": false,
	"right_ir": false,
	"bin_status": "empty"
}
```

Set `left_ir` or `right_ir` to `true` when that sensor detects an obstacle and
set it back to `false` when the path is clear. The control page displays
`DETECT` in red for `true` and `NO DETECT` in green for `false`.

The app also accepts `0`/`1` and the text values `detect`, `detected`, `true`,
or `high` as sensor values.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Euphoric

A minimal macOS menu bar utility that keeps your Mac awake. Uses the same IOKit power management API as the built-in `caffeinate` command.

## Features

- Menu bar icon (bolt) with active/inactive state
- Timed sessions: 30 minutes, 1 hour, 2 hours, 4 hours, or indefinite
- Prevent display sleep or just system idle sleep
- Countdown timer for timed sessions
- No dock icon — lives entirely in the menu bar

## Requirements

- macOS 13 (Ventura) or later
- Swift 5.9+

## Install

```
make install
```

Builds a release binary and installs `Euphoric.app` to `/Applications`.

Launch from Spotlight or `open /Applications/Euphoric.app`.

To start at login: System Settings > General > Login Items > add Euphoric.

## Uninstall

```
make uninstall
```

## Development

```
swift build        # debug build
swift run Euphoric # run from source
```

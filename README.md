<p align="center">
  <img src="logo/logo.svg" alt="Frosted Color Plasma logo" width="128">
</p>

# Frosted Color Plasma

A Plasma style for KDE Plasma 6 that looks like Valve's Vapor theme but follows your own colors. Change your wallpaper, accent color or color scheme, and the panel, launcher and widgets change with it.

![Application launcher with the power menu open, next to the calendar](screenshots/1-desktop.png)

## Features

- **Follows your colors.** Vapor's Plasma style is fixed to blue. This one uses your color scheme and accent color, including an accent taken from your wallpaper.
- **Floating tooltips.** Panel tooltips and window previews keep the same small gap from the panel as the launcher and other popups.
- **Inset buttons.** Flat buttons are drawn slightly smaller, which leaves a gap between the power menu and its button.
- **Breeze underneath.** Everything else is the stock Breeze style that Vapor is built on, so widgets look the way Plasma intends.

## Screenshots

The same desktop with two other wallpapers, with the accent color set to come from the wallpaper:

| Orange | Purple |
|---|---|
| ![Orange accent](screenshots/4-accent-orange.png) | ![Purple accent](screenshots/5-accent-purple.png) |

| Widgets and notifications | Power menu |
|---|---|
| ![Calendar, calculator, clock and a notification](screenshots/2-widgets.png) | ![Close-up of the power menu](screenshots/3-power-menu.png) |

The screenshots use the Vapor color scheme.

## Install

### From a release

Download the zip from the [latest release](https://github.com/IamAndelib/Frosted-Color-Plasma-Style/releases/latest). In the folder you saved it to, run:

```sh
kpackagetool6 -t Plasma/Theme -i Frosted-Color-Plasma.*.zip
```

If you have an older version, delete it first:

```sh
rm -r ~/.local/share/plasma/desktoptheme/Frosted-Breeze
```

### From source

This replaces any older version for you:

```sh
git clone https://github.com/IamAndelib/Frosted-Color-Plasma-Style.git
cd Frosted-Color-Plasma-Style
./scripts/install.sh
```

### Turn it on

Open System Settings, go to Plasma Style and pick **Frosted Color Plasma**. To match the accent to your wallpaper, go to Colors and choose the accent color from the wallpaper.

Tested on Plasma 6.8.

## What's in this repo

```
Frosted-Breeze/   the style itself
logo/             the logo as SVG and PNG, with its design brief
screenshots/      images used here and on the KDE Store
scripts/
  install.sh      install the style for your user
  package.sh      build the release zip
```

The style was called Frosted Breeze before 2.4.1. The folder keeps that name because Plasma uses it as the style's ID, so renaming it would reset the style for people who already use it.

## Credits

- Based on [Breeze](https://invent.kde.org/plasma/libplasma) by the KDE Visual Design Group. [NOTICE](NOTICE) lists the files that differ.
- The look follows Vapor, the SteamOS desktop theme by Valve. This project isn't affiliated with Valve or KDE.
- Wallpapers in the screenshots: Nexus and Orionids by Krystian Zajdel, and Honeywave by Ken Vermette, from KDE. They are licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), and so are the screenshots.

## License

[GPL-3.0-or-later](LICENSE)

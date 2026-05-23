# MOY SDDM

Repository: https://github.com/iMoloy/moy-sddm

A cleaned local SDDM theme setup for Arch Linux, customized as MOY SDDM. This copy keeps only the files needed to run, test, customize, and install the theme locally.

## What Is Included

- QML theme files in `Main.qml` and `components/`
- Theme presets in `configs/`
- Background images and videos in `backgrounds/`
- Icons in `icons/`
- Red Hat fonts in `fonts/`
- Arch installer script: `install.sh`
- Local test script: `test.sh`

## Active Config

The active preset is selected in `metadata.desktop`:

```ini
ConfigFile=configs/default.conf
```

To use another preset, edit that line. For example:

```ini
ConfigFile=configs/solo-leveling.conf
```

## Available Presets

- `default.conf` - original Samurai/red preset
- `cowboy.conf` - preset using `cowboy.jpg`
- `zenitsu.conf` - preset using `zenitsu.mp4`
- `solo-leveling.conf` - preset using `SoloLeveling.mp4`
- `samurai.conf` - preset using `Samurai.mp4`
- `hitmonky.conf` - image preset using `monkey.jpg`

## Dependencies On Arch

Install the needed packages with:

```bash
sudo pacman -S --needed sddm qt6-svg qt6-virtualkeyboard qt6-multimedia-ffmpeg
```

## Test The Theme

From this directory:

```bash
./test.sh
```

For debug output:

```bash
./test.sh debug
```

Test before rebooting after any theme change.

## Install The Theme

From this directory:

```bash
./install.sh
```

The installer copies the theme to:

```text
/usr/share/sddm/themes/moy-sddm
```

It also updates `/etc/sddm.conf` to use the theme and enables the virtual keyboard environment settings.

## Manual Install

```bash
sudo mkdir -p /usr/share/sddm/themes/moy-sddm
sudo cp -rf . /usr/share/sddm/themes/moy-sddm/
sudo cp -r /usr/share/sddm/themes/moy-sddm/fonts/* /usr/share/fonts/
```

Then make sure `/etc/sddm.conf` contains:

```ini
[General]
InputMethod=qtvirtualkeyboard
GreeterEnvironment=QML2_IMPORT_PATH=/usr/share/sddm/themes/moy-sddm/components/,QT_IM_MODULE=qtvirtualkeyboard

[Theme]
Current=moy-sddm
```

## 👀 Preview

| Lock Screen                                  | Login Screen                               |
| -------------------------------------------- | ------------------------------------------ |
| ![SAMURAI Preview](./previews/preview-1.png) | ![SAMURAI Login](./previews/preview-2.png) |

## Customization Notes

- Put new images or videos in `backgrounds/`
- Use `background-fill-mode = "fill"` for full-screen 16:9 media
- Edit preset files in `configs/`
- Do not edit `default.conf` if you want to keep the original preset unchanged
- After changing configs in this source folder, reinstall or copy the changed files into `/usr/share/sddm/themes/moy-sddm/`

## Project Layout

```text
SDDMtheme/
├── Main.qml
├── metadata.desktop
├── install.sh
├── test.sh
├── backgrounds/
├── components/
├── configs/
├── fonts/
└── icons/
```

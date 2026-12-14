# Boox Settings

A very small app that opens the standard Android Settings screen on Boox e-readers, where the Boox menus do not offer a way to reach it.

Tap the icon, Android Settings opens and the app closes itself.

![Tap the Boox Settings icon and Android Settings opens](images/how-it-works.png)

## Features

- No permissions and no internet access
- No ads, tracking or background services
- A few lines of code that anyone can read
- Black and white icon that stays clear on e-ink screens

## Install

Download `BooxSettings.apk` from the Releases page, or build it yourself. Then run:

```bash
adb install BooxSettings.apk
```

You can also copy the APK to the device and open it there.

## Build

On Ubuntu:

```bash
sudo apt install default-jdk aapt apksigner zipalign dalvik-exchange android-sdk-platform-23
./build.sh
```

The first build asks you to set a password for your signing key (`release.jks`). Keep the key and password safe, as you need the same key to publish updates. Never upload the key.

## How it works

The app opens `com.android.settings`. If that screen is missing, it asks Android for any available Settings screen.

## Compatibility

Works on a Boox C69 with Android 11. It should work on other Android devices from version 5.0, but those have not been tested.

## Caution

Changing options in Android Settings can affect how your device works. Take care with reset and developer options.

This is an unofficial project and is not linked to or endorsed by Onyx or Boox.

## License

MIT

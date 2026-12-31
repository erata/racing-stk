# TV Racing

[Türkçe](README.md) | **English** | [Deutsch](README.de.md)

A 3D kart racing game for Android TV and Google TV, played with game controllers. One person races against computer opponents, or two people play on the same TV in split screen. It needs no internet and has no ads or purchases.

This is an **unofficial** Android TV build based on SuperTuxKart. The game itself is [SuperTuxKart](https://github.com/supertuxkart/stk-code/tree/1.5) (based on SuperTuxKart version 1.5; TV Racing has its own version numbers). This repository contains the changes for TVs and the build script.

| Main menu | Single player | Two players |
| --- | --- | --- |
| ![Main menu](docs/menu.jpg) | ![Single player race](docs/tek-oyuncu.jpg) | ![Two players in split screen](docs/iki-oyuncu.jpg) |

**Contents:** [Requirements](#requirements) · [Installation](#installation) · [Connecting controllers](#connecting-controllers) · [Single player](#single-player) · [Two players](#two-players) · [Controls](#controls) · [Racing tips](#racing-tips) · [Settings](#settings) · [Troubleshooting](#troubleshooting) · [Compatibility](#compatibility) · [Building from source](#building-from-source) · [License](#license)

## Requirements

- An Android TV, Google TV or Android TV box with Android 5.0 or later
- One game controller per player (Bluetooth, USB, or 2.4G with a USB receiver). The TV's own remote is not suitable for racing.
- The APK is about 180 MB. The game data is also unpacked on first start, so leave more free space than that.

## Installation

1. Download the latest `TV-Racing-*.apk` from [Releases](../../releases/latest).
2. Install it on the TV:
   - **With a USB stick:** copy the file to the stick, plug it into the TV and open the APK with a file manager. If the TV asks, allow that file manager to install unknown apps.
   - **From a computer:** turn on network debugging in the TV's developer options, then run:
     ```bash
     adb connect TV_IP_ADDRESS
     adb install -r TV-Racing-1.4.1.apk
     ```
3. Open **TV Racing** from the TV home screen. The game data is prepared once on first start, which can take a while.

**Updating:** install the new APK over the old one. Do not uninstall first, or your settings and scores will be deleted.

## Connecting controllers

- **Bluetooth:** put the controller in pairing mode and add it in the TV's Bluetooth settings.
- **USB cable:** plug it into a USB port on the TV.
- **2.4G with receiver:** plug the USB receiver into the TV, then turn on the controllers.

### Two controllers sharing one USB receiver

Android often sees such a receiver as a single controller. The game therefore reads the receiver itself and asks for permission:

1. Select **Splitscreen Multiplayer** in the main menu.
2. The TV asks whether the app may access the USB device. **Cancel** is selected at first; press right and select **OK**.
3. "2 gamepads ready" appears at the bottom of the screen. If not, the message says why the second controller was not found.

If you refuse by mistake, you are asked once more. After that, go back to the menu and enter again. Permission is requested again after the receiver has been unplugged.

## Single player

1. Select **Singleplayer** in the main menu.
2. Choose your kart.
3. Choose the difficulty and race type. **Normal Race** is preselected.
4. Choose a track, or a **Grand Prix** made up of several tracks.
5. If you like, change **Number of laps** and **Number of AI karts** by pressing left/right.
6. Move down and select **Start Race**.

A new installation starts with 5 randomly chosen opponents. Your choice is remembered for later races.

## Two players

1. Select **Splitscreen Multiplayer** in the main menu.
2. Each player joins by pressing **A on their own controller**. On unbranded controllers, any of the four main buttons works.
3. Both players choose and confirm a kart.
4. The **player who joined first** controls the remaining menus: race type, track and **Start Race**.

Only the two players race by default. You can add computer opponents on the track screen. The screen is split into top and bottom halves.

## Controls

### Xbox, PlayStation and similar controllers

| Button (Xbox / PlayStation) | In a race | In menus |
| --- | --- | --- |
| Left stick or D-pad | Steer | Navigate |
| A / ✕ | Accelerate | Select, join the game |
| B / ○ | Brake, reverse | Back |
| X / □ | Use item | |
| Y / △ | Look back | |
| LB / L1 | Nitro | |
| RB / R1 | Drift | |
| Back / Share | Rescue the kart | |
| Start / Options | Pause | |

### Unbranded 2.4G / USB controllers

Controllers bundled with game sticks report button numbers instead of names, and the order of the four main buttons differs between models. The layout is designed to work whatever the order:

| Button | In a race | In menus |
| --- | --- | --- |
| Left stick or D-pad | Steer | Navigate |
| Four main buttons | Two accelerate, two use the item | All select |
| R2 | Accelerate | |
| L2 | Brake, reverse | |
| L1 | Nitro | Back |
| R1 | Drift | |
| Select | Rescue the kart | Back |
| Start | Pause | Select |
| R3 (press the right stick) | Look back | |

Buttons can be changed in **Options > Controls**.

## Racing tips

- **Gift boxes** give you an item to use. Avoid the **bananas**.
- Collect **nitro** bottles and use them on straights to go faster.
- Hold **drift** in sharp bends. If you drift long enough, you get a short boost on the way out.
- If a kart gets stuck, the bird puts it back on the track by itself. If you don't want to wait, press **Select / Back / Share**.
- **Start** pauses the race. From there you can resume, restart or leave it.

## Settings

The wrench icon at the bottom of the main menu opens **Options**:

| Section | Purpose |
| --- | --- |
| Display | Camera, and horizontal or vertical split for two players |
| Graphics | Image quality. Lower it if the game is slow. |
| Audio | Volume |
| Controls | Controller buttons |
| Language | Language of the game |

## Troubleshooting

| Problem | Solution |
| --- | --- |
| The controller does not respond | Check its battery and that it is on, replug the receiver, then restart the game. |
| Two controllers drive the same kart, or the second does not work | Enter **Splitscreen Multiplayer** again and select **OK** when asked for USB access. |
| "Gamepad connection renewed" appears | The connection to the receiver failed and was repaired automatically. If it happens often, change the battery, move closer to the receiver or try another USB port. |
| Buttons do the wrong thing | Change them in **Options > Controls**. |
| The game is slow | Reduce the number of opponents first, then lower the quality in **Options > Graphics**. |
| There are no opponents | Increase **Number of AI karts** on the track screen. Two-player races start without opponents on purpose. |
| The APK does not install | Check the permission for unknown apps and the free space. |

If the problem remains, describe it in [Issues](../../issues) with your TV and controller models.

## Compatibility

| Controller | Status |
| --- | --- |
| Unbranded pair of 2.4G controllers, one USB receiver | In use on a real TV |
| Xbox, PlayStation, 8BitDo and others recognized by Android | Expected to work, not tested with real devices |
| Other standard USB (HID) controllers | Expected to work, some models may need button setup |

| Device | Status |
| --- | --- |
| Android TV, Google TV, Android TV boxes | Supported (ARM and x86, 32 and 64 bit) |
| Amazon Fire TV (Android-based models) | May work, not tested |
| Samsung (Tizen), LG (webOS), Apple TV, Roku | Not possible, they cannot install Android apps |

## Differences from SuperTuxKart

- Child-friendly default button layout for controllers; the D-pad works too.
- Controllers get default buttons even if Android does not report some of them.
- Unbranded controllers that do not report button names are recognized.
- Two controllers sharing one USB receiver work as two players.
- If reading a shared USB receiver fails, held buttons are released and the connection is renewed automatically (the screen shows "Gamepad connection renewed").
- Single player races start with 5 random opponents and the chosen number is remembered. Two-player races start without opponents. The normal race is always preselected.
- The number of laps and opponents changes directly when pressing left/right.
- Stuck karts are rescued automatically: if a player tries to drive but the kart does not move for about 2.5 seconds, or cannot return to the road for 12 seconds, the bird puts it back on the track. **Select** does this at once.
- An accelerate button held before the start takes effect when the race starts; there is no need to release and press it again.
- The search box and favorites editing, where a controller could get stuck, are hidden.
- The main menu only shows the options needed on a TV.
- No questions about internet access, tutorial or touch controls on first start; internet access is off by default.
- Fixed: the first press of accelerate after the start was not recognized.
- Advanced lighting is off by default on TVs with less than 4 GB of memory.
- Controller messages use the language of the game (English, Turkish, German; English for all others).
- Separate application ID (`org.tvracing.stk`), name and TV banner.

## Building from source

You need Linux or WSL2 (Ubuntu 22.04). Keep the source on a Linux file system.

```bash
sudo apt install git python3 openjdk-17-jdk-headless make cmake gettext imagemagick \
    unzip nasm pkg-config build-essential autoconf automake libtool curl vorbis-tools
# Android SDK: platforms;android-35  build-tools;35.0.0  ndk;28.1.13356709
keytool -genkeypair -keystore release.jks -alias tvracing -keyalg RSA -keysize 3072 -validity 10950

export ANDROID_SDK=$HOME/Android/Sdk
export STK_KEYSTORE=$PWD/release.jks STK_STOREPASS=YOUR_PASSWORD
bash build.sh        # result: dist/TV-Racing-1.4.1.apk
```

Windows folders in the WSL `PATH` make CMake very slow, so the script sets its own `PATH`.

An update can only be installed over an older version if both APKs are signed with the same key. Back up the key and its password, and do not add them to the repository.

## License

- **Code:** SuperTuxKart is licensed under the [GPLv3](LICENSE) (some parts carry other GPLv3-compatible licenses). The patch and scripts in this repository are also under the GPLv3. You may use, change and share them; if you distribute a modified APK, you must offer its source under the same license.
- **Game assets:** tracks, karts, music and images are works of the SuperTuxKart community and keep their own free licenses (CC BY-SA, CC BY, CC0, public domain, GPL). Authors and licenses are listed in the asset folders and the `CREDITS` file inside the APK. The screenshots and TV banner here also contain these assets.
- **Source of the APK:** the SuperTuxKart commit and the dependency and asset archives pinned in `build.sh`, plus the `patches/` folder. The source of each version is at its own tag.

TV Racing is not an official SuperTuxKart release and is not supported by the SuperTuxKart team. Please report problems with this build here, not to SuperTuxKart. The software comes without any warranty.

<p align="center"><img src="Resources/AppIcon.png" width="128" alt="GlobeSwitch icon"></p>

<h1 align="center">GlobeSwitch</h1>

<p align="center">Instant keyboard language switching with the 🌐 key on macOS.</p>

The built-in 🌐 key often switches the input language late — or not at all. GlobeSwitch switches it the moment you release the key.

- **Instant.** No lag, no missed presses.
- **Tap and double-tap.** A tap toggles your two main languages, a quick double-tap selects a third one. The first tap never waits, so normal switching stays instant.
- **Native switcher.** A small panel in the center of the screen shows the selected language, styled like the macOS one. Can be turned off.
- **Private.** Works offline, no analytics. It only checks whether 🌐 was pressed on its own; other keys are never read, saved or sent.
- **Tiny.** A menu bar app written in Swift, a few hundred lines of code.

Requires macOS 14 Sonoma or later.

## Install

1. Download `GlobeSwitch.zip` from [Releases](../../releases/latest), unzip it and move `GlobeSwitch.app` to **Applications**.
2. Open it. The app is not notarized by Apple, so the first time macOS will block it: go to **System Settings → Privacy & Security** and click **Open Anyway**.
   (Or run `xattr -dr com.apple.quarantine /Applications/GlobeSwitch.app` in Terminal.)
3. Follow the welcome guide:
   - allow **Input Monitoring** — GlobeSwitch adds itself to the list, you only switch it on;
   - set **System Settings → Keyboard → “Press 🌐 key to” → “Do Nothing”**, so macOS doesn't switch a second time;
   - choose your languages.

Settings are in the 🌐 menu bar icon.

## Build from source

```sh
./scripts/build.sh            # build/GlobeSwitch.app and build/GlobeSwitch.zip
swift scripts/make-icon.swift # regenerate the icon
```

`SIGN_ID="Developer ID Application: …" ./scripts/build.sh` signs with your certificate (default is ad-hoc).
Note: macOS ties the Input Monitoring permission to the signature, so after installing an ad-hoc build you may need to switch the permission off and on again.

## Українською

GlobeSwitch миттєво перемикає мову клавішею 🌐. Тап перемикає дві основні мови, швидкий подвійний тап вмикає третю. По центру екрана з'являється нативна плашка з поточною мовою. Працює без інтернету, нічого не записує й не передає.

Встановлення: завантажте `GlobeSwitch.zip` з [Releases](../../releases/latest), перенесіть додаток у «Програми», відкрийте (за першого запуску: Системні параметри → Конфіденційність і безпека → «Усе одно відкрити») і пройдіть вітальний посібник.

## License

[MIT](LICENSE)

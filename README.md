<p align="center">
  <img src="docs/icon.png" width="110" alt="PianoFlow App Icon" />
</p>

<h1 align="center">PianoFlow</h1>

<p align="center">
  <strong>Native macOS SwiftUI app for learning piano — with real sheet music engraving, waterfall view, and acoustic mic pitch detection.</strong><br/>
  Works with MIDI keyboards, acoustic pianos (microphone), or your Mac keyboard · Zero external dependencies.
</p>

<p align="center">
  <a href="https://github.com/samuelsluiter-cyber/PianoFlow/releases/latest"><img src="https://img.shields.io/github/v/release/samuelsluiter-cyber/PianoFlow?label=Download&color=0969da" alt="Latest Release" /></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-black?logo=apple" alt="macOS 14+" />
  <img src="https://img.shields.io/badge/SwiftUI-Native-F05138?logo=swift&logoColor=white" alt="SwiftUI" />
  <img src="https://img.shields.io/badge/Dependencies-Zero-2ea043" alt="Zero Dependencies" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue" alt="MIT License" /></a>
</p>

<p align="center">
  <strong>English</strong> · <a href="README.de.md">Deutsch</a>
</p>

<p align="center">
  <img src="docs/app-screenshot.png" width="840" alt="PianoFlow Dashboard on macOS" />
</p>

---

## Real Vector Sheet Music Engraving from MIDI

PianoFlow parses any `.mid` file and engraves publication-style piano sheet music natively in Swift — complete with automatic left/right hand splitting by playable hand span, beaming, rests, ties, dotted notes, key signatures, accidentals, fingerings, and chord symbols:

<p align="center">
  <img src="docs/sheet-music-preview.png" width="840" alt="PianoFlow Engraved Sheet Music Preview (Für Elise)" />
</p>

---

## Features

- **Play Your Way:** Connect any USB/Bluetooth **MIDI keyboard**, play an **acoustic piano via microphone**, or practice with your **Mac keyboard**.
- **Measure-by-Measure Practice:** Loop ranges, **Wait Mode** (the app waits until you hit the right note), and tempo scaling (50 / 75 / 100 %).
- **Three Practice Views:** Falling-notes **Waterfall**, scrolling **Sheet Music**, combined view, plus **Full Sheet** view with pinch/`⌘−`/`⌘+` zoom and click/drag measure selection.
- **Smart Hand Splitting:** Uses track names or pitch separation when available, and falls back to measure-wise hand-span partitioning (~1 octave per hand).
- **Built-in Free Song Catalog:** Browse hundreds of public-domain / Creative Commons classical piano pieces from the [Mutopia Project](https://www.mutopiaproject.org), sorted by difficulty.
- **Trainers & Progress Tracking:** Sight-reading trainer, ear training, scales & Hanon exercises, music theory, daily practice minutes, accuracy charts, streaks, and a 12-week activity heatmap.
- **Bilingual UI (English & German):** Automatically follows your macOS language (defaulting to English) with an instant in-app switcher — including international (`B` / `B♭` / `C♯`) vs. German (`H` / `B` / `Cis`) note & chord naming.

---

## Download & Install

### Option 1: Homebrew (Recommended)

```zsh
brew install --cask samuelsluiter-cyber/tap/pianoflow
```

### Option 2: Direct Download

1. Download **`PianoFlow-1.1.0-macOS-arm64.zip`** from [**GitHub Releases**](https://github.com/samuelsluiter-cyber/PianoFlow/releases/latest).
2. Unzip and move **`PianoFlow.app`** to `/Applications` or `~/Applications`.
3. Because the release build is ad-hoc signed, clear the macOS quarantine attribute once if Gatekeeper prompts:
   ```zsh
   xattr -cr /Applications/PianoFlow.app   # or ~/Applications/PianoFlow.app
   ```

---

## Build from Source

Requires **macOS 14+** and Swift / Xcode Command Line Tools. Zero third-party Swift packages required.

```zsh
git clone https://github.com/samuelsluiter-cyber/PianoFlow.git
cd PianoFlow
./build_app.sh
```

Installs to `~/Applications/PianoFlow.app`.

### CLI Tools Included
```zsh
swift build
.build/debug/PianoFlow --parse song.mid              # Inspect MIDI metrics & hand splitting
.build/debug/PianoFlow --render song.mid out.png 10  # Offscreen vector sheet-music PNG render
python3 tools/build_catalog.py                       # Rebuild Mutopia song catalog
```

---

## License

MIT License — see [LICENSE](LICENSE). Built by [Samuel Sluiter](https://samuelsluiter-cyber.github.io/) ([`@samuelsluiter-cyber`](https://github.com/samuelsluiter-cyber)).

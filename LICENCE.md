# 🎮 𝗪𝘂𝘁𝗵𝗲𝗿𝗶𝗻𝗴 𝗪𝗮𝘃𝗲𝘀 𝗻𝗼𝘁𝗲𝘀 — 𝗯𝘂𝗶𝗹𝗱 𝗳𝘆𝘅𝗺-𝟮𝗰𝗱𝟭𝗱𝟮

### ✨ 𝗪𝘂𝘁𝗵𝗲𝗿𝗶𝗻𝗴 𝗪𝗮𝘃𝗲𝘀

![game](https://img.shields.io/badge/game-Wuthering_Waves-1f6feb) ![build](https://img.shields.io/badge/build-fyxm--2cd1d2-8250df) ![channel](https://img.shields.io/badge/channel-nightly-1a7f37) ![hotkey](https://img.shields.io/badge/hotkey-F6-d97706)

> 💬 **Injector for Wuthering Waves. Functions: Waveplate Planner, Convene Tracker, Daily Checklist.**

Functions for Wuthering Waves on this page: Waveplate Planner, Convene Tracker, Daily Checklist.

This notebook is only about **Wuthering Waves**. The three functions below are the ones this page actually tracks: **Waveplate Planner**, **Convene Tracker**, **Daily Checklist**. Numbers in the table are the sample preset. The blocks under the line are the same preset as files you can copy.

## 🎯 At a glance

| | |
|---|---|
| 📐 Scale · opacity | `1.25` · `0.88` |
| ⏱ Tick | `28 ms` |
| ⌨️ Hotkey | `F6` |

## 🧩 Functions

| | Function | Sample |
|---|---|---|
| 🟢 | **Waveplate Planner** | ✅ on |
| 🟢 | **Convene Tracker** | ✅ on |
| ⚫ | **Daily Checklist** | ⛔ off |

> **Waveplate Planner** — Waveplate checklist for the day. turned on in the sample

> **Convene Tracker** — Convene pity and banner notes. turned on in the sample

> **Daily Checklist** — Activity and reward list. left off in the sample


## ✅ Before you share a preset

1. Confirm `build` in the JSON matches `fyxm-2cd1d2`.
2. Keep `writes_game_files` set to `false` in the ini.
3. Bind the overlay to `F6` and make sure the game does not already use that key.
4. After a client patch, bump `client_version_pin` and add a changelog line instead of editing old ones.
5. Status probe, if you run one locally: `GET http://127.0.0.1:47493/status` should return the build id as plain text.

## 💬 Questions

**❓ Where is the program?**

There is no program in this repo. The JSON and the Python sketch are the whole artifact.

**❓ Can I rename modules?**

Yes. Keys in `modules` are labels for your notes. The loader prints them and stops.

**❓ Which functions are for this game?**

These are Wuthering Waves functions, not a generic list: Waveplate Planner, Convene Tracker, Daily Checklist.


### 🏷 Tags

`waveplate-planner` `convene-tracker` `daily-checklist` `external-tool` `menu-2026`

🔎 **Also looked up as:** how to install, updated 2026, safe setup guide, windows 10/11, undetected status notes, step by step, community build, beginner friendly

> ⚠️ Community information hub. No game files are distributed here; the project only documents publicly available settings, presets and guides.

📌 Documentation for `wutheringwaves-injector` · Wuthering Waves · genre `gacha` · © 2026.

---

## 📎 Code and configs

### 🧾 Profile

```json
{
  "repo": "wutheringwaves-injector",
  "build": "fyxm-2cd1d2",
  "channel": "nightly",
  "game": "Wuthering Waves",
  "overlay": {
    "hotkey": "F6",
    "scale": 1.25,
    "opacity": 0.88,
    "tick_ms": 28
  },
  "modules": {
    "waveplate_planner": {"enabled": true, "weight": 3},
    "convene_tracker": {"enabled": true, "weight": 2},
    "daily_checklist": {"enabled": false, "weight": 2}
  },
  "local_api": "http://127.0.0.1:47493/status"
}
```

### 🐍 Loader

```python
# configs/load_profile.py  — build fyxm-2cd1d2
import json
from pathlib import Path

PROFILE = Path("configs") / "wutheringwaves-injector.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"waveplate_planner", "convene_tracker", "daily_checklist"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Wuthering Waves nightly", profile.get("build", "fyxm-2cd1d2"))
    print("on:", ", ".join(turned_on) or "none")
```

### ⚙️ Local ini

```ini
; wutheringwaves-injector.ini  — do not commit local overrides
[overlay]
hotkey=F6
scale=1.25
opacity=0.88
tick_ms=28

[safety]
read_only=true
writes_game_files=false
client_version_pin=2.25.3

[notes]
build=fyxm-2cd1d2
genre=gacha
```

### 📁 Layout

```text
wutheringwaves-injector/
  LICENCE.md
  configs/
    wutheringwaves-injector.json
    wutheringwaves-injector.ini
  notes/
    7dnhn-patch.txt
```

### 📝 Changelog

- `837bc93` document the local status endpoint — Daily Checklist
- `913d890` document the local status endpoint — Waveplate Planner
- `b9bbdae` drop unused menu page — Convene Tracker
- `4df2047` document the local status endpoint — Waveplate Planner

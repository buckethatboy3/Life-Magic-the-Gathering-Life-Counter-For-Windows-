# Lyfe Count

**A frosted-glass life counter for Magic: The Gathering.**
Runs 100% offline from a single file. No installs, no accounts, no internet — just open it and play.

*Version 1.1*

Theoretically, you should actually be able to launch the HTML file on any device, and this life counter will still work for you within your devices browser.

---

## What's in the folder

| File | What it does |
|---|---|
| `lyfe-count.html` | The entire app. Every screen, layout, and setting lives in this one file. |
| `Launch Lyfe Count.bat` | Quick launcher — opens the app in a clean, chromeless window (Chrome or Edge), or your default browser as a fallback. |
| `Build Lyfe Count EXE.bat` | Run this **once** to build `Lyfe Count.exe`. |
| `LyfeCount.cs` | Source code for the EXE. The build script needs it — you never have to open it. |
| `LyfeCount.ico` | The app icon, baked into the EXE during the build. |
| `README.md` | This file. |

Keep everything in one folder. After you've built the EXE, only the EXE matters — the rest can stay behind as your "source" copy.

---

## Quick start

**Option 1 — just play:** double-click `Launch Lyfe Count.bat`.

**Option 2 — make it a real app:**

1. Double-click `Build Lyfe Count EXE.bat`.
2. Wait a second or two — it compiles `Lyfe Count.exe` using the C# compiler already built into Windows 10/11. Nothing is downloaded or installed.
3. Done. `Lyfe Count.exe` is fully standalone: the whole app is embedded inside it. Copy it to your desktop, pin it, put it on a USB stick, share it — it works anywhere on its own.

While the EXE is running, it holds a Windows-level "display required" lock, so **the screen can never turn off mid-game**. The lock is released the moment you close the window. (The app also requests a browser wake lock on top of that, from the moment it opens.)

> First EXE launch creates its own private browser profile, so it can take a few extra seconds that one time. Every launch after that is instant.

---

## Setting up a game

The menu is the first thing you see:

- **Commander** — toggles commander mode: 40 starting life and commander damage tracking. Off = classic 20 life.
- **Players** — 1 to 6.
- **Starting Life** — 20 / 25 / 30 / 40 / 60.
- **Layout** — tap a preview card to choose where everyone sits. Each player count offers two arrangements; the little notches show which edge each player faces. Panels rotate so the numbers are right-side-up for whoever is sitting there.
- **Palette button (top-right)** — changes the background theme. Eight moods: Midnight, Nebula, Ocean, Ember, Forest, Rosé, Gold, and Graphite. Your choice applies to the whole app and is remembered.
- **New Game** starts fresh; **Resume** picks up exactly where you left off, even after closing the app entirely.

---

## During the game

### Life
- **Tap the right side** of your panel to gain life, **left side** to lose it. (Always from *your* seat's point of view — rotated panels included.)
- **Press and hold** to count fast.
- A small **+3 / −2 badge** floats up showing your running change, then fades.

### Commander damage (the swipe)
Swipe your counter **left** to page through commander damage from each opponent:

- Each page is **flooded with that opponent's color**, with their name and a colored dot at the top — you always know whose commander you're looking at.
- The page dots at the bottom of your panel are color-coded the same way.
- Tapping +/− on a commander page adjusts that damage **and automatically deducts your life**. Lower it to fix a mistake and the life comes back.
- The number turns **red at 21** — lethal.
- Swipe right to get back to your life total.

### The gear (per player)
Tap the small gear on any panel:

- **Name** — tap the field and type.
- **Color** — nine iOS-style colors. This is your identity everywhere: your panel tint, and your dot/page on everyone else's commander damage.
- **Counters** — poison, energy, and experience. Anything above zero shows as a pill at the top of your panel.
- **Monarch** — gold crown pill and a golden glow around your panel. Only one player can hold it; taking it removes it from whoever had it.
- **Eliminate** — grays out the panel with a skull. Tap again (Revive) to undo.
- **Reset** — resets just this player. Asks "Sure?" first.

### The ••• pill (top center)
- **Menu** — back to setup (the game is saved automatically).
- **Fullscreen** — toggle.
- **Keep Awake** — shows the wake-lock state; it's on by default from launch. Tap to toggle.
- **Reset All** — everyone back to starting life, counters cleared. Asks "Sure?" first.

---

## Good to know

- **Everything auto-saves** — every life change, name, color, and counter. Close the window mid-game and Resume will restore it.
- **Touch-first** — taps, holds, and swipes all work with fingers, mouse, or pen. Great on a touchscreen laptop or tablet lying flat on the table.
- **Fully offline** — the app never talks to the internet. Your data never leaves the device.

## Troubleshooting

- **"Could not find the .NET compiler" when building** — very rare; it means .NET Framework 4.x is missing. Install it from Microsoft (free), or just keep using `Launch Lyfe Count.bat`.
- **EXE opens in a plain browser tab** — happens only if neither Chrome nor Edge is installed. The counter still works; the EXE keeps a small keep-awake window open instead.
- **Keep Awake button won't light up** — some browsers don't support wake locks. If you're using the EXE it doesn't matter: Windows itself is keeping the screen on.
- **Want a clean slate?** Use Reset All from the ••• pill, or start a New Game from the menu.

---

*Lyfe Count keeps score; the topdecks are up to you.*
![Uploading Screenshot 2026-07-16 151348.png…]()
<img width="2730" height="1530" alt="Screenshot 2026-07-16 151301" src="https://github.com/user-attachments/assets/5182c448-1382-4339-85cc-f707c6273677" />


# Alienware Area 51 ALX - ATX PSU Adapter Harness 
> **Ditch the proprietary PSU. Keep the exhaust flap. Keep the LEDs. Run ATX 3.X and 12VHPWR.**
*Built out of frustration with proprietary hardware; shared so you don't have to figure it out from scratch.*

[![Type](https://img.shields.io/badge/Type-Cable%20Adapter%20%2F%20Harness-blue)](#materials)
[![Connector](https://img.shields.io/badge/Base-24Pin%20ATX%20%E2%86%92%2010Pin%20ATX-orange)](#how-it-works)
[![Difficulty](https://img.shields.io/badge/Difficulty-Intermediate%20%E2%80%93%20Soldering%20Required-yellow)](#before-you-start)
[![Tested](https://img.shields.io/badge/Tested-Alienware%20ALX-green)](#compatibility)
[![License](https://img.shields.io/badge/License-Custom%20%E2%80%93%20No%20Derivatives-lightgrey)](#license)
[![Risk](https://img.shields.io/badge/Use%20at%20your%20own%20risk-%E2%9A%A0%EF%B8%8F-red)](#disclaimer)

<p align="center">
  <img src="cablebuild/Desktop_Setup.jpeg" alt="Alienware ALX ATX Conversion Banner" width="100%">
</p>


---

## Why does this exist?

The Alienware ALX ships with a **proprietary PSU** that uses a non-standard connector.  
Modern GPU builds especially with **ATX 3.X** and Nvidia's **12V-2x6 (12VHPWR)** connector make replacing this PSU basically mandatory.

The original PSU is also **notoriously inefficient** by modern standards.

**The problem:** The MIO/FX board (responsible for LED control and the exhaust flap mechanism) is wired directly into that proprietary connector. Swap the PSU and you lose the MIO/FX board entirely - no LEDs, no exhaust flap control.

**This project solves that.** A custom adapter harness that lets you run a standard ATX PSU while keeping the MIO/FX board fully functional.

> This project is a few years old — but since people keep asking, here it is properly documented.

---

## How it works

<p align="center">
  <img src="cablebuild/Schematics.jpeg" alt="Wiring Schematic" width="90%">
</p>

The core idea:

1. **24-pin ATX splitter** — splits the main ATX output
2. **24-pin -> 10-pin ATX adapter** (Lenovo/IBM type — these exist off the shelf)
3. The adapter is then **rewired/repinned** according to the schematic above to match the ALX MIO/FX board pinout

The proprietary ALX connector was reverse-engineered by measuring voltages and tracing pins. Finding the exact connector spec took a while — the Lenovo/IBM 24→10 pin adapter turned out to be the right fit after a lot of searching and measuring.

> ⚠️ **The adapter must be repinned/rewired as shown in the schematic. Do not plug it in stock.**

---

## Materials

<p align="center">
  <img src="cablebuild/Materials_1.jpeg" alt="Materials Overview 1" width="45%">
  &nbsp;&nbsp;
  <img src="cablebuild/Materials_2.jpeg" alt="Materials Overview 2" width="45%">
</p>

| Item | Notes |
|---|---|
| 24-pin ATX splitter cable | Standard, widely available |
| Lenovo/IBM 24-pin → 10-pin ATX adapter | The key part — check eBay/AliExpress |
| Assorted wire (matching AWG) | For the repinning |
| Heat shrink tubing | For insulation and clean finish |
| Soldering iron + solder | Required — no shortcuts |
| Multimeter | For continuity checks before powering on |

> 🤠 *Wago connectors technically work if you want to go rustic — but the aesthetics will suffer. You've been warned.*

---

## 🔧 Before You Start

1. **Have the schematic open** before you touch anything — `cablebuild/Schematics.jpeg`
2. **Soldering skills are required.** This is not a crimp-only job.
3. **Measure twice, solder once.** Use a multimeter to verify every connection before powering on.
4. **Do not skip the repinning step.** The Lenovo adapter is correct physically but wired differently — it must be remapped per the schematic.
5. **Check your BIOS version** — see the software section below.

---

## Software — BIOS / Firmware Fix

Getting the system to POST with a non-Alienware PSU can cause errors.  
There are several approaches floating around (including flashing Alienware Hardware IDs to the mainboard) — all of which are painful.

I found a simpler path.

<p align="center">
  <img src="cablebuild/Error_1.png" alt="POST Error Screenshot" width="70%">
</p>

**The fix is a `.BAT` file** included in this repo. If you have the **original factory Command Center**, run it and you're done.

According to members in the Dell community forum, this also works on **Software version 2.6.17.0**.

> No flashing. No Hardware ID spoofing. Just run the batch file.

---

## ❌ What this is NOT

- Not a plug-and-play solution
- Not suitable for beginners without soldering experience
- Not tested on every ALX revision
- Not affiliated with Dell or Alienware in any way

---

## 📜 License

**Custom License — Personal & Non-Commercial Use Only**

- ✅ You may use this guide for your own personal build
- ✅ You may share the link to this repository
- ❌ No modifications and redistribution of modified versions
- ❌ No commercial use or resale
- ❌ No claiming this work as your own

All rights reserved by the original author.

---

## ⚡ Disclaimer

> **Use at your own risk.**  
> Working with mains-voltage PSUs and custom wiring can cause damage to hardware, data loss, fire, or personal injury if done incorrectly.  
> No warranty is provided. The author accepts no liability for any damage resulting from use of this guide.  
> Always verify wiring with a multimeter before powering on.

---

*Stop searching. Start building*

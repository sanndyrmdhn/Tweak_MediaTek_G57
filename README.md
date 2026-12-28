<div align="center">

# GPU & CPU Tweak — MediaTek Mali-G57

**Kernel-Level GPU & CFS Scheduler**

<p>
  <img src="https://img.shields.io/badge/Chipsets-Dimensity%20700%20%7C%20720%20%7C%20800%20%7C%20800U-FF6F00?style=for-the-badge" alt="Supported Chipsets" />
  <img src="https://img.shields.io/badge/Android-12%2B-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android 12+" />
  <img src="https://img.shields.io/badge/Kernel-4.14%2B-FCC624?style=for-the-badge&logo=linux&logoColor=black" alt="Kernel 4.14+" />
  <img src="https://img.shields.io/badge/Magisk-26%2B-00AF9C?style=for-the-badge&logo=magisk&logoColor=white" alt="Magisk 26+" />
</p>

<p>
  <a href="https://github.com/sanndyrmdhn/Tweak_MediaTek_G57/releases">
    <img src="https://img.shields.io/github/v/release/sanndyrmdhn/Tweak_MediaTek_G57?style=flat-square&label=Latest%20Release&color=blue" alt="Latest Release" />
  </a>
  <a href="https://github.com/sanndyrmdhn/Tweak_MediaTek_G57/releases">
    <img src="https://img.shields.io/github/downloads/sanndyrmdhn/Tweak_MediaTek_G57/total?style=flat-square&label=Downloads&color=success" alt="Downloads" />
  </a>
  <img src="https://img.shields.io/github/last-commit/sanndyrmdhn/Tweak_MediaTek_G57?style=flat-square&label=Last%20Update&color=informational" alt="Last Commit" />
  <img src="https://img.shields.io/github/stars/sanndyrmdhn/Tweak_MediaTek_G57?style=flat-square&color=yellow" alt="Stars" />
</p>

</div>

---

### Supported Chipsets

`Dimensity 700 (MT6833)` · `Dimensity 720 (MT6853)` · `Dimensity 800 (MT6873)` · `Dimensity 800U (MT6877)`

---

### What You Get After Installing

This module tunes the **Mali-G57 GPU** and **Linux CFS CPU scheduler** after boot to cut rendering latency, smooth out frame pacing, and stop power-saving heuristics from causing jank during gaming:

#### GPU Benefits (Mali-G57)
- **Zero Idle Wake Spikes:** Forces the `always_on` power policy so the GPU doesn't stutter waking up mid-frame.
- **Fairer, Faster Rendering:** Enables context-aware job scheduling across shader cores, disables job serialization for parallel execution, and tightens DVFS & job scheduling periods to **25 ms**.
- **Fewer Crashes & Allocation Stutters:** Raises soft job timeout (**5000 ms**) and reset timeout (**3000 ms**), expands main memory pools to **32,768 pages** (16 slots), and caps low-priority pools at **64 pages**.

#### CPU Benefits (CFS Scheduler)
- **Less Gaming Jank:** Turns off energy-aware, C-state-aware, and child-first scheduling so power-saving heuristics don't throttle or interrupt active game threads.
- **Balanced Latency & Throughput:** Sets scheduler latency to **8 ms**, minimum granularity to **1 ms**, and wakeup granularity to **1.5 ms**.
- **Smoother Multi-Core Load Balancing:** Sets migration cost to **50 µs** to avoid excessive core bouncing, with a migration batch size of **32**.
- **Responsive Audio & Input:** Reserves **95%** real-time runtime (`sched_rt_runtime_us 950000`), enables sync hints, and clamps utilization between **64** and **1024** to prevent thread starvation.

---

### Compatibility & Installation

- **Android:** 12.0+ | **Kernel:** 4.14+ | **Root:** Magisk 26+ *(untested on KernelSU / APatch)*

1. Download the latest ZIP from the [**Releases page**](https://github.com/sanndyrmdhn/Tweak_MediaTek_G57/releases).
2. Flash the module in **Magisk Manager**.
3. Reboot your device.

> [!NOTE]
> The Mali GPU sysfs path (`13000000.mali`) is platform-specific—please verify the path on your device before flashing.

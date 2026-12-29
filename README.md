# FPGA Treadmill Controller

## Petri Net–Based Digital Control System

**Academic digital-design project · VHDL · Terasic DE0-CV · Functional simulation with GHDL 6.1.0**

This release layout uses a text-only cover while permission to publish the board photograph is unresolved.

## Overview

This academic prototype models discrete treadmill speed and incline control with a Petri net and implements the controller in VHDL. Four speed levels and four incline levels are encoded as two-bit outputs. On the DE0-CV, LEDs represent those outputs; the project does not drive a motor or an incline actuator.

The design includes manual adjustments, selectable automatic routines, start/stop control, a presence input, and reduced demonstration intervals. Manual behavior was simulated. The physical demonstration focused on automatic LED output sequences.

## Architecture

![Controller architecture from inputs and Petri net model to VHDL outputs and FPGA LEDs](docs/architecture.png)

| Block | Role |
| --- | --- |
| Petri net model | Defines speed/incline places and parallel mode, intensity, and exercise-control places. |
| `rtl/petri.vhd` | Implements transition guards, clocked place updates, interval counters, and output decoding. |
| `rtl/clk_1Hz.vhd` | Divides the board clock to a nominal 1 Hz demonstration clock. |
| `quartus/RDPP11.bdf` | Connects the VHDL blocks to the DE0-CV inputs and LED outputs in the Quartus project. |

The RTL declares 24 places (`Q0`–`Q23`) and 61 transition signals (`Tr0`–`Tr60`). `Q0`–`Q15` encode the 16 speed/incline combinations. The remaining places track mode, intensity, and exercise control. The speed bits are `C1:C0`; the incline bits are `P1:P0`.

The board input `S` represents presence through a switch. It is not evidence of a physical weight sensor. On a clock edge with `S = 0`, `Tr59` moves exercise control from active `Q21` to `Q22`. Speed becomes `00`; incline may retain its current value because its output equations are not gated by the active-state signal. `Tr60` takes `Q22` toward finalization when `I = 1`; it does not resume the interrupted routine.

## Automatic routines

![High- and low-intensity automatic Petri net routes and their encoded LED outputs](docs/automatic-routes.png)

| Profile | Place route | Reduced demonstration intervals |
| --- | --- | --- |
| High intensity | `Q0 → Q1 → Q6 → Q11 → Q15 → Q0` | `10 + 15 + 10 + 5` clock ticks |
| Low intensity | `Q0 → Q1 → Q6 → Q0` | `15 + 10` clock ticks |

The intervals were deliberately shortened to make simulation and LED demonstration practical. The final five-tick high-intensity segment uses the existing shared `T15` counter; there is no separate `T5` timer. These counts describe the reduced demonstration model, not a measured hardware timing result.

## Functional validation

The assertion-based `sim/tb_petri.vhd` testbench passed with **GHDL 6.1.0**. It checks selected manual speed/incline changes, both automatic routines and their reduced intervals, presence loss, stop/finalization behavior, and reset priority. The run completed without assertion errors. It does **not** verify each of the 61 transitions individually.

From the project root, with GHDL available on `PATH`, rerun the same testbench:

```bash
bash sim/run-ghdl.sh
```

If GHDL is installed locally outside `PATH`, set `GHDL_BIN` to its executable for that command. The script analyzes `clk_1Hz.vhd`, `petri.vhd`, and `tb_petri.vhd`, then elaborates and runs `tb_petri` with VHDL-2008.

## Visual walkthrough

![Illustrative Petri net animation of reset, the high-intensity route, and presence loss](docs/petri-route-illustrative.gif)

**Illustrative animation:** the GIF explains selected states and LED bit pairs. It is not board footage, a GHDL waveform, or direct execution of the VHDL.

[Download the interactive HTML walkthrough](docs/petri-controller-explorer.html) and open the file locally in a browser to select High or Low, advance or play an illustrated route, inspect active `Q` places, and read `C1:C0 / P1:P0`. This HTML is also **illustrative**; its controls are not connected to a live GHDL simulation or the FPGA.

## Hardware and tools

- Terasic DE0-CV development board, Cyclone V device selected in the Quartus project.
- VHDL RTL and an Intel Quartus Prime project (`quartus/RDPP11.qpf`, `.qsf`, and `.bdf`).
- GHDL 6.1.0 for functional testbench analysis, elaboration, and simulation.
- Excalidraw for Petri net documentation.

The prepared project can be opened through `quartus/RDPP11.qpf` with a Quartus edition that supports Cyclone V. Its release `.qsf` retains the target device, board selection, source files, top-level schematic, and original pin locations. References to absent waveform files, an unused vendor template, and generated SignalTap data were omitted. This cleaned project has not been compiled in Quartus; its build and pin behavior remain to be verified there.

## Evidence boundaries and release status

- The physical demonstration shows encoded outputs on FPGA LEDs. It does not establish motor control, actuator control, or product readiness.
- Quartus synthesis, fitting, device utilization, and timing analysis have **not** been validated for the corrected source. No such metrics are claimed here.
- The complete Petri net image is omitted until its connections and labels are checked against the reconciled diagram and VHDL.
- The board photograph and original video are omitted from this README pending publication permission and privacy review.
- This was a **group academic project** with two principal authors. See [AUTHORS.md](AUTHORS.md) for the current attribution placeholder. No sole authorship is asserted. A public reuse license has not been selected.

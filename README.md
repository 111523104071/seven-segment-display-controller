# 7-Segment Display Controller (Verilog HDL)

**Internship / Academic Mini Project — VLSI / Digital Design**

> Name: `K. Akhilesh Raju`
> Registration No.: `111523104071`
> Domain: `Digital VLSI Design / RTL Design`
> Email: `akhil25chinnu@gmail.com`

---

## 1. Objective

To design, simulate and verify a **7-Segment Display Controller** in Verilog HDL that converts a 4-bit Binary Coded Decimal (BCD) value (0–9) into the correct 7-bit segment pattern using **lookup-table (combinational) logic**, and to drive the displayed digit automatically using an internal counter and clock divider — the same architecture used in real digital clocks, counters, and embedded display modules.

## 2. Introduction

A seven-segment display (SSD) is one of the most common output devices used in digital electronics to display decimal digits (0–9). It consists of 7 individual LED (or LCD) segments labelled **a to g**, arranged so that different combinations of lit segments form the digits 0 through 9. Because the mapping from a binary/BCD value to the correct segment pattern is fixed and finite, it is naturally implemented in hardware as a **combinational lookup table**, typically coded as a `case` statement in Verilog. In this project, that decoder is combined with a simple digit counter and clock divider to form a complete, self-running **display controller** — a building block used inside digital clocks, frequency counters, calculators, and instrumentation panels.

## 3. Segment Layout & Convention

```
       --- a ---
      |         |
      f         b
      |         |
       --- g ---
      |         |
      e         c
      |         |
       --- d ---
```

- Display type: **Common-Cathode**, segments are **active-HIGH** (segment lights up when its bit = 1)
- Bit ordering used in RTL: `seg[6:0] = {g, f, e, d, c, b, a}`

## 4. Truth Table (BCD → Segments)

| BCD | Digit | g | f | e | d | c | b | a | seg (7-bit) |
|-----|-------|---|---|---|---|---|---|---|-------------|
| 0000 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 0111111 |
| 0001 | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 0000110 |
| 0010 | 2 | 1 | 0 | 1 | 1 | 0 | 1 | 1 | 1011011 |
| 0011 | 3 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1001111 |
| 0100 | 4 | 1 | 1 | 0 | 0 | 1 | 1 | 0 | 1100110 |
| 0101 | 5 | 1 | 1 | 0 | 1 | 1 | 0 | 1 | 1101101 |
| 0110 | 6 | 1 | 1 | 1 | 1 | 1 | 0 | 1 | 1111101 |
| 0111 | 7 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 0000111 |
| 1000 | 8 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1111111 |
| 1001 | 9 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 1101111 |

## 5. Architecture / Block Diagram

```
        ┌────────────────────┐
        │   clock_divider     │
 clk ──►│  (COUNT_MAX param)  │──► tick (slow enable pulse)
 rst ──►│                      │
        └────────────────────┘
                    │
                    ▼
        ┌────────────────────┐
        │  BCD Digit Counter   │   0 → 1 → 2 ... → 9 → 0 ...
        │   (inside top module)│
        └────────────────────┘
                    │  digit[3:0]
                    ▼
        ┌────────────────────┐
        │   bcd_to_7seg        │   Combinational
        │   (lookup table)      │──► seg[6:0]  (to display)
        └────────────────────┘
```

### Module Hierarchy

```
seven_seg_controller (top)
 ├── clock_divider        → generates a slow "tick" from the system clock
 └── bcd_to_7seg           → combinational BCD-to-segment lookup table
```

## 6. File Structure

```
seven_seg_project/
├── rtl/
│   ├── bcd_to_7seg.v            # Combinational lookup-table decoder
│   ├── clock_divider.v          # Clock divider / tick generator
│   └── seven_seg_controller.v   # Top module (counter + decoder)
├── tb/
│   └── tb_seven_seg_controller.v# Self-checking testbench
├── docs/
│   └── 7_Segment_Display_Controller.pptx
├── sim/                         # Simulation waveform output (generated)
├── Makefile
└── README.md
```

## 7. Tools Used (Free / Open-Source Platforms)

| Tool | Purpose |
|------|---------|
| **Icarus Verilog (iverilog)** | Compiling and simulating the RTL |
| **GTKWave** | Viewing waveform (.vcd) output |
| **EDA Playground** | Browser-based simulation (no install needed) |

## 8. How to Simulate

### Option A — Locally (Icarus Verilog + GTKWave)

```bash
# Compile
iverilog -o sim/seven_seg.out rtl/bcd_to_7seg.v rtl/clock_divider.v rtl/seven_seg_controller.v tb/tb_seven_seg_controller.v

# Run simulation
vvp sim/seven_seg.out

# View waveform
gtkwave seven_seg_controller.vcd
```

Or simply:
```bash
make sim      # compiles + runs
make wave     # opens GTKWave
```

### Option B — EDA Playground (no installation)

1. Go to [https://www.edaplayground.com](https://www.edaplayground.com)
2. Select **Icarus Verilog** as the simulator
3. Paste `rtl/bcd_to_7seg.v`, `rtl/clock_divider.v`, `rtl/seven_seg_controller.v` into the Design panel
4. Paste `tb/tb_seven_seg_controller.v` into the Testbench panel
5. Tick **"Open EPWave after run"** to view waveforms online
6. Click **Run**

## 9. Expected Simulation Output

```
t=15  : digit=0 -> seg=0111111
t=55  : digit=1 -> seg=0000110
t=95  : digit=2 -> seg=1011011
...
t=375 : digit=9 -> seg=1101111
TEST PASSED: all segment patterns matched expected values.
```

The testbench automatically compares every generated segment pattern against the expected lookup-table value for each digit and reports **PASS/FAIL**, so functional correctness is self-verified — no manual waveform inspection is required (though GTKWave can still be used to visually confirm timing).

## 10. Applications

- Digital clocks and timers
- Calculators and digital counters
- Frequency counters / measuring instruments
- Elevator floor indicators, token/queue display systems
- Automotive dashboards and embedded display panels

## 11. Conclusion

This project demonstrates a complete, hardware-realistic 7-segment display controller built from two clean, reusable RTL blocks: a combinational lookup-table decoder and a sequential clock-divider/counter. The design was functionally verified using a self-checking testbench in Icarus Verilog, with waveform analysis performed in GTKWave. The same lookup-table decoding technique scales directly to multi-digit, multiplexed display controllers used in real digital systems.

## 12. References

1. M. Morris Mano, *Digital Design*, Pearson Education — chapters on combinational logic design and code converters.
2. Samir Palnitkar, *Verilog HDL: A Guide to Digital Design and Synthesis*, Pearson.
3. IEEE Std 1364 — Verilog Hardware Description Language.
4. NPTEL course material: *Digital Circuits and VLSI* (Digital Design fundamentals, IIT lecture notes).
5. Icarus Verilog documentation — [https://steveicarus.github.io/iverilog/](https://steveicarus.github.io/iverilog/)
6. GTKWave documentation — [http://gtkwave.sourceforge.net/](http://gtkwave.sourceforge.net/)
7. EDA Playground — [https://www.edaplayground.com](https://www.edaplayground.com)

---

*This project was completed as part of an academic/internship VLSI mini-project on RTL design using free, open-source EDA tools.*

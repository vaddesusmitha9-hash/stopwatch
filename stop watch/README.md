# Digital Stopwatch Using Verilog

## Overview

This project implements a digital stopwatch using **Verilog HDL**. The design is simulated and verified using **ModelSim**.

The stopwatch displays time in the format:

```text
MM : SS : CC
```

where:

* `MM` = Minutes
* `SS` = Seconds
* `CC` = Centiseconds

The project is designed for simulation and does not target a specific FPGA development board.

## Features

* Verilog HDL implementation
* Start/Stop functionality
* Reset functionality
* Centisecond resolution
* Minute and second counters
* Parameterized clock frequency
* Start/Stop edge detection
* Verilog testbench
* ModelSim simulation
* Waveform verification
* GitHub-ready project structure

## Project Structure

```text
verilog-stopwatch/
│
├── README.md
│
├── src/
│   └── stopwatch.v
│
├── tb/
│   └── stopwatch_tb.v
│
├── sim/
│   └── run.do
│
└── docs/
    └── simulation_results.md
```

## Block Diagram

```text
                 +----------------+
                 |                |
      CLK ------>| Clock Divider  |
                 |                |
                 +-------+--------+
                         |
                         | 10 ms tick
                         v
                 +----------------+
                 |                |
 Start/Stop ---->| Stopwatch      |
 Reset --------->| Counter Logic  |
                 |                |
                 +-------+--------+
                         |
                         v
                 +----------------+
                 | MM : SS : CC   |
                 |                |
                 +----------------+
```

## Inputs

| Signal       | Description                       |
| ------------ | --------------------------------- |
| `clk`        | System clock                      |
| `reset`      | Active-high reset                 |
| `start_stop` | Rising edge toggles the stopwatch |

## Outputs

| Signal             | Description                |
| ------------------ | -------------------------- |
| `minute_tens`      | Tens digit of minutes      |
| `minute_ones`      | Ones digit of minutes      |
| `second_tens`      | Tens digit of seconds      |
| `second_ones`      | Ones digit of seconds      |
| `centisecond_tens` | Tens digit of centiseconds |
| `centisecond_ones` | Ones digit of centiseconds |

## How It Works

The input clock is divided to generate a 10 ms timing interval.

For a 50 MHz clock:

```text
Clock frequency = 50,000,000 Hz
Required tick frequency = 100 Hz

Clock cycles per centisecond:

50,000,000 / 100 = 500,000 cycles
```

Every 10 ms, the centisecond counter is incremented.

The counting hierarchy is:

```text
Centiseconds
      |
      v
Seconds
      |
      v
Minutes
```

The stopwatch counts from:

```text
00:00:00
```

up to:

```text
59:59:99
```

and then rolls over to:

```text
00:00:00
```

## Start/Stop Operation

The `start_stop` input is edge-detected.

A rising edge changes the running state:

```text
running = 0  →  running = 1
```

or:

```text
running = 1  →  running = 0
```

This prevents a continuously high button signal from repeatedly toggling the stopwatch.

## Reset Operation

When `reset` is high, all counters are cleared:

```text
00:00:00
```

The stopwatch also returns to the stopped state.

## Simulation

### Requirements

* ModelSim
* Verilog simulator
* Git
* GitHub account

### Run Using ModelSim

Open ModelSim and navigate to:

```text
verilog-stopwatch/sim
```

Then execute:

```tcl
do run.do
```

The script automatically:

1. Creates the ModelSim work library.
2. Compiles the Verilog design.
3. Compiles the testbench.
4. Starts the simulation.
5. Adds important signals to the waveform.
6. Runs the simulation.
7. Displays the complete waveform.

## Testbench

The testbench verifies:

* Reset operation
* Starting the stopwatch
* Stopwatch counting
* Stopping the stopwatch
* Holding the stopwatch value
* Restarting the stopwatch
* Resetting after operation

For faster simulation, the testbench overrides the clock frequency:

```verilog
stopwatch #(
    .CLK_FREQ_HZ(1000)
)
```

At 1000 Hz:

```text
1000 / 100 = 10 clock cycles per centisecond
```

This allows the stopwatch behavior to be observed quickly in ModelSim.

## Expected Simulation

After reset:

```text
00:00:00
```

After starting:

```text
00:00:01
00:00:02
00:00:03
...
```

When stopped, the displayed value remains unchanged.

After reset:

```text
00:00:00
```

## Verification

| Test Case        | Expected Result            |
| ---------------- | -------------------------- |
| Reset            | Time becomes `00:00:00`    |
| Start            | Stopwatch begins counting  |
| Count            | Centiseconds increment     |
| Seconds rollover | `00:00:99` → `00:01:00`    |
| Stop             | Time remains unchanged     |
| Restart          | Counting resumes           |
| Reset            | Time returns to `00:00:00` |

## Future Improvements

The project can be extended with:

* Seven-segment display driver
* FPGA implementation
* Push-button debouncing
* Lap-time functionality
* Countdown mode
* Hours counter
* LCD/OLED display
* UART output
* Buzzer
* Multiple lap memories

## Conclusion

This project demonstrates the design and verification of a digital stopwatch using Verilog HDL.

The stopwatch uses a clock divider, edge-detected Start/Stop control, and BCD-style counters for minutes, seconds and centiseconds. The functionality is verified using a Verilog testbench and ModelSim waveform simulation.

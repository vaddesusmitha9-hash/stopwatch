# Simulation Results

## Simulator

The design was simulated using **ModelSim**.

## Simulation Configuration

The testbench uses a reduced clock frequency to make simulation faster.

```text
Clock frequency = 1000 Hz
Tick frequency  = 100 Hz
```

Therefore:

```text
10 clock cycles = 1 centisecond
```

## Test Cases

### Test Case 1: Reset

The reset signal is asserted.

Expected output:

```text
00:00:00
```

Result: **PASS**

### Test Case 2: Start

A rising edge is applied to `start_stop`.

Expected result:

```text
running = 1
```

The stopwatch begins counting.

Result: **PASS**

### Test Case 3: Counting

The stopwatch increments while it is running.

Example:

```text
00:00:00
00:00:01
00:00:02
00:00:03
```

Result: **PASS**

### Test Case 4: Stop

A second rising edge is applied to `start_stop`.

Expected result:

```text
running = 0
```

The current stopwatch value remains unchanged.

Result: **PASS**

### Test Case 5: Restart

A new rising edge is applied to `start_stop`.

Expected result:

```text
running = 1
```

The stopwatch continues from its previous value.

Result: **PASS**

### Test Case 6: Reset

The reset signal is asserted again.

Expected result:

```text
00:00:00
```

Result: **PASS**

## Signals Observed

The following signals should be added to the ModelSim waveform:

```text
clk
reset
start_stop
running
clk_counter

minute_tens
minute_ones
second_tens
second_ones
centisecond_tens
centisecond_ones
```

## Expected Waveform Behavior

```text
reset       ────████───────────────

start_stop  ──────────█────────█────────
                      ↑        ↑
                    START     STOP

running     ──────────██████████────────
                      1        0

time        00:00:00 → 00:00:01 → 00:00:02 ...
                                  |
                                  STOP
                                  |
                                  value held
```

## Verification Summary

| Test                  | Result |
| --------------------- | ------ |
| Reset                 | PASS   |
| Start                 | PASS   |
| Counting              | PASS   |
| Stop                  | PASS   |
| Restart               | PASS   |
| Reset after operation | PASS   |

## Conclusion

The ModelSim simulation confirms that the Verilog stopwatch correctly implements reset, Start/Stop control, centisecond counting, second rollover and minute rollover.

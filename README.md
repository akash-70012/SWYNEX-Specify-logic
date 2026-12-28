# Task 01: Specify Logic (Digital Controller)

## 1. Logic

The output is 1 only when reset is 0 and enable, input_a and input_b are all 1.

**Boolean Expression:**

`out = (NOT reset) AND enable AND input_a AND input_b`

## 2. Truth Table (Practice Data)

| case_id | reset | enable | input_a | input_b | expected_output |
|---|---|---|---|---|---|
| T01 | 0 | 0 | 0 | 0 | 0 |
| T02 | 0 | 0 | 0 | 1 | 0 |
| T03 | 0 | 0 | 1 | 0 | 0 |
| T04 | 0 | 0 | 1 | 1 | 0 |
| T05 | 0 | 1 | 0 | 0 | 0 |
| T06 | 0 | 1 | 0 | 1 | 0 |
| T07 | 0 | 1 | 1 | 0 | 0 |
| T08 | 0 | 1 | 1 | 1 | 1 |
| T09 | 1 | 0 | 0 | 0 | 0 |
| T10 | 1 | 0 | 0 | 1 | 0 |
| T11 | 1 | 0 | 1 | 0 | 0 |
| T12 | 1 | 0 | 1 | 1 | 0 |
| T13 | 1 | 1 | 0 | 0 | 0 |
| T14 | 1 | 1 | 0 | 1 | 0 |
| T15 | 1 | 1 | 1 | 0 | 0 |
| T16 | 1 | 1 | 1 | 1 | 0 |

## 3. Assumptions

These assumptions are not defined by the practice data.

- All signals are 1 bit (0 or 1).
- The output updates on the rising edge of `clk`.
- Clock period is 10 ns in simulation.
- Reset is synchronous and active-high.
- Inputs are stable before the clock edge.
- The output is unknown until the first rising edge.

## 4. Design Decisions

| Decision | Reason |
|---|---|
| Registered output | Changes only on the clock edge |
| Reset has priority | Forces the output to 0 in any condition |
| Output is 0 when enable is 0 | Matches the practice data without using an old value |
| Invalid values | Not explicitly handled by the RTL; input validation is outside this module |

## 5. Limitations

- The circuit cannot detect missing inputs; a separate script is required.
- The script does not check for missing rows or header columns.
- Gate delays and reset timing between clock edges were not tested.
- Functional verification has not yet been performed.

## 6. Verilog RTL Implementation

The digital controller is implemented using Verilog HDL.

**Design characteristics:**

- Sequential digital logic.
- Positive-edge-triggered clock (`posedge clk`).
- Synchronous active-high reset.
- Registered output.
- Non-blocking assignment (`<=`) for sequential logic.

**Output condition:**

The output becomes HIGH only when reset is LOW and all three control/data inputs are HIGH. Otherwise, the output becomes LOW at the next rising clock edge.

## 7. Tools and Technologies

| Tool | Purpose |
|---|---|
| Verilog HDL | Hardware description |
| Visual Studio Code | Code editing |
| Icarus Verilog | Compilation |

## 8. Compilation
**Compilation result:**

- Compilation completed without reported errors.
- Output executable `digital_controller.out` was generated.
- No waveform file was generated.

## 9. Verification Status

| Verification activity | Status |
|---|---|
| RTL implementation | Completed |
| Syntax checking | Completed |
| Compilation | Completed |
| Testbench development | Not included in Task 01 |
| Functional simulation | Pending |
| Waveform analysis | Pending |



```


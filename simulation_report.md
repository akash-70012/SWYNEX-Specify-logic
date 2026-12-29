# Digital Controller – Simulation and Timing Report

## 1. Project Overview

This report documents the simulation results and timing behavior of a Digital Controller implemented using Verilog HDL.

The objective is to verify the controller's output behavior for all possible binary input combinations and document the timing assumptions.

## 2. Tools Used

- Visual Studio Code
- Verilog HDL
- Icarus Verilog
- GTKWave (for waveform inspection)

## 3. Simulation Configuration

| Parameter | Value |
|---|---|
| Clock period | 10 ns |
| Clock frequency | 100 MHz |
| Clock HIGH duration | 5 ns |
| Clock LOW duration | 5 ns |
| Clock triggering | Positive edge |
| Reset | Synchronous, active-high |
| Input combinations | 16 |
| Simulation type | RTL simulation |

## 4. Timing Assumptions

1. The clock has a period of 10 ns.
2. The clock starts LOW.
3. Inputs are applied at the falling edge of the clock.
4. The output updates at the next rising edge.
5. The output is checked 1 ns after the rising edge.
6. Reset is synchronous and active-high.
7. Inputs remain stable during the sampling interval.

## 5. Validation Results

All 16 binary input combinations were simulated.

Representative validation cases:

| Case | Reset | Enable | A | B | Expected | Observed | Result |
|---|---:|---:|---:|---:|---:|---:|---|
| T01 | 0 | 0 | 0 | 0 | 0 | 0 | PASS |
| T07 | 0 | 1 | 1 | 0 | 0 | 0 | PASS |
| T08 | 0 | 1 | 1 | 1 | 1 | 1 | PASS |
| T16 | 1 | 1 | 1 | 1 | 0 | 0 | PASS |

## 6. Overall Simulation Results

| Parameter | Result |
|---|---:|
| Total test cases | 16 |
| Passed | 16 |
| Failed | 0 |
| Overall status | PASS |

## 7. Waveform Documentation

The testbench generates a VCD waveform file named `digital_controller.vcd`.

The waveform contains:

- Clock signal
- Reset signal
- Enable signal
- Input A
- Input B
- Expected output
- Actual output

The input signals are updated at falling clock edges, and the registered output is updated at rising clock edges.

Waveform evidence should be attached after inspecting the generated VCD file.

## 8. Limitations

- This is an RTL-level simulation.
- No physical hardware implementation was performed.
- Propagation delays and setup/hold timing were not characterized.
- No FPGA or ASIC physical signoff was performed.
- The results apply to the defined binary test cases and simulation assumptions.

## 9. Conclusion

The Digital Controller was simulated using Icarus Verilog.

All 16 binary input combinations produced the expected output in the simulation. The testbench verified the synchronous output behavior and reset priority.

The simulation provides functional verification evidence but does not represent physical hardware signoff.
## 10. Timing Verification Evidence

The generated VCD file was inspected to confirm the presence of the following simulation signals:

- Clock (`clk`)
- Reset (`reset`)
- Enable (`enable`)
- Input A (`input_a`)
- Input B (`input_b`)
- Expected output (`expected`)
- Actual output (`out`)

### Timing Configuration

| Parameter | Value |
|---|---|
| Clock period | 10 ns |
| Clock frequency | 100 MHz |
| Clock HIGH duration | 5 ns |
| Clock LOW duration | 5 ns |
| VCD timescale precision | 1 ps |

### Timing Observation

Input combinations are applied at the falling edge of the clock. The registered output is checked 1 ns after the next rising edge.

The VCD file confirms that the required signals are recorded for waveform inspection.

**Note:** This report documents RTL simulation timing only. It does not establish physical propagation delay or hardware timing signoff.
# SWYNEX-Simulate-testbench (Task 03)

Simulated VLSI Design Internship submission for **Swynex Technologies** — **Task 3: Simulate testbench** (`Digital controller (simulated)`). All practice inputs are synthetic; no real client, production, or personal data is included.

Repository: `https://github.com/alok-maddheshiya/SWYNEX-Simulate-testbench`

## Repository Structure

```text
SWYNEX-Simulate-testbench/
├── Inputs/
│   ├── practice-data.csv          # Supplied synthetic dataset (16 vectors, 6 fields; unmodified)
│   └── data-dictionary.csv        # Field definitions and synthetic value guidance
├── Outputs/
│   └── validation-template.csv    # Validation log (normal, missing/empty input, constraint violation)
├── rtl/
│   └── digital_controller.v       # Synthesizable Verilog RTL module
├── sim/
│   └── tb_digital_controller.v    # Self-checking 16-vector Verilog testbench (T01-T16)
├── evidence/
│   ├── sim_run.txt                # Terminal compile + vvp log (16/16 VECTORS PASSED, EXIT_CODE=0)
│   └── sim_compile.png            # Terminal screenshot of passing simulation
└── README.md                      # Setup, assumptions, reproducibility, and limitations
```

## Logic & Assumptions

- **Clock & Reset:** Positive-edge triggered (`posedge clk`) with active-high synchronous reset (`reset = 1` forces `output_y <= 1'b0`, overriding `enable` across `T09`–`T16`).
- **Gating Behavior:** `output_y <= !reset && enable && input_a && input_b`; `T08` (`reset=0, enable=1, input_a=1, input_b=1`) is the sole `output_y = 1` vector.
- **Missing / Invalid Inputs:** Flagged at the validation/spec level rather than silently replaced with `0`.

## Validation Summary

| Test ID | Case | Expected | Observed | Status | Evidence |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T01 | Normal input | `T08`: `output_y = 1` on `posedge clk` | `16/16` vectors matched; `EXIT_CODE=0` | PASS | `evidence/sim_run.txt` |
| T02 | Missing/empty input | Flag incomplete input (no silent `0`-fill) | Flagged at spec/input level | PASS | `evidence/sim_compile.png` |
| T03 | Constraint violation | `T09`–`T16`: `output_y = 0` when `reset = 1` | Active-high reset overrode `enable` & inputs | PASS | `evidence/sim_run.txt` |

## Tools & Reproducibility

- **Toolchain:** Icarus Verilog (`iverilog -g2012` and `vvp`) on macOS (`zsh`).

Run from the repository root:

```bash
{
  echo "=== Icarus Verilog Testbench Sim ==="
  iverilog -g2012 -o /tmp/tb_sim.out rtl/digital_controller.v sim/tb_digital_controller.v 2>&1
  vvp /tmp/tb_sim.out 2>&1
  echo "EXIT_CODE=$?"
} | tee evidence/sim_run.txt
```

## Limitations

- Uses fictional/synthetic practice vectors only (no credentials, API keys, or confidential records).
- GTKWave waveform export was omitted for this task; verification relies on the self-checking simulation log and terminal screenshot.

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

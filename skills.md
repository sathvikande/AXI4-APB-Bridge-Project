# EDA Workflow Skills (Anti-Gravity)

## 1. Synthesis
- **Tool:** `yosys`
- **Goal:** Convert Verilog/SystemVerilog RTL to gate-level netlist.
- **Workflow:** 1. Use `yosys -c synthesis.tcl` to run the synthesis flow.
  2. If errors occur, analyze the `synth.log` and suggest SDC constraint fixes.

## 2. Simulation & Verification
- **Tool:** `cocotb`
- **Goal:** Verify RTL using Python-based testbenches.
- **Workflow:**
  1. Trigger simulation via `make`.
  2. Agent should automatically check `results.xml` for test failures.

## 3. Physical Design (P&R)
- **Tool:** `openroad`
- **Goal:** Place and Route to generate GDSII.
- **Workflow:**
  1. Agent must ensure `sky130_fd_sc_hd` library is linked.
  2. Invoke `openroad -python flow.tcl`.

## 4. AI-Agentic Error Handling
- If any tool fails, the agent must:
  1. Capture the last 20 lines of `stderr`.
  2. Map the error to known PDK/Synthesis issues.
  3. Propose code changes to the RTL file.

# 01. Functional Simulation

## 1. Objective

To verify the functional correctness of the 8-bit registered ALU using Icarus Verilog before proceeding with the ASIC synthesis and physical design stages.

## 2. Simulation Environment

| Parameter | Details |
|---|---|
| Design | 8-bit ALU |
| RTL File | alu8.v |
| Testbench | tb_alu8.v |
| Simulator | Icarus Verilog |
| Waveform Viewer | GTKWave |
| Waveform Format | VCD |

## 3. Commands Executed

### Step 1: Navigate to the project directory

**Command:**

```bash
cd ~/alu8-rtl2gds
```

**Purpose:**

Navigate to the directory containing the RTL source and testbench files.

### Step 2: Compile and execute the simulation

**Command:**

```bash
iverilog -o sim.vvp tb/tb_alu8.v src/alu8.v && vvp sim.vvp
```

**Purpose:**

- Compile the Verilog testbench and RTL source using Icarus Verilog.
- Generate the simulation executable `sim.vvp`.
- Execute the simulation using the VVP runtime.
- Generate the VCD waveform file.

### Step 3: View the simulation waveform

**Command:**

```bash
gtkwave alu8.vcd
```

**Purpose:**

Open the generated VCD file using GTKWave to examine the signal transitions and functional behaviour of the ALU.

## 4. Simulation Results

**Terminal Output:**

```text
VCD info: dumpfile alu8.vcd opened for output.
PASS: all 2000 vectors matched
tb/tb_alu8.v:54: $finish called at 20026000 (1ps)
```

### Verification Summary

| Parameter | Result |
|---|---:|
| Test vectors applied | 2000 |
| Matching vectors | 2000 |
| Mismatches | 0 |
| Simulation status | PASS |

## 5. Simulation Waveform

The generated VCD waveform was examined using GTKWave.

![ALU8 Simulation Waveform](screenshots/waveform.png)

## 6. Conclusion

The functional simulation of the 8-bit ALU was completed successfully using Icarus Verilog. All 2000 test vectors matched the expected results, with zero mismatches. The generated waveform was examined using GTKWave to observe the signal transitions.

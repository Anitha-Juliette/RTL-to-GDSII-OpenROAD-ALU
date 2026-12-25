# 02 – RTL Synthesis

## 1. Objective
To synthesize the 8-bit registered ALU using Yosys through the OpenROAD Flow Scripts (ORFS) and map the RTL design to the SKY130HD standard-cell library.

## 2. Tool and Technology
- Flow: OpenROAD Flow Scripts (ORFS)
- Synthesis tool: Yosys
- Technology: SKY130HD
- Design: ALU8

## 3. Command Executed

```bash
cd ~/OpenROAD-flow-scripts/flow

make DESIGN_CONFIG=./designs/sky130hd/alu8/config.mk synth
```

## 4. Synthesis Results

The synthesis statistics were obtained from:

```bash
cat reports/sky130hd/alu8/base/synth_stat.txt
```

### Summary of Results

| Parameter | Result |
|---|---:|
| Total standard cells | 199 |
| Total cell area | 1605.2896 µm² |
| Sequential cell area | 251.4912 µm² |
| Sequential area percentage | 15.67% |
| Number of ports | 8 |
| Total port bits | 31 |

## 5. Generated Files

**Reports:**
- [synth_stat.txt](reports/synth_stat.txt) – Synthesis statistics.
- [synth_check.txt](reports/synth_check.txt) – Synthesis checks.

**Results:**
- [1_2_yosys.v](results/1_2_yosys.v) – Synthesized Verilog netlist.
- [1_synth.odb](results/1_synth.odb) – Synthesis database.

## 6. Observation

The RTL design was successfully mapped to 199 SKY130HD standard cells with a total synthesized cell area of 1605.2896 µm². Sequential elements account for 15.67% of the total cell area.

## 7. Conclusion

The RTL synthesis stage generated the mapped netlist and synthesis reports for the ALU8 design using the SKY130HD technology library.

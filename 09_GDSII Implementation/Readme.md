# 09 – Parasitic Extraction and Final GDSII Generation

## 1. Overview

The final stage of the RTL-to-GDSII implementation involves parasitic extraction, final design reporting, density filling and GDSII generation.

After successful detailed routing, OpenROAD performs parasitic extraction using the SKY130HD extraction rules. The extracted resistance and capacitance information is written into a SPEF file.

The final physical design is then exported in GDSII format for graphical inspection using KLayout.

This stage also generates the final OpenROAD database, DEF, SDC and gate-level Verilog files.

## 2. Configuration and Prerequisites

The implementation uses:

- OpenROAD Flow Scripts
- SKY130HD platform
- OpenROAD
- KLayout
- Python virtual environment
- KLayout Python module
- PyYAML Python package

The SKY130HD platform configuration enables parasitic extraction through:

```makefile
export RCX_RULES = $(PLATFORM_DIR)/rcx_patterns.rules
```

The extraction rules are located at:

```text
platforms/sky130hd/rcx_patterns.rules
```

## 3. Python Virtual Environment Setup

During GDSII generation, the flow requires the KLayout Python module.

The Ubuntu system uses an externally managed Python environment (PEP 668), so direct system-wide installation using `pip` was not permitted.

A dedicated Python virtual environment was created inside the OpenROAD Flow Scripts directory.

### 3.1 Install virtual environment support

```bash
sudo apt update
sudo apt install python3-full python3-venv
```

### 3.2 Create the virtual environment

```bash
cd ~/OpenROAD-flow-scripts/flow

python3 -m venv klayout_venv
```

### 3.3 Activate the environment

```bash
source klayout_venv/bin/activate
```

### 3.4 Install required Python packages

```bash
python -m pip install klayout pyyaml
```

The KLayout module was verified using:

```bash
python -c "import klayout.db; print('KLayout Python module installed successfully')"
```

PyYAML was verified using:

```bash
python -c "import yaml; print('PyYAML installed successfully')"
```

The virtual environment must remain activated when executing the finishing stage so that the flow can use the installed Python packages.

## 4. Execute the Finish Stage

The final implementation was executed using:

```bash
cd ~/OpenROAD-flow-scripts/flow

make DESIGN_CONFIG=./designs/sky130hd/alu8/config.mk finish
```

The finish target performs the following operations:

1. Density filling (`6_1_fill`).
2. Final reporting (`6_report`).
3. Parasitic extraction using the configured RCX rules.
4. Generation of final design files.
5. Merging of the design layout with the SKY130HD standard-cell GDS library.
6. Generation of the final GDSII output.

## 5. Parasitic Extraction Results

OpenROAD successfully read the SKY130HD extraction model:

```text
[INFO RCX-0431] Defined process_corner X with ext_model_index 0
[INFO RCX-0029] Defined extraction corner X

[INFO RCX-0435] Reading extraction model file
platforms/sky130hd/rcx_patterns.rules
```

The extraction process completed successfully.

### 5.1 Extraction Statistics

| Parameter | Result |
|---|---:|
| Signal nets extracted | 271 |
| Wires processed | 1474 |
| Wires extracted | 100% |
| RC segments | 1064 |
| Extracted capacitances | 1064 |
| Coupling capacitances | 1385 |

Important log messages:

```text
[INFO RCX-0442] 55% of 1474 wires extracted
[INFO RCX-0442] 100% of 1474 wires extracted

[INFO RCX-0045] Extract 271 nets,
1064 rsegs, 1064 caps, 1385 ccs

[INFO RCX-0443] 271 nets finished
```

The extracted parasitic information was written to:

```text
results/sky130hd/alu8/base/6_final.spef
```

## 6. Power Distribution and IR Drop Report

The final report also checked the power distribution network.

OpenROAD confirmed:

```text
[INFO PSM-0040] All shapes on net VDD are connected.
[INFO PSM-0040] All shapes on net VSS are connected.
```

### 6.1 IR Drop Results

| Parameter | VDD | VSS |
|---|---:|---:|
| Supply voltage | 1.80 V | 0.00 V |
| Worst-case voltage | 1.80 V | 0.0000778 V |
| Average IR drop | 0.0000116 V | 0.0000109 V |
| Worst-case IR drop | 0.0000462 V | 0.0000778 V |
| Percentage drop | 0.00% | 0.00% |

Both power and ground networks were reported as connected.

## 7. Final Design Area and Cell Statistics

The final report provided the following design area and cell statistics.

### 7.1 Design Area

| Parameter | Result |
|---|---:|
| Design area | 1779 µm² |
| Core utilization | 48% |

### 7.2 Cell Statistics

| Cell category | Count | Area (µm²) |
|---|---:|---:|
| Filler cells | 395 | 1964.38 |
| Tap cells | 48 | 60.06 |
| Clock buffers | 4 | 55.05 |
| Timing repair buffers | 31 | 120.12 |
| Inverters | 18 | 67.56 |
| Sequential cells | 10 | 251.49 |
| Multi-input combinational cells | 162 | 1224.92 |
| **Total** | **668** | **3743.59** |

Note: The reported design area and the summed standard-cell area represent different area metrics.

## 8. GDSII Generation

The final GDSII generation involved merging the design DEF with the SKY130HD standard-cell GDS library.

The following library was used:

```text
platforms/sky130hd/gds/sky130_fd_sc_hd.gds
```

The flow generated the merged GDSII file:

```text
6_1_merged.gds
```

The final GDSII file was copied to:

```text
6_final.gds
```

The merge log confirmed:

```text
[INFO] All LEF cells have matching GDS/OAS cells
[INFO] No orphan cells in the final layout
```

## 9. Final Generated Files

All final output files were successfully generated.

Location:

```text
results/sky130hd/alu8/base/
```

| File | Description |
|---|---|
| `6_final.gds` | Final GDSII layout |
| `6_final.def` | Final physical layout in DEF format |
| `6_final.odb` | Final OpenROAD database |
| `6_final.sdc` | Final timing constraints |
| `6_final.spef` | Extracted parasitic information |
| `6_final.v` | Final gate-level Verilog netlist |

## 10. Graphical Visualization

The final physical design can be inspected using KLayout and the OpenROAD GUI.

### 10.1 Viewing GDSII in KLayout

Open the final GDSII file using:

```bash
klayout results/sky130hd/alu8/base/6_final.gds
```

KLayout allows inspection of:

- Overall ALU8 layout.
- Standard-cell placement.
- Metal routing layers.
- Vias and interconnections.
- Individual layout layers.

### 10.2 Viewing the Final Database in OpenROAD GUI

Launch OpenROAD:

```bash
openroad -gui
```

In the OpenROAD Tcl console:

```tcl
read_liberty /home/ani/OpenROAD-flow-scripts/flow/platforms/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

read_db /home/ani/OpenROAD-flow-scripts/flow/results/sky130hd/alu8/base/6_final.odb

read_sdc /home/ani/OpenROAD-flow-scripts/flow/results/sky130hd/alu8/base/6_final.sdc

gui::fit
```

This provides graphical access to the final physical-design database.

### 10.3 Screenshots

#### Final GDSII Layout

![Final GDSII layout](screenshots/final_gds_layout.png)

#### Final Layout with Metal Layers

![Final GDSII metal layers](screenshots/final_gds_metal_layers.png)

#### Final OpenROAD Layout

![Final OpenROAD layout](screenshots/final_openroad_layout.png)

#### KLayout Visualization

![Final KLayout view](screenshots/final_klayout_view.png)

## 11. Conclusion

The finishing stage of the 8-bit registered ALU implementation was completed successfully using OpenROAD Flow Scripts and the SKY130HD platform.

Parasitic extraction was completed for all 271 signal nets, and the final SPEF file was generated. The final power-distribution checks confirmed VDD and VSS connectivity.

The final GDSII layout was successfully generated after merging the design with the SKY130HD standard-cell GDS library.

The generated GDSII file can be opened in KLayout for graphical inspection of the physical layout.

This completes the RTL-to-GDSII implementation flow for the ALU8 design.

**Note:** Final foundry signoff DRC, LVS and fabrication readiness are separate verification activities and are not claimed by this implementation.

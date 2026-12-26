# 03. Floorplanning

## 1. Introduction

Floorplanning is an important stage in the RTL-to-GDSII design flow. It establishes the physical layout region for the design and prepares the design database for subsequent placement and routing stages.

In this project, floorplanning was performed using OpenROAD Flow Scripts (ORFS) with the SKY130HD technology platform.

The floorplanning stage includes:
- Examination of the floorplan layout.
- Analysis of design area and utilization.
- Timing analysis.
- Power estimation.
- Power Distribution Network (PDN) generation and connectivity verification.

## 2. Technology and Design Configuration

| Parameter | Specification |
|---|---|
| Design | 8-bit Registered ALU |
| Design nickname | alu8 |
| Technology | SKY130HD |
| Physical design tool | OpenROAD |
| Flow | OpenROAD Flow Scripts |
| Clock period | 10 ns |
| Clock frequency | 100 MHz |
| Target core utilization | 40% |

The following configuration parameters were used:

```makefile
export DESIGN_NICKNAME = alu8
export DESIGN_NAME     = alu8
export PLATFORM        = sky130hd
export VERILOG_FILES = $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/alu8.v
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc
export CORE_UTILIZATION = 40
export PLACE_DENSITY_LB_ADDON = 0.20
```
## 3. Command Executed

```bash
cd ~/OpenROAD-flow-scripts/flow

make DESIGN_CONFIG=./designs/sky130hd/alu8/config.mk floorplan
```

## 4. Floorplanning Database

The floorplanning results are available in the following directory:

```text
results/sky130hd/alu8/base/
```

Important database files:

| File | Description |
|---|---|
| 2_1_floorplan.odb | Floorplan database |
| 2_2_floorplan_macro.odb | Database after macro placement stage |
| 2_3_floorplan_tapcell.odb | Database after tapcell insertion |
| 2_4_floorplan_pdn.odb | Database after PDN generation |
| 2_floorplan.odb | Floorplanning database used for inspection |
| 2_floorplan.sdc | Timing constraints associated with the floorplan |

The `2_floorplan.odb` database was loaded in the OpenROAD GUI for physical inspection.
```text
openroad -gui
```
```text
read_db results/sky130hd/alu8/base/2_floorplan.odb
```

### Floorplan Layout

![Floorplan Layout](screenshots/01_floorplan_layout.png)

**Explanation:**

The floorplan view provides a physical representation of the design. It allows inspection of the placement region and the physical arrangement of the design elements.

## 5. Design Area and Utilization Analysis

The following command was executed in the OpenROAD Tcl console:

```tcl
report_design_area
```

**Observed output:**

```text
Design area 1665 um^2 44% utilization.
```

### Result

| Parameter | Value |
|---|---:|
| Design area | 1665 µm² |
| Reported utilization | 44% |

### Explanation

The reported design area represents the area occupied by the design instances as reported by OpenROAD.

The utilization value indicates the proportion of the available placement region occupied by the design instances, according to the report.

The reported utilization of 44% is the result obtained from the inspected floorplan database. It is distinct from the 40% target core utilization specified in the configuration.

### Design Area Report

![Design Area](screenshots/02_floorplan_design_area.png)

## 6. Timing Analysis

The floorplanning timing report was examined from:

```text
reports/sky130hd/alu8/base/2_floorplan_final.rpt
```

### Important timing results

| Parameter | Result |
|---|---:|
| Clock period constraint | 10 ns |
| Minimum clock period | 4.46 ns |
| Maximum operating frequency (calculated) | 224.30 MHz |
| Worst slack | 5.54 ns |
| Total Negative Slack (TNS) | 0.00 ns |
| Critical path arrival time | 4.37 ns |

### Critical Path

The reported critical maximum path is from input `op[2]` to the `zero` register.

The reported arrival time is 4.37 ns, with a slack of 5.54 ns.

### Explanation

- **Clock period:** The design is constrained to operate with a 10 ns clock period, corresponding to 100 MHz.
- **Minimum clock period:** The reported minimum clock period is 4.46 ns.
- **Maximum frequency:** The corresponding frequency is approximately 224.30 MHz, calculated as the reciprocal of the minimum clock period.
- **Worst slack:** The positive slack of 5.54 ns indicates that the reported critical path meets the specified 10 ns timing constraint.
- **TNS:** A TNS of 0.00 ns indicates that no negative setup slack was reported in this timing analysis.
- **Critical path:** The path from `op[2]` to the `zero` register is the critical maximum-delay path identified in the report.

### Timing Report

**Detailed report:** [2_floorplan_final.rpt](reports/2_floorplan_final.rpt)

## 7. Power Analysis

The power estimation results are available in the floorplanning timing report.

### Reported power values

| Power component | Power |
|---|---:|
| Sequential | 44.8 µW |
| Combinational | 46.5 µW |
| Clock | 0 µW |
| Macro | 0 µW |
| Pad | 0 µW |
| **Total** | **91.4 µW** |

Additional reported values:

| Parameter | Power |
|---|---:|
| Internal power | 69.5 µW |
| Switching power | 21.9 µW |
| Leakage power | 0.000761 µW |

### Explanation

- **Sequential power:** Power consumed by sequential elements such as flip-flops.
- **Combinational power:** Power consumed by combinational logic gates.
- **Clock power:** The reported clock power is zero at this analysis stage.
- **Internal power:** Power associated with internal cell switching.
- **Switching power:** Power associated with charging and discharging net capacitances.
- **Leakage power:** Static power consumed due to leakage currents.

The total estimated power is 91.4 µW.

These values are floorplanning-stage estimates and should not be interpreted as post-routing or measured silicon power.

**Detailed report:** [2_floorplan_final.rpt](reports/2_floorplan_final.rpt)

## 8. Power Distribution Network (PDN) Analysis

The PDN was examined using the OpenROAD database after power distribution network generation.

The database used for this analysis was:

```text
results/sky130hd/alu8/base/2_4_floorplan_pdn.odb
```

### 8.1 Supply Net Identification

The following Tcl commands were executed:

```tcl
set block [ord::get_db_block]

foreach net [$block getNets] {
    set sig_type [$net getSigType]

    if {$sig_type == "POWER" || $sig_type == "GROUND"} {
        puts "Net: [$net getName]  Type: $sig_type"
    }
}
```

**Observed output:**

```text
Net: VDD  Type: POWER
Net: VSS  Type: GROUND
```

**Explanation:**

The OpenROAD database identifies VDD as the power supply net and VSS as the ground reference net.

### 8.2 Special-Wire Object and Box Analysis

The number of special-wire objects was examined using:

```tcl
set block [ord::get_db_block]

set vdd [$block findNet VDD]
set vss [$block findNet VSS]

puts "VDD special-wire count: [llength [$vdd getSWires]]"
puts "VSS special-wire count: [llength [$vss getSWires]]"
```

**Observed output:**

```text
VDD special-wire count: 1
VSS special-wire count: 1
```

The individual special-wire boxes were examined using:

```tcl
set swire [lindex [$vdd getSWires] 0]
set swig [$swire getWires]

puts "Number of wire segments: [llength $swig]"
```

For VDD, the observed result was:

```text
Number of wire segments: 129
```

For VSS, the following commands were executed:

```tcl
set vss_swire [lindex [$vss getSWires] 0]
set vss_boxes [$vss_swire getWires]

puts "VSS special-wire box count: [llength $vss_boxes]"
```

Observed result:

```text
VSS special-wire box count: 140
```

**Explanation:**

The OpenROAD database contains one special-wire object for each supply net. The objects contain multiple special-wire boxes (`dbSBox` objects), which represent geometric components of the power distribution network.

### 8.3 Metal Layer Identification

The metal layers used by VDD were extracted using:

```tcl
set layer_names {}

foreach box $swig {
    set layer [$box getTechLayer]

    if {$layer != "NULL"} {
        lappend layer_names [$layer getName]
    }
}

puts "VDD metal layers:"
puts [lsort -unique $layer_names]
```

Observed output:

```text
VDD metal layers:
met1 met2 met3 met4 met5
```

The corresponding VSS analysis was performed using:

```tcl
set vss_layers {}

foreach box $vss_boxes {
    set layer [$box getTechLayer]

    if {$layer != "NULL"} {
        lappend vss_layers [$layer getName]
    }
}

puts "VSS metal layers:"
puts [lsort -unique $vss_layers]
```

Observed output:

```text
VSS metal layers:
met1 met2 met3 met4 met5
```

**Explanation:**

Both VDD and VSS power distribution networks use all five SKY130HD routing metal layers: met1, met2, met3, met4 and met5.

### 8.4 PDN Connectivity Verification

The connectivity of the power distribution network was checked using:

```tcl
check_power_grid -net VDD -floorplanning
check_power_grid -net VSS -floorplanning
```

**Observed output:**

```text
[INFO PSM-0040] All shapes on net VDD are connected.
1

[INFO PSM-0040] All shapes on net VSS are connected.
1
```

**Explanation:**

OpenROAD reported that all shapes associated with both VDD and VSS are connected at the floorplanning stage. This verifies the connectivity of the generated power distribution network according to the floorplanning-stage check.

### 8.5 Consolidated PDN Results

| Parameter | VDD | VSS |
|---|---:|---:|
| Signal type | POWER | GROUND |
| Special-wire objects | 1 | 1 |
| Special-wire boxes | 129 | 140 |
| met1 | Yes | Yes |
| met2 | Yes | Yes |
| met3 | Yes | Yes |
| met4 | Yes | Yes |
| met5 | Yes | Yes |
| Connectivity | Passed | Passed |

```text
openroad -gui
```
```text
read_db results/sky130hd/alu8/base/2_4_floorplan_pdn.odb
```

### PDN Layout

![PDN Layout](screenshots/05_pdn_vdd_vss.png)

## 9. Floorplanning Summary

The floorplanning stage of the 8-bit registered ALU was examined using the OpenROAD physical design database and reports.

The following observations were obtained:

1. The floorplan database was successfully loaded and inspected.
2. The reported design area was 1665 µm², with 44% utilization.
3. The timing report indicated a worst slack of 5.54 ns and TNS of 0.00 ns against the 10 ns clock constraint.
4. The estimated power consumption reported at this stage was 91.4 µW.
5. The generated PDN contains VDD and VSS networks using all five routing metal layers.
6. OpenROAD reported that all shapes on both VDD and VSS nets are connected.

The floorplanning analysis provides the physical design foundation for proceeding to placement and subsequent implementation stages.

**Note:** Area, timing and power values documented here correspond to the inspected floorplanning-stage database and reports. They may change during placement, clock-tree synthesis and routing.

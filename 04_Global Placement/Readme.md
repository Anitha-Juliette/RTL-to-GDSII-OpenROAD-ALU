## 4. Global Placement Analysis

Global placement was performed as part of the OpenROAD placement stage to determine the approximate physical locations of standard cells while considering placement and timing objectives.

## Command Executed

```bash
cd ~/OpenROAD-flow-scripts/flow

make DESIGN_CONFIG=./designs/sky130hd/alu8/config.mk place
```
```text
openroad -gui
```
```text
read_db results/sky130hd/alu8/base/3_place.odb
```

**Report:** [3_global_place.rpt](reports/3_global_place.rpt)

### Global Placement

![Global Placement](screenshots/final_placement.png)

### 4.1 Timing Analysis

The following timing parameters were obtained from the global placement report.

| Parameter | Result |
|---|---:|
| Clock period constraint | 10 ns |
| Minimum clock period | 5.14 ns |
| Maximum frequency | 194.58 MHz |
| Worst slack | 4.86 ns |
| WNS | 0.00 ns |
| TNS | 0.00 ns |

**Explanation:**

The reported minimum clock period is 5.14 ns, corresponding to a maximum estimated frequency of 194.58 MHz. The specified clock period is 10 ns (100 MHz).

The positive worst slack of 4.86 ns indicates that the reported critical setup path meets the specified timing constraint. WNS and TNS are both reported as 0.00 ns, indicating no negative setup slack.

### 4.2 Critical Path Analysis

The critical maximum-delay path was identified as:

| Parameter | Result |
|---|---|
| Startpoint | op[1] |
| Endpoint | zero register |
| Data arrival time | 5.05 ns |
| Data required time | 9.91 ns |
| Slack | 4.86 ns |

The critical path passes through combinational logic elements, including logic gates, multiplexers and a full adder, before reaching the zero register.

The minimum-delay analysis also reported positive slack for the asynchronous reset removal check (1.96 ns) and the carry output path (2.36 ns).

### 4.3 Power Analysis

The estimated power breakdown obtained from the report is shown below.

| Power component | Estimated power |
|---|---:|
| Sequential | 45.9 µW |
| Combinational | 63.9 µW |
| Clock | 0 µW |
| Macro | 0 µW |
| Pad | 0 µW |
| **Total** | **110 µW** |

The combinational logic contributes approximately 58.2% of the total estimated power, while sequential logic contributes approximately 41.8%.

The total estimated power consists of 71.9 µW internal power, 37.9 µW switching power and approximately 0.000765 µW leakage power.

### 4.4 Observation

The global placement timing analysis indicates that the ALU meets the specified 10 ns clock constraint, with a worst slack of 4.86 ns and TNS of 0.00 ns.

The estimated power at this stage is 110 µW.

These values represent global placement-stage estimates and may change during subsequent physical design stages.

## 5. Detailed Placement Analysis

Detailed placement refines the positions of standard cells to ensure legal placement while satisfying placement constraints.

**Report:** [3_detailed_place.rpt](reports/3_detailed_place.rpt)

### 5.1 Timing Analysis

The following results were obtained from the detailed placement report.

| Parameter | Result |
|---|---:|
| Clock period constraint | 10 ns |
| Minimum clock period | 5.24 ns |
| Maximum frequency | 190.83 MHz |
| Worst slack | 4.76 ns |
| WNS | 0.00 ns |
| TNS | 0.00 ns |

The positive worst slack of 4.76 ns indicates that the critical setup path meets the specified 10 ns clock constraint. No negative setup slack is reported.

### 5.2 Critical Path Analysis

The critical maximum-delay path was identified as:

| Parameter | Result |
|---|---|
| Startpoint | op[1] |
| Endpoint | zero register |
| Data arrival time | 5.15 ns |
| Data required time | 9.90 ns |
| Slack | 4.76 ns |

The critical path passes through combinational logic elements, including NOR, NAND, multiplexer, inverter, full-adder and XNOR cells, before reaching the zero output register.

The minimum-delay analysis reported:
- Reset removal slack: 1.95 ns.
- Output minimum-delay slack: 2.36 ns.
- Reset recovery slack: 7.69 ns.

All these timing checks were reported as MET.

### 5.3 Design Rule and Electrical Checks

The following violation counts were obtained:

| Check | Violation count |
|---|---:|
| Maximum slew | 0 |
| Maximum fanout | 0 |
| Maximum capacitance | 0 |
| Setup | 0 |
| Hold | 0 |

The detailed placement report indicates that no violations were detected for these checks.

### 5.4 Register-to-Register Path Analysis

The report returned:

```text
report_checks -path_delay max reg to reg
No paths found.

report_checks -path_delay min reg to reg
No paths found.
```

No register-to-register paths were identified by these report queries. The critical maximum-delay path reported is from the input `op[1]` to the `zero` register.

### 5.5 Power Analysis

The estimated power breakdown is:

| Power component | Estimated power |
|---|---:|
| Sequential | 45.9 µW |
| Combinational | 63.4 µW |
| Clock | 0 µW |
| Macro | 0 µW |
| Pad | 0 µW |
| **Total** | **109 µW** |

The total estimated power consists of approximately 71.9 µW internal power, 37.3 µW switching power and 0.000765 µW leakage power.

Combinational logic contributes approximately 58% of the total estimated power, while sequential logic contributes approximately 42%.

### 5.6 Comparison with Global Placement

| Parameter | Global Placement | Detailed Placement |
|---|---:|---:|
| Minimum clock period | 5.14 ns | 5.24 ns |
| Maximum frequency | 194.58 MHz | 190.83 MHz |
| Worst slack | 4.86 ns | 4.76 ns |
| TNS | 0.00 ns | 0.00 ns |
| Estimated power | 110 µW | 109 µW |

The worst slack decreased slightly from 4.86 ns to 4.76 ns, while the estimated power decreased from 110 µW to 109 µW.

The detailed placement results continue to satisfy the specified 10 ns clock constraint, with zero reported setup and hold violations.

### 5.7 Observation

The detailed placement analysis indicates that the standard-cell placement satisfies the reported timing and electrical checks. The design has a positive worst slack of 4.76 ns, zero TNS and no reported setup, hold, maximum slew, maximum fanout or maximum capacitance violations.

The estimated power consumption at this stage is 109 µW.

These values represent detailed-placement-stage results and may change during subsequent physical design stages.

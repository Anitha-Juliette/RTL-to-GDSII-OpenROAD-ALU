# 07 – Detailed Routing

## 1. Overview

Detailed Routing is the physical-design stage in which the global routing guides are converted into actual metal interconnections and vias. It connects the standard-cell pins and signal nets using the available routing layers while checking and repairing design-rule violations.

OpenROAD uses TritonRoute for detailed routing. Its operations include track assignment, initial routing, search and repair, and design-rule checking.

In this project, detailed routing was performed on the 8-bit registered ALU design using the SKY130HD platform.

## 2. Execution

The detailed routing stage was executed using the OpenROAD Flow Scripts `route` target.

**Command:**

```bash
cd ~/OpenROAD-flow-scripts/flow

make DESIGN_CONFIG=./designs/sky130hd/alu8/config.mk route
```

The `route` target executes the following sequence:

1. Detailed routing (`5_2_route`)
2. Filler-cell insertion (`5_3_fillcell`)
3. Creation of the final routed database (`5_route`)

## 3. Detailed Routing Process

The detailed router used the global-routing database generated in the previous stage:

```text
5_1_grt.odb
```

The router performed track assignment, initial routing, and iterative search-and-repair operations.

During the initial routing iterations, temporary design-rule violations were detected. The router progressively repaired these violations.

The final detailed-routing log reported:

```text
[INFO DRT-0199] Number of violations = 0.
[INFO DRT-0198] Complete detail routing.
```

Thus, the detailed router completed with **zero final router-reported violations**.

## 4. Detailed Routing Results

### 4.1 Routing Statistics

| Parameter | Result |
|---|---:|
| Total signal wirelength | 3493 µm |
| Total vias | 1428 |
| Total routing guides | 1627 |
| Signal nets | 271 |
| Components | 273 |
| Terminals | 33 |
| Detailed-routing runtime | 28.49 seconds |
| Peak memory usage | Approximately 446.66 MB |
| Final detailed-router violations | 0 |

### 4.2 Wirelength Distribution

The detailed router generated the following wirelength distribution across the routing layers.

| Routing layer | Wirelength |
|---|---:|
| li1 | 0 µm |
| met1 | 1827 µm |
| met2 | 1501 µm |
| met3 | 144 µm |
| met4 | 19 µm |
| met5 | 0 µm |
| **Total** | **3493 µm** |

### 4.3 Via Distribution

The router reported 1428 vias.

| Via transition category | Count |
|---|---:|
| li1 | 762 |
| met1 | 627 |
| met2 | 36 |
| met3 | 3 |
| met4 | 0 |
| **Total** | **1428** |

### 4.4 Antenna Checks

The routing log reported:

```text
[INFO GRT-0012] Found 0 antenna violations.
[INFO ANT-0002] Found 0 net violations.
[INFO ANT-0001] Found 0 pin violations.
```

No antenna violations were reported.

### 4.5 Design Area

| Parameter | Result |
|---|---:|
| Design area | 1779 µm² |
| Core utilization | 48% |

## 5. Filler-Cell Insertion

After detailed routing, the flow executed filler-cell insertion.

Filler cells occupy the remaining gaps between standard cells and maintain continuity of the power and ground rails. They do not implement logical functionality.

The flow used the SKY130HD filler-cell masters:

```text
sky130_fd_sc_hd__fill_1
sky130_fd_sc_hd__fill_2
...
sky130_fd_sc_hd__fill_8
```

The log confirmed that **395 filler-cell instances** were inserted.

## 6. Generated Database Files

Three important database files were generated during this stage.

| File | Description |
|---|---|
| `5_2_route.odb` | Database after detailed routing, containing the routed signal interconnections and vias. |
| `5_3_fillcell.odb` | Database after insertion of 395 filler-cell instances. |
| `5_route.odb` | Final routed database, copied from `5_3_fillcell.odb`. |

The corresponding SDC files were also generated:

```text
5_2_route.sdc
5_3_fillcell.sdc
5_route.sdc
```

The final routed database is used as the output of the routing stage and as the input to subsequent physical-design stages.

## 7. Design Rule Check Report

The detailed router completed with zero final router-reported violations.

The generated report was:

```text
reports/sky130hd/alu8/base/5_route_drc.rpt
```
-[Final routed design](reports/5_route_drc.rpt)

The report file was empty (zero lines), consistent with the router's final zero-violation result.

## 8. Screenshots

The following screenshots illustrate the routed design.

### Detailed Routing – Metal Layers

![Detailed routing metal layers](screenshots/detailed_route_metal_layers.png)

This view illustrates the metal interconnections and vias created during detailed routing.

### Final Routed Design

![Final routed ALU8 design](screenshots/final_routed_design.png)

This view shows the final routed design after filler-cell insertion.

## 9. Conclusion

Detailed routing of the 8-bit registered ALU was completed successfully using OpenROAD Flow Scripts and the SKY130HD platform.

The router generated 3493 µm of signal wirelength and 1428 vias, with zero final router-reported design-rule violations. Antenna checks also reported zero violations.

Following detailed routing, 395 filler-cell instances were inserted, and the final routed database `5_route.odb` was generated.

The design is now ready for the subsequent physical-design finishing stages.

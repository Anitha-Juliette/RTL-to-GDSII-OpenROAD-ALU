# RTL-to-GDSII-OpenROAD-ALU

RTL-to-GDSII implementation of a simple ALU using OpenROAD Flow Scripts.

## Project structure

```text
RTL-to-GDSII-OpenROAD-ALU/
├── README.md
├── ## 01_Simulation/
│   ├── README.md
│   ├── testbench/
│   └── screenshots/
├── ## 02_Synthesis/
│   ├── README.md
│   ├── reports/
│   └── screenshots/
├── ## 03_Floorplanning/
│   ├── README.md
│   ├── reports/
│   └── screenshots/
├── ## 04_Global_Placement/
│   ├── README.md
│   ├── reports/
│   └── screenshots/
├── ## 05_Detailed_Placement/
│   ├── README.md
│   ├── reports/
├── ## 06_Clock_Tree_Synthesis/
├── README.md
│   ├── reports/
│   └── screenshots/
│   └── GUI Guide-Clock Tree Inspection in OpenROAD.md
├── ## 07_Global_Routing/
├── README.md
├── reports/
│   └── 5_global_route.rpt
└── screenshots/
    ├── global_route_layout.png
    ├── global_route_guides.png
    └── global_route_clock_network.png
├── ## 08_Detailed_Routing/
├── README.md
├── reports/
│   └── 5_route_drc.rpt
└── screenshots/
    ├── detailed_route_metal_layers.png
    └── final_routed_design.png
├── ## 09_GDSII_Generation/
├── README.md
├── reports/
│   └── finish_report.log
├── screenshots/
│   ├── final_gds_layout.png
│   ├── final_gds_metal_layers.png
│   ├── final_openroad_layout.png
│   └── final_klayout_view.png
└── outputs/
    ├── 6_final.gds
    ├── 6_final.def
    ├── 6_final.odb
    ├── 6_final.sdc
    ├── 6_final.spef
    └── 6_final.v
├── RTL/
├── Constraints/
└── Scripts/
```

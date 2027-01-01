# Clock Tree Synthesis (CTS)

## 1. Objective

Clock Tree Synthesis (CTS) is performed to distribute the clock signal from the clock source to all sequential elements in the design. Clock buffers are inserted to improve clock signal distribution and control clock latency and skew.

CTS was performed using the OpenROAD flow for the 8-bit registered ALU design targeting the SKY130HD standard-cell library.

## Command Executed

```bash
cd ~/OpenROAD-flow-scripts/flow

make DESIGN_CONFIG=./designs/sky130hd/alu8/config.mk cts
```
```text
openroad -gui
```
```text
read_db results/sky130hd/alu8/base/4_cts.odb
```


## 2. Clock Tree Structure

The Clock Tree Viewer was used to inspect the clock network after CTS.

The resulting clock tree consists of:

- **Root clock buffer:** `clkbuf_0_clk`
- **Branch clock buffer 1:** `clkbuf_1_0__f_clk`
- **Branch clock buffer 2:** `clkbuf_1_1__f_clk`
- **Total clock buffers:** 3
- **Clock-net segments:** 4
- **Sequential clock sinks:** 10

### Clock Distribution

The clock distribution was verified by inspecting the connectivity of the clock nets in the OpenROAD database.

| Clock net | Connected elements |
|---|---|
| `clk` | Clock input and root buffer |
| `clknet_0_clk` | Root buffer output and two branch buffers |
| `clknet_1_0__leaf_clk` | Four output registers and one clock-load instance |
| `clknet_1_1__leaf_clk` | Four output registers, carry register and zero register |

The complete clock network was highlighted in the physical layout using the four clock-net segments.

## 3. Timing Analysis

The post-CTS timing results obtained from `4_cts_final.rpt` are:

| Parameter | Result |
|---|---:|
| Clock period | 10 ns |
| Worst Negative Slack (WNS) | 0.00 ns |
| Total Negative Slack (TNS) | 0.00 ns |
| Worst slack | 4.99 ns |
| Minimum clock period | 5.01 ns |
| Maximum operating frequency (Fmax) | 199.64 MHz |
| Maximum clock latency reported | 0.2334 ns |
| Minimum clock latency reported | 0.2346 ns |

**Critical setup path:** `op[1]` input to the `zero` register.

- Data arrival time: 5.15 ns
- Required time: 10.14 ns
- Slack: 4.99 ns

The reported clock-skew analysis indicated that no launch/capture paths were found. Hence, no numerical clock-skew value is reported here.

## 4. Minimum Delay Analysis

The minimum-delay checks reported positive slack values.

| Path | Slack |
|---|---:|
| `a[7]` input to `carry` register | 2.18 ns |
| `rst_n` to `y[3]` register (removal) | 1.71 ns |

## 5. Power Analysis

The estimated power distribution after CTS is:

| Power component | Power | Percentage |
|---|---:|---:|
| Sequential | 45.3 µW | 28.6% |
| Combinational | 64.0 µW | 40.4% |
| Clock | 49.2 µW | 31.1% |
| **Total** | **158 µW** | **100% approximately** |

The clock network contributes approximately 31.1% of the estimated total power.

## 6. Physical and Electrical Verification

The CTS report indicated zero violations for the following checks:

- Maximum slew
- Maximum fanout
- Maximum capacitance
- Setup
- Hold

The Clock Tree Viewer was used to identify the three inserted clock buffers and inspect their corresponding physical locations.

The four clock-net segments were highlighted in the physical layout. Their connectivity to all ten sequential clock sinks was verified using OpenDB Tcl commands.

## 7. Observation

CTS successfully inserted three clock buffers to distribute the clock to the ten sequential elements of the ALU. The clock-tree structure and physical connectivity were verified using the OpenROAD Clock Tree Viewer and database inspection.

The post-CTS timing report shows positive worst slack of 4.99 ns, with zero setup, hold and electrical violations.

## 8. Generated Files

### Reports

- [4_cts_final.rpt](reports/4_cts_final.rpt)

### Screenshots

![Complete Clock Network](screenshots/cts_complete_clock_network.png)

### OpenROAD Results

- `4_1_cts.odb`
- `4_cts.odb`
- `4_cts.sdc`

The ODB files contain the physical design database at the respective CTS stages, while the SDC file contains the timing constraints.

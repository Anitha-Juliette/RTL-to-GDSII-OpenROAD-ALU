## 1. Load the CTS database
Open OpenROAD GUI and enter the following commands in the Tcl console (>>>).
Load the SKY130HD Liberty file:
```bash
read_liberty /home/ani/OpenROAD-flow-scripts/flow/platforms/sky130hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
```
Load the CTS database:
```bash
read_db /home/ani/OpenROAD-flow-scripts/flow/results/sky130hd/alu8/base/4_cts.odb
```
Load timing constraints:
```bash
read_sdc /home/ani/OpenROAD-flow-scripts/flow/results/sky130hd/alu8/base/4_cts.sdc
```
## 2. Open the Clock Tree Viewer
1. Go to the OpenROAD GUI menu.
2. Open Windows → Clock Tree Viewer .
3. Select the clock clk.
4. Click Update.

## 3. Highlight individual clock buffers
In the Clock Tree Viewer:
1. Select clkbuf_0_clk.
2. Observe its corresponding physical location in the layout.
3. Select clkbuf_1_0__f_clk.
4. Observe its physical location.
5. Select clkbuf_1_1__f_clk.
6. Observe its physical location.

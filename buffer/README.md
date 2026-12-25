# Buffer

CMOS buffer (two inverters) in SKY130: schematic, layout, LVS and post-layout simulation.

## Folders
- `xschem/`: schematics, symbols and testbenches
- `layout/`: Magic layout files
- `netlist/`: netlist extracted from the layout
- `lvs/`: Netgen report and setup

## Results
- LVS: circuits match uniquely
- Pre-layout testbench: `xschem/tb_buffer.sch`
- Post-layout testbench: `xschem/tb_pl_buffer.sch`

## Requirements
xschem, ngspice, Magic, Netgen and the SKY130 PDK

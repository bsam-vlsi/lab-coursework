
#!/bin/bash

echo "================================"
echo " Verilator Compilation"
echo "================================"

verilator --binary -j 0 -Wall \
sync2_stage.v sync3_stage.v sync_tb.v \
--top-module sync_tb \
--timing \
--CFLAGS "-std=c++20" \
--trace || { echo "Verilator compilation failed"; exit 1; }

echo "================================"
echo " Running Simulation"
echo "================================"

cd obj_dir || { echo "obj_dir not found"; exit 1; }

./Vsync_tb || { echo "Simulator failed"; exit 1; }

echo "================================"
echo " Opening GTKWave"
echo "================================"

cd ..

gtkwave obj_dir/dump.vcd || { echo "GTKWave failed"; exit 1; }

echo "================================"
echo " Simulation Completed"
echo "================================"


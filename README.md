# Digital design in VHDL

These lab projects move from arithmetic circuits to image processing. For a first look, start with the debayering filter. It reconstructs colour information from a sensor mosaic.

## Follow the image processing example

1. Read the [filter](project6/debayering_filter.vhd) alongside its [testbench](project6/debayering_filter_tb.vhd). Check how the input samples are timed and when the output becomes valid.
2. Open the [top-level design](project7/debayering/top_module.vhd) to see how the hardware is connected.
3. Compare it with the [C implementation](project7/software/debayering_sw.c) to see how the same task is expressed in software.

## Earlier designs

| Topic | Files |
|---|---|
| Arithmetic | [Adders](project2/) and [pipelined arithmetic](project3/full_adder4_pipeline/) |
| Signal processing and memory | [FIR, multiply–accumulate and memory blocks](project4/) |
| Hardware interface | [AXI design](project5/axi.vhd) and [C test code](project5/testbench.c) |

Each directory corresponds to a separate lab. Select the design and its matching testbench together when setting up a simulation.

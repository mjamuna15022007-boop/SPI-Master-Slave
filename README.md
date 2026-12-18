# SPI Master-Slave Communication Using Verilog

## Project Description
This project implements SPI (Serial Peripheral Interface) communication using Verilog HDL.

The project consists of an SPI Master module, SPI Slave module, and a Testbench to verify data transmission.

## Modules

1. **SPI Master (`spi_master.v`)**
   - Generates SPI clock.
   - Controls Chip Select.
   - Transmits 8-bit serial data through MOSI.

2. **SPI Slave (`spi_slave.v`)**
   - Receives serial data through MOSI.
   - Stores received 8-bit data.

3. **Testbench (`spi_tb.v`)**
   - Connects Master and Slave.
   - Generates clock and reset.
   - Verifies data transmission.

## Simulation Tool
- Xilinx Vivado
- Verilog HDL

## Simulation Result

**Input Data:** 10101010

**Output Data:** 10101010

**Result:** PASS - SPI Data Transfer Successful.

## Conclusion
The SPI Master-Slave communication was successfully simulated using Verilog HDL. The received data matched the transmitted data.
## Simulation Waveform

![SPI Simulation Waveform](spi_waveform.png)

# VSDFPGA Task 1 – VSDSquadron FPGA Mini

## Objective
The objective of this task is to understand a basic Verilog design, map FPGA pins using a PCF file, and integrate the design with the VSDSquadron FPGA Mini board.

---

## Verilog Code Explanation

### Module Purpose
The Verilog module controls the onboard RGB LED using the FPGA’s internal oscillator. It generates a clock internally and uses a counter to produce blinking patterns on the LED.

### Input and Output Ports
- **led_red, led_blue, led_green (output):** Control the RGB LED colors
- **hw_clk (input):** Hardware clock input (not used since internal oscillator is used)
- **testwire (output):** Test signal for debugging

### Internal Oscillator
The design uses the `SB_HFOSC` module, which is the internal high-frequency oscillator of the FPGA. This eliminates the need for an external clock source.

### Counter Logic
A 32-bit counter increments on every rising edge of the internal clock. Different bits of the counter toggle at different speeds.

### RGB LED Driver
The `SB_RGBA_DRV` module drives the onboard RGB LED. Selected counter bits are used as PWM signals to create different blinking rates for red, green, and blue LEDs.

---

## PCF Pin Mapping

| Signal | Pin Number | Description |
|------|-----------|------------|
| led_red | 39 | Red LED |
| led_blue | 40 | Blue LED |
| led_green | 41 | Green LED |
| hw_clk | 20 | Hardware clock input |
| testwire | 17 | Test output |

---

## Board Integration Steps
1. Connected the VSDSquadron FPGA Mini to the computer using a USB-C cable.
2. Installed the required FPGA toolchain as per the datasheet.
3. Used the provided Makefile to build and flash the design onto the FPGA.
4. Verified the design by observing the blinking RGB LED.

---

## Observations
The RGB LED on the FPGA board blinks in different colors at varying rates, confirming successful programming.

---

## Challenges Faced
Understanding FPGA pin mapping and internal oscillator usage. These were resolved by referring to the datasheet and Verilog documentation.

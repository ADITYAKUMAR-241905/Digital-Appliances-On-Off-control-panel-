Digital Appliances ON/OFF Control Panel

Project Overview

The Digital Appliances ON/OFF Control Panel is an FPGA-based project designed using Verilog HDL.

It allows users to control four digital appliance indicators using four switches. Each switch independently controls one LED, while an onboard LED indicates whether any switch is active.

Objectives

- To design a digital control panel using Verilog HDL.
- To control four LED outputs using four switches.
- To understand basic digital logic and FPGA implementation.
- To verify the design through simulation.

Hardware and Software

- FPGA Development Board: Vichark Strike Lite
- Hardware Description Language: Verilog HDL
- FPGA Design Software: As used for the project
- Simulation: Verilog simulator

Project Structure

- "Verilog/" – Main Verilog source code.
- "Simulation/" – Testbench and simulation documentation.
- "Constraints/" – FPGA pin constraint documentation.
- "Diagrams/" – Project diagrams.
- "Project_Files/" – FPGA project files.

Working Principle

Four switches are used as inputs. Each switch controls its corresponding LED output.

The onboard LED glows when at least one switch input is active.

Simulation

The testbench checks all 16 possible combinations of the four switch inputs.

Future Scope

- Control additional appliances.
- Add remote control functionality.
- Integrate IoT-based monitoring.

Author

ADITYAKUMAR-241905

License

This project is licensed under the MIT License.

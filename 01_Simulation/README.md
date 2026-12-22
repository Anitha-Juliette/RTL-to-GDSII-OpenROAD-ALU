# 01. Functional Simulation

## 1. Introduction

Functional simulation is performed to verify the logical correctness of the 8-bit Arithmetic Logic Unit (ALU) before proceeding with the synthesis and physical design stages.

The ALU is designed to perform eight arithmetic and logical operations and generate zero and carry status flags.

## 2. Design Specifications

| Parameter | Specification |
|---|---|
| Design Name | alu8 |
| Design Type | 8-bit Arithmetic Logic Unit |
| RTL Language | Verilog |
| Number of Operations | 8 |
| Status Flags | Zero and Carry |
| Clock Period | 10 ns |

## 3. Verification Environment

The functional verification is performed using a Verilog testbench.

The testbench applies input combinations to the ALU and checks the corresponding outputs against the expected results.

## 4. Testbench Verification

The following aspects are considered:

- Verification of all eight ALU operations.
- Verification of arithmetic operations.
- Verification of logical operations.
- Zero flag verification.
- Carry flag verification.
- Reset functionality.
- Clocked operation of the registered ALU.

## 5. Simulation Results

The simulation results, waveform screenshots and verification logs will be documented in this section.

## 6. Conclusion

Functional simulation is used to establish the logical correctness of the ALU RTL before proceeding to synthesis.

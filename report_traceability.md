# Notes mapping this repository to the supplied report

The supplied report is titled **VLSI Implementation of SEC Codes** (June 2025).

| Repository item | Report location |
|---|---|
| Hamming (7,4) overview and bit positions | Printed page 14 |
| Encoder parity equations and codeword ordering | Printed pages 19 and 21 |
| Encoder Verilog listing | Printed page 21 |
| Decoder syndrome description | Printed page 22 |
| Decoder Verilog listing | Printed page 23 |
| Error-correction block diagram | Printed page 24 |
| Simulation screenshots | Printed pages 25–33 |
| Discussion of correction capability and trade-offs | Printed pages 34–36 |
| Conclusion and future scope | Printed pages 38–39 |

## Corrections and qualifications made for this repository

1. The report's main abstract, encoder RTL, and decoder RTL describe Hamming (7,4):
   four data bits, three parity bits, seven total bits. Some paragraphs instead say
   `(7,3)` and describe four parity bits. Those statements conflict with the RTL and
   are not used as the implementation specification here.
2. The decoder listing in the report contains an incomplete assignment line. This
   repository supplies a complete, synthesizable Verilog-2001 decoder using the
   same parity-check equations and codeword ordering.
3. The report discusses single-error correction. This repository does not claim
   reliable double-error detection or correction; standard Hamming (7,4) is SEC.
4. The report refers to Xilinx tools and a Virtex-7 target, but the supplied PDF does
   not include a complete original tool project, exact device part number, constraints,
   or machine-readable synthesis reports. No numerical area, delay, power, or FPGA
   board-deployment claims are made here.
5. The testbench in this repository is a reproducible exhaustive RTL check added for
   this public repository. Its test count and results must not be represented as results
   from the original report unless the test is actually run.

Please confirm contributor permissions and credits before making the repository public.

# Hamming (7,4) Single-Error-Correction (SEC) Codec

A Verilog implementation of a **Hamming (7,4) encoder and decoder**. The encoder adds
three even-parity bits to four data bits. The decoder calculates a three-bit syndrome,
identifies a single erroneous bit, flips that bit, and recovers the original four data bits.

> **Project basis:** This repository is organized from the supplied project report,
> *VLSI Implementation of SEC Codes* (June 2025). The report contains some inconsistent
> references to `(7,3)` and four parity bits. The RTL here follows the standard Hamming
> **(7,4)** implementation shown in the report's encoder/decoder code sections (printed
> pages 21–23): 4 data bits + 3 parity bits = 7 codeword bits.

## Features

- Combinational Hamming (7,4) encoder.
- Combinational syndrome-based decoder.
- Correction of any one flipped bit in a 7-bit codeword.
- `error_detected` flag indicates a non-zero syndrome.
- Self-checking testbench covering all 16 data values, error-free operation, and all
  seven possible single-bit error positions (112 single-bit-error cases).

## Repository layout

```text
.
├── README.md
├── Makefile
├── .gitignore
├── src/
│   ├── hamming_encoder_7_4.v
│   └── hamming_decoder_7_4.v
├── tb/
│   └── tb_hamming_7_4.v
└── docs/
    ├── architecture.md
    └── report_traceability.md
```

## Hamming (7,4) code format

The codeword is arranged in standard Hamming positions:

| Hamming position | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Bit | P1 | P2 | D0 | P4 | D1 | D2 | D3 |

The RTL vector is ordered as `codeword[6:0]`, so:

```text
codeword[6:0] = {P1, P2, D0, P4, D1, D2, D3}
```

Even-parity equations:

```text
P1 = D0 ^ D1 ^ D3
P2 = D0 ^ D2 ^ D3
P4 = D1 ^ D2 ^ D3
```

The decoder calculates:

```text
S1 = codeword[6] ^ codeword[4] ^ codeword[2] ^ codeword[0]
S2 = codeword[5] ^ codeword[4] ^ codeword[1] ^ codeword[0]
S4 = codeword[3] ^ codeword[2] ^ codeword[1] ^ codeword[0]

syndrome = {S4, S2, S1}
```

A zero syndrome means no error was detected. A non-zero syndrome from `1` to `7`
identifies the Hamming bit position to flip.

## Tools

The RTL is standard Verilog-2001. You can use:

- Icarus Verilog + GTKWave (simple open-source simulation flow), or
- Xilinx Vivado / Xilinx ISE (depending on the installed version and target device).

The original report mentions Xilinx tools and a Virtex-7 target. The exact tool version,
part number, constraints, and original project database are not fully specified in the
report, so this repository does not claim to reproduce the original synthesis reports.

## Run the testbench with Icarus Verilog

From the repository root:

```bash
iverilog -g2005 -o build/sec_tb \
  src/hamming_encoder_7_4.v \
  src/hamming_decoder_7_4.v \
  tb/tb_hamming_7_4.v

vvp build/sec_tb
```

Expected final message:

```text
PASS: 16 data words, 16 error-free checks, and 112 single-bit error checks.
```

Or, if GNU Make is installed:

```bash
make test
```

## Module interfaces

### Encoder

```verilog
module hamming_encoder_7_4 (
    input  wire [3:0] data_in,
    output wire [6:0] code_out
);
```

### Decoder

```verilog
module hamming_decoder_7_4 (
    input  wire [6:0] code_in,
    output wire [3:0] data_out,
    output wire       error_detected
);
```

`error_detected` means the syndrome is non-zero. It does **not** mean the decoder can
reliably distinguish a single-bit error from a multiple-bit error.

## Error-correction limitation

Hamming (7,4) is a **single-error-correcting (SEC)** code. It corrects one flipped bit.
It is not a SEC-DED code. With two flipped bits, the syndrome can point to a third
position and the basic SEC decoder can miscorrect the received word. Do not describe
this design as reliably detecting or correcting double-bit errors.

## Verification scope

The supplied testbench exhaustively checks:
1. All 16 possible four-bit input words with no injected error.
2. Each of the seven codeword bit positions flipped individually for every input word.

This is RTL simulation verification. It is not a substitute for FPGA board testing,
post-synthesis timing analysis, or power measurement.

## Attribution

This is a group-project subject in the supplied report. Before publishing, confirm that
all project contributors agree to the public upload and add/retain the appropriate
contributor credits. Do not present group work or code written by another team member
as an individual implementation.

## Reference

R. W. Hamming, “Error detecting and error correcting codes,” *The Bell System Technical
Journal*, vol. 29, no. 2, pp. 147–160, Apr. 1950, doi: 10.1002/j.1538-7305.1950.tb00463.x.

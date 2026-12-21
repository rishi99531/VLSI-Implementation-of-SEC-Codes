# Architecture and operation

## 1. Encoder

The encoder accepts a four-bit data word `D3 D2 D1 D0` and generates three even-parity
bits. The transmitted seven-bit codeword is:

```text
[P1 P2 D0 P4 D1 D2 D3]
```

The parity equations are:

```text
P1 = D0 XOR D1 XOR D3
P2 = D0 XOR D2 XOR D3
P4 = D1 XOR D2 XOR D3
```

## 2. Decoder

The decoder receives a seven-bit codeword and recomputes three parity checks:

```text
S1 = P1 XOR D0_received XOR D1_received XOR D3_received
S2 = P2 XOR D0_received XOR D2_received XOR D3_received
S4 = P4 XOR D1_received XOR D2_received XOR D3_received
```

The syndrome is `{S4,S2,S1}`.

- `000`: no error indicated.
- `001` through `111`: bit position 1 through 7 is indicated as erroneous.

For a non-zero syndrome, the decoder flips the corresponding bit and extracts the
four data bits from positions 3, 5, 6, and 7.

## 3. Scope and limitations

The circuit corrects any one-bit error in a seven-bit codeword. A basic Hamming (7,4)
code does not provide reliable double-error detection. SEC-DED requires an additional
overall parity bit and corresponding decoder logic.

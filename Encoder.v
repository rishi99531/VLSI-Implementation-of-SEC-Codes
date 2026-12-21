`timescale 1ns/1ps

// Standard Hamming (7,4) encoder with even parity.
// Codeword positions: [P1, P2, D0, P4, D1, D2, D3].
module hamming_encoder_7_4 (
    input  wire [3:0] data_in,
    output wire [6:0] code_out
);

    wire p1;
    wire p2;
    wire p4;

    assign p1 = data_in[0] ^ data_in[1] ^ data_in[3];
    assign p2 = data_in[0] ^ data_in[2] ^ data_in[3];
    assign p4 = data_in[1] ^ data_in[2] ^ data_in[3];

    assign code_out = {
        p1,
        p2,
        data_in[0],
        p4,
        data_in[1],
        data_in[2],
        data_in[3]
    };

endmodule

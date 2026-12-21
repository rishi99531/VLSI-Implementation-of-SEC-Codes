`timescale 1ns/1ps

// Standard Hamming (7,4) SEC decoder with even parity.
// A non-zero syndrome identifies the 1-based Hamming position to correct.
module hamming_decoder_7_4 (
    input  wire [6:0] code_in,
    output wire [3:0] data_out,
    output wire       error_detected
);

    wire s1;
    wire s2;
    wire s4;
    wire [2:0] syndrome;

    reg [6:0] corrected_codeword;

    // Parity checks for Hamming positions 1,3,5,7;
    // 2,3,6,7; and 4,5,6,7, respectively.
    assign s1 = code_in[6] ^ code_in[4] ^ code_in[2] ^ code_in[0];
    assign s2 = code_in[5] ^ code_in[4] ^ code_in[1] ^ code_in[0];
    assign s4 = code_in[3] ^ code_in[2] ^ code_in[1] ^ code_in[0];

    assign syndrome      = {s4, s2, s1};
    assign error_detected = (syndrome != 3'b000);

    // Correct one bit when the syndrome is in the range 1..7.
    // Hamming position 1 maps to code_in[6], position 7 to code_in[0].
    always @(*) begin
        corrected_codeword = code_in;
        if (syndrome != 3'b000) begin
            corrected_codeword[7 - syndrome] =
                ~corrected_codeword[7 - syndrome];
        end
    end

    // Recover data bits from Hamming positions 3,5,6,7.
    assign data_out = {
        corrected_codeword[0],
        corrected_codeword[1],
        corrected_codeword[2],
        corrected_codeword[4]
    };

endmodule

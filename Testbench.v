`timescale 1ns/1ps

module tb_hamming_7_4;

    reg  [3:0] data_in;
    wire [6:0] encoded_codeword;

    reg  [6:0] received_codeword;
    wire [3:0] decoded_data;
    wire       error_detected;

    integer data_value;
    integer bit_position;
    integer clean_checks;
    integer single_error_checks;

    reg [6:0] error_mask;

    hamming_encoder_7_4 dut_encoder (
        .data_in  (data_in),
        .code_out (encoded_codeword)
    );

    hamming_decoder_7_4 dut_decoder (
        .code_in        (received_codeword),
        .data_out       (decoded_data),
        .error_detected (error_detected)
    );

    initial begin
        data_in             = 4'b0000;
        received_codeword  = 7'b0000000;
        clean_checks        = 0;
        single_error_checks = 0;
        error_mask          = 7'b0000000;

        // Check all 16 data words with no injected error.
        for (data_value = 0; data_value < 16; data_value = data_value + 1) begin
            data_in = data_value[3:0];
            #1;
            received_codeword = encoded_codeword;
            #1;

            if (decoded_data !== data_in) begin
                $display("FAIL: clean decode data=%b decoded=%b",
                         data_in, decoded_data);
                $fatal(1);
            end

            if (error_detected !== 1'b0) begin
                $display("FAIL: non-zero error flag for clean codeword %b",
                         received_codeword);
                $fatal(1);
            end

            clean_checks = clean_checks + 1;

            // Flip each of the seven transmitted bits, one at a time.
            for (bit_position = 0; bit_position < 7;
                 bit_position = bit_position + 1) begin

                error_mask = 7'b0000001 << bit_position;
                received_codeword = encoded_codeword ^ error_mask;
                #1;

                if (error_detected !== 1'b1) begin
                    $display("FAIL: error not flagged. data=%b bit=%0d",
                             data_in, bit_position);
                    $fatal(1);
                end

                if (decoded_data !== data_in) begin
                    $display("FAIL: correction mismatch. data=%b bit=%0d decoded=%b",
                             data_in, bit_position, decoded_data);
                    $fatal(1);
                end

                single_error_checks = single_error_checks + 1;
            end
        end

        $display("PASS: %0d data words, %0d error-free checks, and %0d single-bit error checks.",
                 16, clean_checks, single_error_checks);
        $finish;
    end

endmodule

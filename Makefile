IVERILOG ?= iverilog
VVP ?= vvp
BUILD_DIR := build
SIM := $(BUILD_DIR)/sec_tb

.PHONY: all test clean

all: test

test: $(SIM)
	$(VVP) $(SIM)

$(SIM): src/hamming_encoder_7_4.v src/hamming_decoder_7_4.v tb/tb_hamming_7_4.v
	mkdir -p $(BUILD_DIR)
	$(IVERILOG) -g2005 -Wall -o $(SIM) $^

clean:
	rm -rf $(BUILD_DIR)

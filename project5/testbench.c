#include <stdio.h>
#include <stdint.h>
#include "platform.h"
#include "xil_printf.h"
#include "xil_io.h"

#define FIR_BASE_ADDRESS 0x43C00000

#define SLV_REG0_OFFSET 0x0
#define SLV_REG1_OFFSET 0x4

#define FIR_VALID_IN   8
#define FIR_RESET   9
#define FIR_VALID_OUT 19

#define TEST_SIZE 20
uint8_t FIR_INPUT_VALUES[] = {208, 231, 32, 233, 161, 24, 71, 140, 245, 247, 40, 248, 245, 124, 204, 36, 107, 234, 202, 245};


void welcome();
void fir_write_input(uint8_t x, uint8_t valid_in, uint8_t reset);
uint32_t fir_read_output();

int main() {
    init_platform();
    welcome();
    uint32_t FIR_OUTPUT_VALUES[TEST_SIZE + 1];
    int j = 0;
    for(int i = 0; i < 8 * (TEST_SIZE+1); ++i) {
    	uint8_t input_index = i / 8;
    	uint8_t x = FIR_INPUT_VALUES[input_index];

    	uint8_t valid_in = (i % 8 == 0) ? 1 : 0;
    	uint8_t reset = 1;

    	fir_write_input(x, valid_in, reset);

    	uint32_t fir_output = fir_read_output();
    	uint32_t fir_result = fir_output & 0x7FFFF;

    	if(fir_output & (1 << FIR_VALID_OUT) && (i%8 == 1)) {
        	FIR_OUTPUT_VALUES[j] = fir_result;
        	++j;
    	}
    }

    for(int i = 0; i < TEST_SIZE; ++i) {
    	xil_printf("INPUT: x = %u  ----->  OUTPUT: %u\n\r\n\r", FIR_INPUT_VALUES[i], FIR_OUTPUT_VALUES[i]);
    }

    cleanup_platform();
    return 0;
}

void welcome() {
	xil_printf("mmmmmm mmmmm  mmmmm         mmmmmm mmmmm  m     mmmmmmm mmmmmm mmmmm\n\r");
	xil_printf("#        #    #   \"#        #        #    #        #    #      #   \"#\n\r");
	xil_printf("#mmmmm   #    #mmmm\"        #mmmmm   #    #        #    #mmmmm #mmmm\"\n\r");
	xil_printf("#        #    #   \"m        #        #    #        #    #      #   \"m\n\r");
	xil_printf("#      mm#mm  #    \"        #      mm#mm  #mmmmm   #    #mmmmm #    \"\n\r");
	xil_printf("\n\r\n\r");
}

void fir_write_input(uint8_t x, uint8_t valid_in, uint8_t reset) {
    uint32_t input = (x & 0xFF) | (valid_in << FIR_VALID_IN) | (reset << FIR_RESET);
    Xil_Out32(FIR_BASE_ADDRESS + SLV_REG0_OFFSET, input);
}

uint32_t fir_read_output() {
    return Xil_In32(FIR_BASE_ADDRESS + SLV_REG1_OFFSET);
}

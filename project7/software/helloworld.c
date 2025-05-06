#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xparameters_ps.h"
#include "xaxidma.h"
#include "xtime_l.h"
#include <stdlib.h>
#include "debayering_sw/debayering_sw.h"
#include <sleep.h>

#define TX_DMA_ID                 XPAR_PS2PL_DMA_DEVICE_ID
#define TX_DMA_MM2S_LENGTH_ADDR  (XPAR_PS2PL_DMA_BASEADDR + 0x28) // Reports actual number of bytes transferred from PS->PL (use Xil_In32 for report)

#define RX_DMA_ID                 XPAR_PL2PS_DMA_DEVICE_ID
#define RX_DMA_S2MM_LENGTH_ADDR  (XPAR_PL2PS_DMA_BASEADDR + 0x58) // Reports actual number of bytes transferred from PL->PS (use Xil_In32 for report)

#define TX_BUFFER (XPAR_DDR_MEM_BASEADDR + 0x08000000) // 0 + 128MByte
#define RX_BUFFER (XPAR_DDR_MEM_BASEADDR + 0x10000000) // 0 + 256MByte

/* User application global variables & defines */
#define IMG_WIDTH	1024
#define IMG_HEIGHT	1024
#define PIXELS 		(IMG_WIDTH*IMG_HEIGHT)
#define RGB_PIXELS 	(4*PIXELS)

u8 sw_output[PIXELS][3];

void welcome();
int init_dma(XAxiDma* dma_inst, u16 device_id);

int main()
{
	usleep(30000000);

	Xil_DCacheDisable();

	XTime preExecCyclesFPGA = 0;
	XTime postExecCyclesFPGA = 0;
	XTime preExecCyclesSW = 0;
	XTime postExecCyclesSW = 0;

	welcome();
	// User application local variables
	srand(42);
	XAxiDma tx_dma;
	XAxiDma rx_dma;

	init_platform();

    // Step 1: Initialize TX-DMA Device (PS->PL)
    // Step 2: Initialize RX-DMA Device (PL->PS)
	if(init_dma(&tx_dma, TX_DMA_ID) != XST_SUCCESS) {
		perror("TX DMA initialization failed\r\n");
		return XST_FAILURE;
	}

	if(init_dma(&rx_dma, RX_DMA_ID) != XST_SUCCESS) {
		perror("RX DMA initialization failed\r\n");
		return XST_FAILURE;
	}

	// Disable interrupts
	XAxiDma_IntrDisable(&tx_dma, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DEVICE_TO_DMA);
	XAxiDma_IntrDisable(&tx_dma, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DMA_TO_DEVICE);

	XAxiDma_IntrDisable(&rx_dma, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DEVICE_TO_DMA);
	XAxiDma_IntrDisable(&rx_dma, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DMA_TO_DEVICE);


	u8* tx_buf = (u8*)TX_BUFFER;
	u32* rx_buf = (u32*)RX_BUFFER;

	for (int i = 0; i < PIXELS; i++) {
		//tx_buf[i] = (u8) rand() % 256;
		tx_buf[i] = i % 1024;
	}

    XTime_GetTime(&preExecCyclesFPGA);
    // Step 3 : Perform FPGA processing
    //      3a: Setup RX-DMA transaction
    //      3b: Setup TX-DMA transaction
    //      3c: Wait for TX-DMA & RX-DMA to finish

    int status;

    status = XAxiDma_SimpleTransfer(&rx_dma, (UINTPTR)rx_buf, RGB_PIXELS, XAXIDMA_DEVICE_TO_DMA);
	if (status != XST_SUCCESS) {
		perror("RX TRANSFER FAILED\r\n");
		return XST_FAILURE;
	}

	status = XAxiDma_SimpleTransfer(&tx_dma, (UINTPTR)tx_buf, PIXELS, XAXIDMA_DMA_TO_DEVICE);
	if (status != XST_SUCCESS) {
		perror("TX TRANSFER FAILED\r\n");
		return XST_FAILURE;
	}

	while (XAxiDma_Busy(&tx_dma, XAXIDMA_DMA_TO_DEVICE));
	usleep(100000);

    XTime_GetTime(&postExecCyclesFPGA);

    XTime_GetTime(&preExecCyclesSW);
    // Step 5: Perform SW processing

    software_debayer(tx_buf, sw_output, IMG_WIDTH, IMG_HEIGHT);

    XTime_GetTime(&postExecCyclesSW);

    // Step 6: Compare FPGA and SW results
    //     6a: Report total percentage error
    //     6b: Report FPGA execution time in cycles (use preExecCyclesFPGA and postExecCyclesFPGA)
    //     6c: Report SW execution time in cycles (use preExecCyclesSW and postExecCyclesSW)
    //     6d: Report speedup (SW_execution_time / FPGA_exection_time)
    // Step 6: Compare FPGA and SW results
    long errors = 0;
    unsigned long FPGAtime = postExecCyclesFPGA - preExecCyclesFPGA;
    unsigned long SWtime = postExecCyclesSW - preExecCyclesSW;

	for(int i = 0; i < PIXELS; ++i) {

		uint8_t r_FPGA = (rx_buf[i] >> 16) & 0xFF;
		uint8_t g_FPGA = (rx_buf[i] >> 8) & 0xFF;
		uint8_t b_FPGA = (rx_buf[i] >> 0) & 0xFF;

		uint8_t r_SW = sw_output[i][0];
		uint8_t g_SW = sw_output[i][1];
		uint8_t b_SW = sw_output[i][2];

		if( (r_FPGA != r_SW) || (g_FPGA != g_SW) || (b_FPGA != b_SW) ) ++errors;
	}

	long valids = PIXELS - errors;

	printf("========== STATISTICS ========== \r\n");

	printf("Total time in cycles FPGA: %lu \r\n", FPGAtime);
	printf("Total time in cycles SW: %lu \r\n", SWtime);

	double throughput = valids / FPGAtime;
	printf("Valid outputs of FPGA: %ld \r\n", valids);
	double percentage = (valids/PIXELS)*100;
	printf("FPGA success percentage: %lf \% \r\n", percentage);


    xil_printf("\n╔══════════════════════════════════════════════════╗\r\n");
    xil_printf("║           FPGA vs SOFTWARE PIXEL COMPARISON     ║\r\n");
    xil_printf("╠════════╦══════════════════╦══════════════════╣\r\n");
    xil_printf("║ Pixel  ║ FPGA (R, G, B)   ║ SW (R, G, B)     ║\r\n");
    xil_printf("╠════════╬══════════════════╬══════════════════╣\r\n");

    for (int i = 0; i < 5; i++) {
        u8 fpga_r = (rx_buf[i] >> 16) & 0xFF;
        u8 fpga_g = (rx_buf[i] >> 8) & 0xFF;
        u8 fpga_b = (rx_buf[i] >> 0) & 0xFF;

        int diff_r = abs(fpga_r - sw_output[i][0]);
        int diff_g = abs(fpga_g - sw_output[i][1]);
        int diff_b = abs(fpga_b - sw_output[i][2]);

        char* match_r = (diff_r == 0) ? "✓" : "✗";
        char* match_g = (diff_g == 0) ? "✓" : "✗";
        char* match_b = (diff_b == 0) ? "✓" : "✗";

        xil_printf("║ %-6d  ║ %3d%1s %3d%1s %3d%1s  ║ %3d%1s %3d%1s %3d%1s  ║\r\n",
                  i,
                  fpga_r, match_r,
                  fpga_g, match_g,
                  fpga_b, match_b,
                  sw_output[i][0], match_r,
                  sw_output[i][1], match_g,
                  sw_output[i][2], match_b);
    }

    xil_printf("╚════════╩══════════════════╩══════════════════╝\r\n");

    xil_printf("\nLEGEND:\r\n");
    xil_printf("  ✓ - Exact match between FPGA and Software\r\n");
    xil_printf("  ✗ - Difference detected\r\n");

    cleanup_platform();
    return 0;
}

int init_dma(XAxiDma* dma_inst, u16 device_id) {
	XAxiDma_Config *cfg;
	int status;

	cfg = XAxiDma_LookupConfig(device_id);
	if(!cfg) {
		perror("No DMA config found\r\n");
		return XST_FAILURE;
	}

	status = XAxiDma_CfgInitialize(dma_inst, cfg);
	if(status != XST_SUCCESS) {
		perror("DMA initialization failed\r\n");
		return XST_FAILURE;
	}

	if(XAxiDma_HasSg(dma_inst)) {
		perror("Device configured as SG mode\r\n");
		return XST_FAILURE;
	}

	return XST_SUCCESS;
}

void welcome() {
	 printf("mmmmm  mmmmm  m    m mmmmmm m      mmmmmm\r\n");
	 printf("#   \"#   #     #  #  #      #          #\"\r\n");
	 printf("#mmm#\"   #      ##   #mmmmm #        m#  \r\n");
	 printf("#        #     m\"\"m  #      #       m\"   \r\n");
	 printf("#      mm#mm  m\"  \"m #mmmmm #mmmmm ##mmmm\r\n");
}

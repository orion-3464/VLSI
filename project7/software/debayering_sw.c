#include "debayering_sw.h"

void software_debayer(u8* bayer_input, u8 rgb_output[][3], int width, int height) {
	for(int i = 0; i < height; ++i) {
		for(int j = 0; j < width; ++j) {

			tile_type coloring;
			if(!(i & 1) && !(j & 1)) coloring = GBGR;
			else if(!(i & 1) && (j & 1)) coloring = BGRG;
			else if((i & 1) && !(j & 1)) coloring = RGBG;
			else coloring = GRGB;

			int index = IDX(i, j, width);

			switch(coloring) {
				case(GBGR):
					// If it is top left corner
					if(i == 0 && j == 0) {
						rgb_output[index][0] = bayer_input[BOTTOM(i, j, width)] / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = bayer_input[RIGHT(i, j, width)] / 2;
					}
					// If it is top row
					else if(i == 0) {
						rgb_output[index][0] = bayer_input[BOTTOM(i, j, width)] / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = ( bayer_input[LEFT(i, j, width)] + bayer_input[RIGHT(i, j, width)] ) / 2;
					}
					// If it is left column
					else if(j == 0) {
						rgb_output[index][0] = ( bayer_input[TOP(i, j, width)] + bayer_input[BOTTOM(i, j, width)] ) / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = bayer_input[RIGHT(i, j, width)] / 2;
					}
					// Default
					else {
						rgb_output[index][0] = ( bayer_input[TOP(i, j, width)] + bayer_input[BOTTOM(i, j, width)] ) / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = ( bayer_input[RIGHT(i, j, width)] + bayer_input[LEFT(i, j, width)] ) / 2;
					}

				break;

				case(BGRG):
					// If it is top right corner
					if(i == 0 && j == width-1) {
						rgb_output[index][0] = bayer_input[BOTTOM_LEFT(i, j, width)] / 4;
						rgb_output[index][1] = ( bayer_input[LEFT(i, j, width)] + bayer_input[BOTTOM(i, j, width)] ) / 4;
						rgb_output[index][2] = bayer_input[index];
					}
					// If it is top row
					else if(i == 0) {
						rgb_output[index][0] = ( bayer_input[BOTTOM_LEFT(i, j, width)] + bayer_input[BOTTOM_RIGHT(i, j, width)] )/ 4;
						rgb_output[index][1] = ( bayer_input[LEFT(i, j, width)] + bayer_input[BOTTOM(i, j, width)] + bayer_input[RIGHT(i, j, width)] ) / 4;
						rgb_output[index][2] = bayer_input[index];
					}
					// If it is right column
					else if(j == width-1) {
						rgb_output[index][0] = ( bayer_input[BOTTOM_LEFT(i, j, width)] + bayer_input[TOP_LEFT(i, j, width)] )/ 4;
						rgb_output[index][1] = ( bayer_input[LEFT(i, j, width)] + bayer_input[BOTTOM(i, j, width)] + bayer_input[TOP(i, j, width)] ) / 4;
						rgb_output[index][2] = bayer_input[index];
					}
					// Default
					else {
						rgb_output[index][0] = ( bayer_input[BOTTOM_LEFT(i, j, width)] + bayer_input[TOP_LEFT(i, j, width)] + bayer_input[TOP_RIGHT(i, j, width)] + bayer_input[BOTTOM_RIGHT(i, j, width)] ) / 4;
						rgb_output[index][1] = ( bayer_input[LEFT(i, j, width)] + bayer_input[BOTTOM(i, j, width)] + bayer_input[TOP(i, j, width)] + bayer_input[RIGHT(i, j, width)] ) / 4;
						rgb_output[index][2] = bayer_input[index];
					}

				break;

				case(RGBG):
					// If it is bottom left corner
					if(i == height-1 && j == 0) {
						rgb_output[index][0] = bayer_input[index];
						rgb_output[index][1] = ( bayer_input[RIGHT(i, j, width)] + bayer_input[TOP(i, j, width)] ) / 4;
						rgb_output[index][2] = bayer_input[TOP_RIGHT(i, j, width)] / 4;
					}
					// If it is bottom row
					else if(i == height - 1) {
						rgb_output[index][0] = bayer_input[index];
						rgb_output[index][1] = ( bayer_input[RIGHT(i, j, width)] + bayer_input[TOP(i, j, width)] + bayer_input[LEFT(i, j, width)] ) / 4;
						rgb_output[index][2] = ( bayer_input[TOP_RIGHT(i, j, width)] + bayer_input[TOP_LEFT(i, j, width)] )/ 4;
					}
					// If it is left column
					else if(j == 0) {
						rgb_output[index][0] = bayer_input[index];
						rgb_output[index][1] = ( bayer_input[RIGHT(i, j, width)] + bayer_input[TOP(i, j, width)] + bayer_input[BOTTOM(i, j, width)] ) / 4;
						rgb_output[index][2] = ( bayer_input[TOP_RIGHT(i, j, width)] + bayer_input[BOTTOM_RIGHT(i, j, width)] )/ 4;
					}

					// Default
					else {
						rgb_output[index][0] = bayer_input[index];
						rgb_output[index][1] = ( bayer_input[RIGHT(i, j, width)] + bayer_input[TOP(i, j, width)] + bayer_input[BOTTOM(i, j, width)] + bayer_input[LEFT(i, j, width)] ) / 4;
						rgb_output[index][2] = ( bayer_input[TOP_RIGHT(i, j, width)] + bayer_input[BOTTOM_RIGHT(i, j, width)] + bayer_input[TOP_LEFT(i, j, width)] + bayer_input[BOTTOM_LEFT(i, j, width)] ) / 4;
					}

				break;

				case(GRGB):
					// If it is bottom right corner
					if(i == height-1 && j == width - 1) {
						rgb_output[index][0] = bayer_input[LEFT(i, j, width)] / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = bayer_input[TOP(i, j, width)] / 2;
					}
					// If it is bottom row
					else if(i == height - 1) {
						rgb_output[index][0] = ( bayer_input[LEFT(i, j, width)] + bayer_input[RIGHT(i, j, width)] ) / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = bayer_input[TOP(i, j, width)] / 2;
					}
					// If it is right column
					else if(j == width-1) {
						rgb_output[index][0] = bayer_input[LEFT(i, j, width)] / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = ( bayer_input[TOP(i, j, width)] + bayer_input[BOTTOM(i, j, width)] ) / 2;
					}

					// Default
					else {
						rgb_output[index][0] = ( bayer_input[RIGHT(i, j, width)] + bayer_input[LEFT(i, j, width)] ) / 2;
						rgb_output[index][1] = bayer_input[index];
						rgb_output[index][2] = ( bayer_input[TOP(i, j, width)] + bayer_input[BOTTOM(i, j, width)] ) / 2;
					}

				break;
			}
		}
	}
}

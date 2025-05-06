#ifndef __DEBAYERING_SW__
#define __DEBAYERING_SW__

#include "xil_types.h"
#include "stdio.h"

#define IDX(i, j, width) ((i) * (width) + (j))

#define TOP(i, j, width)        (((i)-1)*(width) + (j))
#define BOTTOM(i, j, width)     (((i)+1)*(width) + (j))
#define LEFT(i, j, width)       ((i)*(width) + ((j)-1))
#define RIGHT(i, j, width)      ((i)*(width) + ((j)+1))

#define TOP_LEFT(i, j, width)   (((i)-1)*(width) + ((j)-1))
#define TOP_RIGHT(i, j, width)  (((i)-1)*(width) + ((j)+1))
#define BOTTOM_LEFT(i, j, width) (((i)+1)*(width) + ((j)-1))
#define BOTTOM_RIGHT(i,j,width) (((i)+1)*(width) + ((j)+1))

typedef enum {
	GBGR,
	BGRG,
	RGBG,
	GRGB
} tile_type;

void software_debayer(u8* bayer_input, u8 rgb_output[][3], int width, int height);

#endif // __DEBAYERING_SW__

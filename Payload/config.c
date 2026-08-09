#include <stdint.h>
#include <string.h>
#include "struct.h"

// This global lives in .data so it is part of payload.bin.
// The web backend locates it by searching for PDR6_CONFIG_MAGIC and writes the
// JSON configuration right after the magic + version header.
__attribute__((used, section(".data")))
volatile unsigned char pdr6_config_blob[PDR6_CONFIG_SIZE] = {
	'P', 'D', 'R', '6', 'C', 'F', 'G',
	PDR6_CONFIG_VERSION,
	/* remaining bytes are zeroed by the linker -> backend writes JSON here */
};

// Copies the JSON stored in the embedded (patched) region into |out|.
// Returns the JSON length, or -1 when the magic is missing.
int pdr6_extract_embedded_config(char* out, int max)
{
	const unsigned char* blob = (const unsigned char*)pdr6_config_blob;

	if (blob[0] != 'P' || blob[1] != 'D' || blob[2] != 'R' ||
	    blob[3] != '6' || blob[4] != 'C' || blob[5] != 'F' ||
	    blob[6] != 'G' || blob[7] != PDR6_CONFIG_VERSION)
		return -1;

	int len = 0;
	while (len < PDR6_CONFIG_MAX && len < (max - 1))
	{
		unsigned char c = blob[PDR6_CONFIG_OFFSET + len];
		if (c == 0)
			break;
		out[len++] = (char)c;
	}
	out[len] = 0;
	return len;
}

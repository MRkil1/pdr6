#include <stdint.h>
#include <string.h>
#include "struct.h"

// ---------------------------------------------------------------------------
// Minimal JSON parser for the flat pdr6 config document:
//   {"url":"...","name":"...","id":"...","size":1234,"pkg_type":"PS4GD"}
// ---------------------------------------------------------------------------

static void skip_ws(const char** p)
{
	while (**p == ' ' || **p == '\t' || **p == '\r' || **p == '\n')
		(*p)++;
}

static int read_string_value(const char** p, char* out, int max)
{
	// expects *p pointing at the opening quote
	if (**p != '"')
		return -1;
	(*p)++;
	int len = 0;
	while (**p != 0)
	{
		char c = **p;
		if (c == '\\' && *(*p + 1) != 0)
		{
			char esc = *(*p + 1);
			(*p) += 2;
			if (len < (max - 1))
			{
				switch (esc)
				{
					case 'n': out[len++] = '\n'; break;
					case 't': out[len++] = '\t'; break;
					case 'r': out[len++] = '\r'; break;
					case '\\': out[len++] = '\\'; break;
					case '"': out[len++] = '"';  break;
					default:   out[len++] = esc; break;
				}
			}
			continue;
		}
		if (c == '"')
			break;
		(*p)++;
		if (len < (max - 1))
			out[len++] = c;
	}
	if (**p == '"')
		(*p)++;
	out[len] = 0;
	return 0;
}

static int read_number_value(const char** p, uint64_t* out)
{
	uint64_t value = 0;
	int found = 0;
	while (**p >= '0' && **p <= '9')
	{
		value = value * 10 + (uint64_t)(**p - '0');
		(*p)++;
		found = 1;
	}
	if (!found)
		return -1;
	*out = value;
	return 0;
}

int pdr6_parse_json(const char* json, struct pdr6_config* out)
{
	if (!json || !out)
		return -1;

	memset(out, 0, sizeof(*out));
	const char* p = json;

	if (*p == '{')
		p++;

	while (*p != 0 && *p != '}')
	{
		skip_ws(&p);

		// read key
		if (*p != '"')
			break;
		char key[64];
		read_string_value(&p, key, sizeof(key));

		skip_ws(&p);
		if (*p == ':')
			p++;
		skip_ws(&p);

		if (*p == '"')
		{
			if (strcmp(key, "url") == 0)
				read_string_value(&p, out->url, sizeof(out->url));
			else if (strcmp(key, "name") == 0)
				read_string_value(&p, out->name, sizeof(out->name));
			else if (strcmp(key, "id") == 0)
				read_string_value(&p, out->id, sizeof(out->id));
			else if (strcmp(key, "pkg_type") == 0)
				read_string_value(&p, out->pkg_type, sizeof(out->pkg_type));
			else
			{
				char dummy[16];
				read_string_value(&p, dummy, sizeof(dummy));
			}
		}
		else
		{
			if (strcmp(key, "size") == 0)
				read_number_value(&p, &out->size);
			else
			{
				uint64_t dummy = 0;
				read_number_value(&p, &dummy);
			}
		}

		skip_ws(&p);
		if (*p == ',')
			p++;
	}

	// Sanity checks: a usable config needs at least a URL
	if (out->url[0] == 0)
		return -1;

	// Defaults (kept optional on purpose)
	if (out->name[0] == 0)
		strcpy(out->name, "pdr6 package");
	if (out->id[0] == 0)
		strcpy(out->id, "PDR6NONE00000");
	if (out->pkg_type[0] == 0)
		strcpy(out->pkg_type, "PS4GD");

	return 0;
}

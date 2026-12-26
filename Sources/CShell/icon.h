// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

// The window icon on Linux, one character per pixel. Windows takes its icon
// from Support/windows/icon.res.
enum { ICON_SIZE = 32 };
static const char icon_keys[] = ".abcdefghijklm";
static const uint32_t icon_colours[] = {
    0x00000000, 0x001C1B64, 0xFF100A0B, 0xFF33221C, 0xFF282D26,
    0xFF2E332B, 0xFF1C1B64, 0xFF204A6B, 0xFF2A30B3, 0xFF3C89B8,
    0xFF455AE0, 0xFF6AC3E6, 0xFFD8ECF2, 0xFF6BD6FF};
static const char *const icon_rows[ICON_SIZE] = {
    "................................", "................................",
    "......cccccccccccccccccccc......", ".....cdedededededededededec.....",
    "....ceeeeeeeeeeeeeeeeeeeeeec....", "...cedededediiiiiiedededmmmdc...",
    "..ceeeeeeeiikkkkkiiieeemlmmmec..", "..cedededikkkiiiiikiigdmmmmmdc..",
    "..ceeeeeikkiiiiiiiiiiigmmmmmec..", "..cdedeikkiiibbbbbiiiiidmmmdec..",
    "..ceeeeikiiibhhhhbbiiiigeeeeec..", "..cedeikkiibhhhhhhfbiiiidededc..",
    "..ceeeikiibhhjjhhhhbbiiigeeeec..", "..cdedikiibhhjjhhhhfbiiigdedec..",
    "..ceeeikiibhhhhhhhhfbiiigeeeec..", "..cedeikiibhhhhhhhhfbiiigededc..",
    "..ceeeiiiibbhhhhhhfbbiiigeeeec..", "..cdedeikiibfhfhhffbiiigededec..",
    "..ceeeeiiiiibbfhhfbiiiigeeeeec..", "..cededeiiiiibfhhfiiiigedededc..",
    "..ceeeeegiiiiifhhfiiiggeeeeeec..", "..cdededegiiiifhhfiiggedededec..",
    "..ceeeeeeeegiifhhfggeeeeeeeeec..", "..cedededededgfhhhdedededededc..",
    "..ceeeeeeeeeeeefhhfeeeeeeeeeec..", "..cdedededededefhhhdededededec..",
    "...ceeeeeeeeeeeefhhhheeeeeeec...", "....cedededededefffhhhffdedc....",
    ".....ceeeeeeeeeeefffhhhheec.....", "......ccccccccccccccffhccc......",
    "......................a.........", "................................",
};

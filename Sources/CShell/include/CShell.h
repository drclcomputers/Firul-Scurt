// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

// A tiny window/input/audio layer over SDL2 for Linux and Windows.
// SDL2 is loaded at run time, so nothing has to be installed to compile this.
#ifndef CSHELL_H
#define CSHELL_H
#include <stdint.h>

enum { SHELL_NONE = 0, SHELL_QUIT, SHELL_MOVE, SHELL_DOWN, SHELL_UP, SHELL_KEYDOWN, SHELL_KEYUP, SHELL_FOCUS_LOST };
typedef struct { int kind; int x, y; int key; int repeat; int alt; } ShellEvent;   // key: SDL keycode

int  shell_open(const char *title, int w, int h, int rate);   // 1 on success
const char *shell_error(void);
int  shell_poll(ShellEvent *e);                               // 1 while there are events
void shell_present(const uint32_t *pixels, int scanlines);
void shell_toggle_fullscreen(void);
int  shell_audio_queued(void);                                // samples waiting to be played
void shell_audio_push(const float *samples, int count);
void shell_sleep(int ms);
void shell_close(void);
#endif

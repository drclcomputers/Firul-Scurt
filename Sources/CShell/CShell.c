// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

#include "CShell.h"
#include <stdio.h>
#include <string.h>

#ifdef __APPLE__ // the Mac has its own shell; this target only has to compile
                 // there
int shell_open(const char *t, int w, int h, int r) {
    (void)t;
    (void)w;
    (void)h;
    (void)r;
    return 0;
}
const char *shell_error(void) { return "not used on macOS"; }
int shell_poll(ShellEvent *e) {
    (void)e;
    return 0;
}
void shell_present(const uint32_t *p, int s) {
    (void)p;
    (void)s;
}
void shell_toggle_fullscreen(void) {}
int shell_audio_queued(void) { return 0; }
void shell_audio_push(const float *s, int c) {
    (void)s;
    (void)c;
}
void shell_sleep(int ms) { (void)ms; }
void shell_close(void) {}
#else

#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#define CALL __cdecl
static void *lib_open(void) { return (void *)LoadLibraryA("SDL2.dll"); }
static void *lib_sym(void *l, const char *n) {
    return (void *)GetProcAddress((HMODULE)l, n);
}
#else
#include "icon.h"
#include <dlfcn.h>
#define CALL
static void *lib_open(void) {
    const char *names[] = {"libSDL2-2.0.so.0", "libSDL2-2.0.so", "libSDL2.so"};
    for (int i = 0; i < 3; i++) {
        void *l = dlopen(names[i], RTLD_NOW);
        if (l)
            return l;
    }
    return 0;
}
static void *lib_sym(void *l, const char *n) { return dlsym(l, n); }
#endif

// The few SDL2 structures and constants used here. Their layout is part of
// SDL2's stable ABI.
typedef struct {
    int x, y, w, h;
} Rect;
typedef struct {
    int freq;
    uint16_t format;
    uint8_t channels, silence;
    uint16_t samples, padding;
    uint32_t size;
    void *callback, *userdata;
} AudioSpec;
typedef union {
    uint32_t type;
    struct {
        uint32_t type, time, window;
        uint8_t event, p1, p2, p3;
        int32_t d1, d2;
    } window;
    struct {
        uint32_t type, time, window;
        uint8_t state, repeat, p1, p2;
        int32_t scancode, sym;
        uint16_t mod;
    } key;
    struct {
        uint32_t type, time, window, which, state;
        int32_t x, y;
    } motion;
    struct {
        uint32_t type, time, window, which;
        uint8_t button, state, clicks, p1;
        int32_t x, y;
    } button;
    uint8_t bytes[128];
} Event;

#define FUNCS                                                                  \
    F(int, Init, (uint32_t))                                                   \
    F(void, Quit, (void)) F(const char *, GetError, (void)) F(                 \
        int, SetHint, (const char *, const char *)) F(void *, CreateWindow,    \
                                                      (const char *, int, int, \
                                                       int, int, uint32_t))    \
        F(void, SetWindowMinimumSize, (void *, int, int)) F(                   \
            void *, CreateRenderer,                                            \
            (void *, int, uint32_t)) F(int, RenderSetLogicalSize,              \
                                       (void *, int, int))                     \
            F(void *, CreateTexture, (void *, uint32_t, int, int, int)) F(     \
                int, UpdateTexture, (void *, const Rect *, const void *, int)) \
                F(int, SetTextureBlendMode, (void *, int)) F(                  \
                    int, SetRenderDrawColor,                                   \
                    (void *, uint8_t, uint8_t, uint8_t, uint8_t))              \
                    F(int, RenderClear, (void *)) F(                           \
                        int, RenderCopy,                                       \
                        (void *, void *, const Rect *,                         \
                         const Rect *)) F(void, RenderPresent, (void *))       \
                        F(int, PollEvent, (Event *)) F(int, ShowCursor, (int)) \
                            F(int, SetWindowFullscreen, (void *, uint32_t)) F( \
                                uint32_t,                                      \
                                GetWindowFlags,                                \
                                (void *)) F(uint32_t, OpenAudioDevice,         \
                                            (const char *, int,                \
                                             const AudioSpec *, AudioSpec *,   \
                                             int)) F(void, PauseAudioDevice,   \
                                                     (uint32_t, int))          \
                                F(int, QueueAudio,                             \
                                  (uint32_t, const void *, uint32_t))          \
                                    F(uint32_t, GetQueuedAudioSize,            \
                                      (uint32_t)) F(void, Delay, (uint32_t))   \
                                        F(void *,                              \
                                          CreateRGBSurfaceWithFormatFrom,      \
                                          (void *, int, int, int, int,         \
                                           uint32_t)) F(void, SetWindowIcon,   \
                                                        (void *, void *))      \
                                            F(void, FreeSurface, (void *))
#define F(r, n, a) static r(CALL *n##_) a;
FUNCS
#undef F

static void *win, *ren, *tex, *lines;
static uint32_t dev;
static int W, H;
static char err[256];

const char *shell_error(void) { return err; }
static int fail(const char *what) {
    snprintf(err, sizeof err, "%s: %s", what,
             GetError_ ? GetError_() : "SDL2 was not found");
    return 0;
}

#ifndef _WIN32
static void set_icon(void) {
    enum { K = 128 / ICON_SIZE, N = ICON_SIZE * K };
    static uint32_t px[N * N];
    for (int i = 0; i < N * N; i++) {
        const char *k = strchr(icon_keys, icon_rows[i / N / K][i % N / K]);
        px[i] = k ? icon_colours[k - icon_keys] : 0;
    }
    void *s = CreateRGBSurfaceWithFormatFrom_(px, N, N, 32, N * 4, 0x16762004u);
    if (s) {
        SetWindowIcon_(win, s);
        FreeSurface_(s);
    }
}
#else
static void set_icon(void) {} // SDL uses the icon inside the exe
#endif

int shell_open(const char *title, int w, int h, int rate) {
    void *l = lib_open();
    if (!l)
        return fail("Can't load SDL2");
#define F(r, n, a)                                                             \
    *(void **)&n##_ = lib_sym(l, "SDL_" #n);                                   \
    if (!n##_)                                                                 \
        return fail("SDL_" #n);
    FUNCS
#undef F
    if (Init_(0x20u) != 0)
        return fail("Video"); // SDL_INIT_VIDEO
    int audio =
        Init_(0x10u) == 0; // SDL_INIT_AUDIO; the game also runs without sound
    SetHint_("SDL_RENDER_SCALE_QUALITY", "nearest");
    W = w;
    H = h;
    win = CreateWindow_(title, 0x2FFF0000, 0x2FFF0000, w * 2, h * 2,
                        0x20u | 0x2000u); // centred, resizable, high DPI
    if (!win)
        return fail("Window");
    SetWindowMinimumSize_(win, w, h);
    set_icon();
    ren = CreateRenderer_(win, -1, 0x2u | 0x4u);
    if (!ren)
        ren = CreateRenderer_(win, -1,
                              0x1u); // accelerated + vsync, else software
    if (!ren)
        return fail("Renderer");
    RenderSetLogicalSize_(ren, w, h);
    tex = CreateTexture_(ren, 0x16762004u, 1, w, h); // ABGR8888, streaming
    lines = CreateTexture_(ren, 0x16762004u, 0, 1, h * 2);
    if (!tex || !lines)
        return fail("Texture");
    uint32_t col[4096];
    if (h * 2 > 4096)
        return 0;
    for (int i = 0; i < h * 2; i++)
        col[i] = i % 2 ? 0x2C000000u : 0;
    UpdateTexture_(lines, 0, col, 4);
    SetTextureBlendMode_(lines, 1); // alpha blending
    ShowCursor_(0);
    if (audio) {
        AudioSpec want;
        memset(&want, 0, sizeof want);
        want.freq = rate;
        want.format = 0x8120;
        want.channels = 1;
        want.samples = 512; // 32-bit float
        dev = OpenAudioDevice_(0, 0, &want, 0, 0);
        if (dev)
            PauseAudioDevice_(dev, 0);
    }
    return 1;
}
int shell_poll(ShellEvent *out) {
    Event e;
    memset(out, 0, sizeof *out);
    if (!PollEvent_(&e))
        return 0;
    switch (e.type) {
    case 0x100:
        out->kind = SHELL_QUIT;
        break;
    case 0x200:
        if (e.window.event == 13)
            out->kind = SHELL_FOCUS_LOST;
        break;
    case 0x300:
    case 0x301:
        out->kind = e.type == 0x300 ? SHELL_KEYDOWN : SHELL_KEYUP;
        out->key = e.key.sym;
        out->repeat = e.key.repeat;
        out->alt = (e.key.mod & 0x300) != 0;
        break;
    case 0x400:
        out->kind = SHELL_MOVE;
        out->x = e.motion.x;
        out->y = e.motion.y;
        break;
    case 0x401:
    case 0x402:
        if (e.button.button == 1) {
            out->kind = e.type == 0x401 ? SHELL_DOWN : SHELL_UP;
            out->x = e.button.x;
            out->y = e.button.y;
        }
        break;
    }
    return 1;
}
void shell_present(const uint32_t *px, int scan) {
    UpdateTexture_(tex, 0, px, W * 4);
    SetRenderDrawColor_(ren, 0, 0, 0, 255);
    RenderClear_(ren);
    RenderCopy_(ren, tex, 0, 0);
    if (scan)
        RenderCopy_(ren, lines, 0, 0);
    RenderPresent_(ren);
}
void shell_toggle_fullscreen(void) {
    SetWindowFullscreen_(win, (GetWindowFlags_(win) & 0x1001u) ? 0 : 0x1001u);
}
int shell_audio_queued(void) {
    return dev ? (int)(GetQueuedAudioSize_(dev) / 4) : 1 << 30;
}
void shell_audio_push(const float *s, int n) {
    if (dev)
        QueueAudio_(dev, s, (uint32_t)n * 4);
}
void shell_sleep(int ms) { Delay_((uint32_t)ms); }
void shell_close(void) {
    if (Quit_)
        Quit_();
}
#endif

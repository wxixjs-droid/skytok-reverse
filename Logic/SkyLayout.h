#pragma once
// Portable, UIKit-independent logic. Frames and measurements are in points.
typedef struct { double x, y, width, height; } SkyRect;
typedef struct { SkyRect frame; int hidden, plus; } SkyItem;
typedef struct { const SkyItem *items; unsigned count; SkyRect bounds; } SkyBar;
typedef enum { Material3=0, LiquidGlass=1, NothingUI=2 } SkyStyle;

SkyStyle sky_style(long stored);
const char *sky_style_name(long stored);
int sky_blur(long stored);
long sky_accent(int hasValue, long value);
int sky_item_at(SkyBar bar, double x);
int sky_nearest_tab(SkyBar bar, double x);
double sky_clamp(SkyBar bar, double x);
double sky_slot(SkyBar bar);
SkyRect sky_drop(SkyBar bar, double centerX);
double sky_capsule(double height, int hasImage, int hidden, int isFrame, double measuredText);


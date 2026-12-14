#include "SkyLayout.h"

// CLDTheme design / designName / usesBlur, CLDSettings accent
SkyStyle sky_style(long stored) {
    return stored >= 0 && stored <= 2 ? (SkyStyle)stored : Material3;
}
const char *sky_style_name(long stored) {
    static const char *names[] = {"Material 3","Liquid Glass","Nothing UI"};
    return names[sky_style(stored)];
}
int sky_blur(long stored) { return stored == LiquidGlass; }
long sky_accent(int hasValue, long value) { return hasValue ? value : 4; }

static double lower(double x, double y) { return x < y ? x : y; }
static double upper(double x, double y) { return x > y ? x : y; }
static double middle(SkyRect r) { return r.x + 0.5 * r.width; }

// 0x1140ac. Hit testing includes the compose button.
int sky_item_at(SkyBar bar, double x) {
    for (unsigned i=0; i<bar.count; i++) {
        const SkyItem *item=&bar.items[i];
        if (item->hidden) continue;
        double a=item->frame.x, b=a+item->frame.width;
        if (x>=lower(a,b) && x<=upper(a,b)) return (int)i;
    }
    return -1;
}

// 0x114230. Drag selection ignores the compose button and keeps the first tie.
int sky_nearest_tab(SkyBar bar, double x) {
    int selected=-1;
    double best=__DBL_MAX__;
    for (unsigned i=0; i<bar.count; i++) {
        const SkyItem *item=&bar.items[i];
        if (item->hidden || item->plus) continue;
        double distance=__builtin_fabs(middle(item->frame)-x);
        if (distance<best) { best=distance; selected=(int)i; }
    }
    return selected;
}

// 0x1143dc. Clamp to tab centres, not outer edges.
double sky_clamp(SkyBar bar, double x) {
    double left=__DBL_MAX__, right=-__DBL_MAX__;
    for (unsigned i=0; i<bar.count; i++) {
        const SkyItem *item=&bar.items[i];
        if (item->hidden || item->plus) continue;
        double c=middle(item->frame);
        left=lower(left,c);
        right=upper(right,c);
    }
    return left>right ? x : lower(upper(left,x),right);
}

// 0x1145a4 and 0x114704
double sky_slot(SkyBar bar) {
    unsigned visible=0;
    for (unsigned i=0; i<bar.count; i++) visible+=!bar.items[i].hidden;
    return visible ? (bar.bounds.width-8.0)/visible : bar.bounds.width;
}
SkyRect sky_drop(SkyBar bar, double centerX) {
    double width=upper(20,sky_slot(bar)-4);
    double height=upper(20,bar.bounds.height-8);
    double centerY=bar.bounds.y+bar.bounds.height/2;
    return (SkyRect){centerX-width/2,centerY-height/2,width,height};
}

// CLDProfileCapsule fitWidth, 0x23a6c4. Pass sizeThatFits({400,40}).width,
// or zero for an empty label. UIKit supplies the font-specific measurement.
double sky_capsule(double height, int hasImage, int hidden, int isFrame, double measuredText) {
    if (!(height>0)) height=28;
    double icon=upper(12,lower(16,height-10));
    if (isFrame) icon=upper(icon,height-4);
    int visible=hasImage && !hidden;
    double text=__builtin_ceil(measuredText);
    if (!text) return visible ? icon+16 : 24;
    return 28+text+(visible ? icon : 0);
}

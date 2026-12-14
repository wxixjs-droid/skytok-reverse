#include "SkyLayout.h"
#include <assert.h>
#include <string.h>
#include <stdio.h>
int main(void) {
    SkyItem items[]={{{0,0,60,56},0,0},{{60,0,60,56},0,1},
                     {{120,0,60,56},0,0},{{180,0,60,56},1,0}};
    SkyBar bar={items,4,{0,0,188,56}};
    assert(sky_item_at(bar,60)==0 && sky_item_at(bar,90)==1);
    assert(sky_item_at(bar,200)==-1 && sky_item_at(bar,-2)==-1);
    assert(sky_nearest_tab(bar,90)==0 && sky_nearest_tab(bar,91)==2);
    assert(sky_clamp(bar,200)==150 && sky_clamp(bar,-1)==30);
    assert(sky_slot(bar)==60);
    SkyRect r=sky_drop(bar,150);
    assert(r.x==122 && r.y==4 && r.width==56 && r.height==48);
    items[0].hidden=items[2].hidden=1;
    assert(sky_nearest_tab(bar,99)==-1 && sky_clamp(bar,99)==99);
    items[1].hidden=1;
    assert(sky_slot(bar)==188);
    assert(sky_capsule(28,1,0,1,20.2)==73);
    assert(sky_capsule(28,1,1,1,20.2)==49);
    assert(sky_capsule(0,1,0,0,0)==32 && sky_capsule(36,0,0,0,0)==24);
    assert(sky_style(-1)==Material3 && sky_style(3)==Material3);
    assert(!strcmp(sky_style_name(2),"Nothing UI") && sky_blur(1) && !sky_blur(2));
    assert(sky_accent(1,0)==0 && sky_accent(0,0)==4);
    puts("SkyLayout OK");
}

#define object_type
carryable

#define create
doesnthurt=1;
carryable=1;
active=1;
carry=0;

if !(custom_sprite_exists("box")) {
    sprite_index=add_custom_sprite(myobjdir+"box.png","box",0,0,0,0);
} else {
    sprite_index=get_custom_sprite("box")
}

#define step

#define carry_release
carry=0;

#define draw
draw_self();
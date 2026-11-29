#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
event_inherited()
sprite="samba"
ccode=""
frame=0
image_speed=0.1
createcode=""
#define Destroy_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (__gm82core_compiler_exists[event]) {
    code_destroy(event)
    code_destroyed=1
}
#define Step_2
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
event_inherited();

time=max(time-1,0);
#define Other_5
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (__gm82core_compiler_exists[event]) {
    code_destroy(event)
    code_destroyed=1
}
#define Other_10
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (collision(0,0)) x=owner.x

carry=0
owner.carry=0
owner.carryid=noone
phase=owner

kicked=1
time=10

if (sign(owner.hsp)=owner.xsc) spd=max(3,abs(owner.hsp)+1)
else spd=3

vsp=1

if (owner.up) {vsp=-6 spd=abs(owner.hsp*0.75) hspeed=spd*esign(owner.hsp,owner.xsc) stop=1}
else if (owner.down) {stop=1 vsp=owner.vsp+2.25 x+=2*owner.xsc spd=abs(owner.hsp)+0.1 hspeed=spd*owner.xsc}
else {hspeed=spd*owner.xsc vsp=-1}

if collision(0,0) {x=owner.x y=owner.y}
#define Other_11
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
x+=owner.carryoffx*owner.xsc
y+=owner.carryoffy
event_inherited();
if sprite = "" draw_sprite(sprite_index,image_index,round(x),round(y))
x-=owner.carryoffx*owner.xsc
y-=owner.carryoffy
#define Other_15
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
event=code_compile(createcode)
if !code_destroyed && __gm82core_compiler_exists[event]
code_execute(event)
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if !(carry) {
    event_inherited();
    if sprite = "" draw_sprite(sprite_index,image_index,round(x),round(y))
}

#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
event_inherited();

type = "";
mytype = "";
stepevent = 0;
stependevent = 0;
stepbeginevent = 0;
createevent = 0;
drawevent = 0;
drawguievent = 0;
triggeredevent = 0;
carryreleaseevent = 0;
myobjdir = "";
sprite = "";

__DIDMYCLEANUP = false;
#define Destroy_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if !(__DIDMYCLEANUP) && (cleanupevent != 0) {
    __DIDMYCLEANUP = true;
    code_execute(cleanupevent);
}
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (stepevent != 0) {
    code_execute(stepevent)
}
#define Step_1
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (stepbeginevent != 0) {
    code_execute(stepbeginevent)
}
#define Step_2
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (stependevent != 0) {
    code_execute(stependevent)
}
#define Other_5
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if !(__DIDMYCLEANUP) && (cleanupevent != 0) {
    __DIDMYCLEANUP = true;
    code_execute(cleanupevent);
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

if (carryreleaseevent != 0) {
    code_execute(carryreleaseevent)
}

if collision(0,0) {x=owner.x y=owner.y}
#define Other_11
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
x+=owner.carryoffx*owner.xsc
y+=owner.carryoffy
if (drawevent != 0) {
    code_execute(drawevent)
}
x-=owner.carryoffx*owner.xsc
y-=owner.carryoffy
#define Other_15
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
stepevent=ds_map_find_value(global.objectscripts,"step_"+mytype)
stependevent=ds_map_find_value(global.objectscripts,"step_begin_"+mytype)
stepbeginevent=ds_map_find_value(global.objectscripts,"step_end_"+mytype)
createevent=ds_map_find_value(global.objectscripts,"create_"+mytype)
drawevent=ds_map_find_value(global.objectscripts,"draw_"+mytype)
oncarryevent=ds_map_find_value(global.objectscripts,"on_carry_"+mytype)
carryreleaseevent=ds_map_find_value(global.objectscripts,"carry_release_"+mytype)
drawguievent=ds_map_find_value(global.objectscripts,"draw_gui_"+mytype)
cleanupevent=ds_map_find_value(global.objectscripts,"cleanup_"+mytype)

myobjdir = global.workdir+"SBDX_mods\object\"+mytype+"\"

if (createevent != 0) {
    code_execute(createevent)
}
#define Other_16
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (oncarryevent != 0) {
    code_execute(oncarryevent)
}
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (drawevent != 0) && (active) && !(carry) {
    code_execute(drawevent)
}

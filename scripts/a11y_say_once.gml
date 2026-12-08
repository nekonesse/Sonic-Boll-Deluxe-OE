///a11y_say_once(text,[key],[cooldown])
// Speak text but avoid repeating the same key too rapidly.
var text,key,cd;
if (!global.a11y_ready || !global.a11y_active) exit
text=string(argument[0])
key=text
cd=30
if (argument_count>1) key=string(argument[1])
if (argument_count>2) cd=argument[2]

if (key=global.a11y_last && (global.a11y_frame-global.a11y_last_t)<cd) exit
a11y_say(text,1)
global.a11y_last=key
global.a11y_last_t=global.a11y_frame

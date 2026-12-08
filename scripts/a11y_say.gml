///a11y_say(text,[interrupt])
// Speak text via screen reader. interrupt=1 (default) stops current speech.
var text,interrupt;
if (!global.a11y_ready || !global.a11y_active) exit
text=string(argument[0])
if (text="" || text="0") exit
interrupt=1
if (argument_count>1) interrupt=argument[1]

if (interrupt) external_call(global._a11y_silence)
external_call(global._a11y_speak,text)
global.a11y_last=text
global.a11y_last_t=global.a11y_frame

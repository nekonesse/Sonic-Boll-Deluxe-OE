///a11y_update([force])
// Poll for an active screen reader and update a11y_active.
var force;
force=0
if (argument_count>0) force=argument[0]

if (!global.a11y_ready) {global.a11y_active=0 exit}
global.a11y_frame+=1

if (!force) {
    global.a11y_poll_t+=1
    if (global.a11y_poll_t<30) exit
}
global.a11y_poll_t=0

// Re-probe so we catch NVDA/JAWS starting or closing mid-game.
external_call(global._a11y_poweron)
global.a11y_reader=string(external_call(global._a11y_get_reader))

// Auto mode only: speak when a screen reader is actually detected.
global.a11y_active=(global.a11y_reader!="" && global.a11y_reader!="(null)" && global.a11y_reader!="0" && global.a11y_reader!="unknown")

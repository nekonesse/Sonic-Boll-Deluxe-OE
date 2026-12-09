///a11y_init()
// Initialize Tolk screen reader support (NVDA/JAWS/Narrator via Tolk).
global.a11y_ready=0
global.a11y_active=0
global.a11y_last=""
global.a11y_last_t=0
global.a11y_poll_t=0
global.a11y_frame=0
global.a11y_reader=""

var dll; dll="GMSTolkTalk.dll"
if (!file_exists(dll)) dll=working_directory+"GMSTolkTalk.dll"

global._a11y_poweron=external_define(dll,"TolkPowerOn",dll_cdecl,ty_real,0)
global._a11y_poweroff=external_define(dll,"TolkPowerOff",dll_cdecl,ty_real,0)
global._a11y_speak=external_define(dll,"TolkSpeak",dll_cdecl,ty_real,1,ty_string)
global._a11y_silence=external_define(dll,"TolkSilence",dll_cdecl,ty_real,0)
global._a11y_is_speaking=external_define(dll,"TolkIsSpeaking",dll_cdecl,ty_real,0)
global._a11y_get_reader=external_define(dll,"TolkGetScreenReader",dll_cdecl,ty_string,0)
global._a11y_fallback=external_define(dll,"TolkFallbackSet",dll_cdecl,ty_real,1,ty_real)
global._a11y_try_sapi=external_define(dll,"TolkTrySAPI",dll_cdecl,ty_real,1,ty_real)
global._a11y_prefer_sapi=external_define(dll,"TolkPreferSAPI",dll_cdecl,ty_real,1,ty_real)

if (global._a11y_poweron) {
    // No SAPI fallback - only speak when a real screen reader is present.
    external_call(global._a11y_fallback,0)
    external_call(global._a11y_try_sapi,0)
    external_call(global._a11y_prefer_sapi,0)
    external_call(global._a11y_poweron)
    global.a11y_ready=1
    a11y_update(1)
    if (global.a11y_active) external_call(global._a11y_speak,"Accessibility ready")
}

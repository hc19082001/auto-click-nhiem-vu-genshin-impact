#Requires AutoHotkey v2.0
#SingleInstance Force

; Auto bấm F để qua hội thoại nhiệm vụ Genshin Impact.
; F8: bật/tắt | F9: thoát | Tự tắt khi bấm Esc, M hoặc chuyển cửa sổ.

INTERVAL_MS := 150   ; khoảng cách giữa 2 lần bấm (mili giây)

; Game chạy quyền Administrator nên script cũng phải chạy quyền này
if !A_IsAdmin {
    try Run('*RunAs "' A_ScriptFullPath '"')
    ExitApp
}

GroupAdd "Genshin", "ahk_exe GenshinImpact.exe"
GroupAdd "Genshin", "ahk_exe YuanShen.exe"

running := false

SetState(on) {
    global running
    if (on = running)
        return
    running := on
    SetTimer PressInteract, on ? INTERVAL_MS : 0
    SoundBeep on ? 1000 : 500, 120   ; tiếng cao: bật, tiếng trầm: tắt
    ToolTip on ? "Auto skip: BẬT" : "Auto skip: TẮT"
    SetTimer () => ToolTip(), -1500
}

PressInteract() {
    if !WinActive("ahk_group Genshin") {
        SetState(false)
        return
    }
    SendEvent "{f down}"
    Sleep 30
    SendEvent "{f up}"
}

#HotIf WinActive("ahk_group Genshin")
F8::SetState(!running)
~Esc::SetState(false)
~m::SetState(false)
#HotIf

F9::ExitApp

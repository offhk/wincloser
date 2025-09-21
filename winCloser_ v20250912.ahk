;20250912 0900
#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.


LAlt & w::

WinMove, A, , , , 700, 350

return

;-----------------------------------------------

LAlt & a::
; "C:\Users\user\AppData\Local\Programs\Microsoft VS Code\Code.exe"
Run, C:\Users\user\AppData\Local\Programs\Microsoft VS Code\Code.exe
; Send ^+n
sleep, 250
WinMove, A, , , , 700, 350
return

;-----------------------------------------------

LAlt & q::

While (WinExist("ahk_Class CabinetWClass"))
    {  
    Winclose, ahk_class CabinetWClass
    Sleep 750
    }

winFindTitleJson := "config.json"

While (WinExist(winFindTitleJson))
    {  
    Winclose, % winFindTitleJson
    Sleep 750
    }
        

winFindTitleCsv := "data.csv"

While (WinExist(winFindTitleCsv))
    {  
    Winclose, % winFindTitleCsv
    Sleep 750
    }
    
openNewPage()

ExitApp
return


;-----------------------------------------------

openNewPage()
{
csv_file_get_date := "https://docs.google.com/spreadsheets/d/e/2PACX-1vQUzYHuycnwsFix3k4v76cPIiNJQhlBvTVqj7LoHhsiq44KsEl4X4AQCEBxOGn2ibMp31D0fVLyjSDH/pub?gid=1272286978&single=true&output=csv"

whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
whr.Open("GET", csv_file_get_date, true)
whr.Send()
whr.WaitForResponse()
csv_response := ""
csv_response := whr.ResponseText

; MsgBox,,, % csv_response,

Loop, Parse, csv_response, `r
    {
    if A_Index = 1
        {        
        StringSplit, OutputArray, A_LoopField, `,
        ; MsgBox,,, % OutputArray8,
        }
    Else
        break
    }

hk_url := "https://www.riding168.com/playerhk.jsp?race_type=3H&race_date=#&tab=v&sml=s"
StringReplace, hk_url, hk_url, #, %OutputArray8%
MsgBox,,, % hk_url,1

; Run, "C:\Program Files\Google\Chrome\Application\chrome.exe"
Run, "C:\Program Files\Google\Chrome\Application\chrome.exe" --profile-directory="Default"
WinWaitActive, New Tab - Google Chrome, , 5
send, %hk_url%
sleep, 2000
send, {Enter}
}

;-----------------------------------------------

^esc::
reload
return

;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

RButton::Send,{Click,Right}
RButton & LButton::
;!LButton::

CoordMode, Mouse  ; Switch to screen/absolute coordinates.
MouseGetPos, EWD_MouseStartX, EWD_MouseStartY, EWD_MouseWin
WinGetPos, EWD_OriginalPosX, EWD_OriginalPosY,,, ahk_id %EWD_MouseWin%
WinGet, EWD_WinState, MinMax, ahk_id %EWD_MouseWin% 
if EWD_WinState = 0  ; Only if the window isn't maximized 
    SetTimer, EWD_WatchMouse, 10 ; Track the mouse as the user drags it.
return

EWD_WatchMouse:
GetKeyState, EWD_LButtonState, LButton, P
if EWD_LButtonState = U  ; Button has been released, so drag is complete.
{
    SetTimer, EWD_WatchMouse, off
    return
}
GetKeyState, EWD_EscapeState, Escape, P
if EWD_EscapeState = D  ; Escape has been pressed, so drag is Destroyled.
{
    SetTimer, EWD_WatchMouse, off
    WinMove, ahk_id %EWD_MouseWin%,, %EWD_OriginalPosX%, %EWD_OriginalPosY%
    return
}
; Otherwise, reposition the window to match the change in mouse coordinates
; caused by the user having dragged the mouse:
CoordMode, Mouse
MouseGetPos, EWD_MouseX, EWD_MouseY
WinGetPos, EWD_WinX, EWD_WinY,,, ahk_id %EWD_MouseWin%
SetWinDelay, -1   ; Makes the below move faster/smoother.
WinMove, ahk_id %EWD_MouseWin%,, EWD_WinX + EWD_MouseX - EWD_MouseStartX, EWD_WinY + EWD_MouseY - EWD_MouseStartY
EWD_MouseStartX := EWD_MouseX  ; Update for the next timer-call to this subroutine.
EWD_MouseStartY := EWD_MouseY
return


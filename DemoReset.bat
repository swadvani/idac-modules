if not DEFINED IS_MINIMIZED set IS_MINIMIZED=1 && start "" /min "C:\Scripts\DemoReset.bat" %* && exit

@ECHO OFF

REM Resets the iDAC session. IdacPost.ps1 (next to this file) gets a bearer token using the
REM creds in session.xml and then sends the authenticated POST. Errors go to c:\dcloud\clean_error.log.
REM The URL placeholder below is filled in by Session_Automation.ps1 when the session is active.

ECHO %date%, %time%: Sending authenticated iDAC POST via IdacPost.ps1. >>c:\dcloud\error_batch.log

Start "Check Status" "powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0IdacPost.ps1" -Uri "CLEANURL" -ContentType "application/xml"

del "C:\Users\admin\Desktop\Automation Error.lnk"

copy "c:\scripts\Demo Initializing.lnk" "C:\Users\admin\Desktop\"

ECHO %date%, %time%: Added the Demo Initialzing icon on the desktop. >>c:\dcloud\error_batch.log

timeout /t 180 /nobreak

ECHO %date%, %time%: Starting the powershell file. >>c:\dcloud\error_batch.log

powershell.exe "Start-Process powershell -ArgumentList '-ExecutionPolicy Bypass -NoLogo -NonInteractive -NoProfile -WindowStyle Hidden -File c:\Scripts\Session_Automation.ps1 %RECIPE% %PATH% '"

ECHO %date%, %time%: Completed the powershell file. >>c:\dcloud\error_batch.log

EXIT

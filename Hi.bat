@echo off
if "%1"=="-hidden" goto :run
echo Set WshShell = CreateObject("WScript.Shell") > "%temp%\hide.vbs"
echo WshShell.Run """%~f0"" -hidden", 0 >> "%temp%\hide.vbs"
wscript.exe "%temp%\hide.vbs"
del "%temp%\hide.vbs"
exit /b

:run
powershell -Command ^
    "$winApi = Add-Type -MemberDefinition '[DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, uint pvParam, uint fWinIni);' -Name 'Win32' -Namespace Win32Functions -PassThru;" ^
    "$SPI_SETMOUSESPEED = 0x0071;" ^
    "while($true) {" ^
    "  $randSpeed = Get-Random -Minimum 1 -Maximum 21;" ^
    "  $winApi::SystemParametersInfo($SPI_SETMOUSESPEED, 0, $randSpeed, 0);" ^
    "  Start-Sleep -Seconds 300;" ^
    "}"

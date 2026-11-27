@echo off
REM ============================================================
REM  Cavicuspill v1.2 - OCX dependency registration helper
REM  Fixes: "could not register the libraries / no modules enabled"
REM  Right-click this file and choose "Run as administrator".
REM ============================================================
setlocal EnableDelayedExpansion
set SYS=%windir%\System32
if exist "%windir%\SysWOW64\regsvr32.exe" set SYS=%windir%\SysWOW64
echo 32-bit runtime directory: %SYS%
echo.

REM -- administrator check -------------------------------------------------
net session >nul 2>&1
if errorlevel 1 (
  echo [ADMIN] NOT running as administrator - registration will fail.
  echo         Right-click this file and "Run as administrator".
  echo.
)

REM -- VB6 SP6 runtime OCXs referenced by Cavicuspill.vbp ------------------
for %%O in (MSCOMM32.OCX ComDlg32.OCX MSCOMCTL.OCX MSFLXGRD.OCX MSCHRT20.OCX) do (
  if exist "%SYS%\%%O" (
    "%SYS%\regsvr32.exe" /s "%SYS%\%%O"
    if !errorlevel! EQU 0 (echo [OK]     %%O registered) else (echo [FAIL]   %%O - see DEPENDENCIES.md)
  ) else (
    echo [MISSING] %%O not present in %SYS% - install the VB6 SP6 runtime.
  )
)

REM -- bundled VideoSoft flex grid (ships with the deposit) ----------------
if exist "%~dp0VSFLEX7L.OCX" (
  "%SYS%\regsvr32.exe" /s "%~dp0VSFLEX7L.OCX"
  if !errorlevel! EQU 0 (echo [OK]     VSFLEX7L.OCX registered) else (echo [FAIL]   VSFLEX7L.OCX - see DEPENDENCIES.md)
) else (
  echo [INFO]   VSFLEX7L.OCX is not next to this script - skipped.
)

echo.
echo Finished. Then start Cavicuspill.exe.
echo If any [FAIL] or [MISSING] line appeared, read DEPENDENCIES.md section 4.
pause

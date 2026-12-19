@echo off
cd /d %~dp0
REM Prefer ComfyUI's embedded Python: on many Windows installs "python"
REM is only a Microsoft Store shortcut stub, not a real interpreter.
if exist C:\ComfyUI\ComfyUI_windows_portable\python_embeded\python.exe (
  C:\ComfyUI\ComfyUI_windows_portable\python_embeded\python.exe app.py
) else if exist C:\ComfyUI\python_embeded\python.exe (
  C:\ComfyUI\python_embeded\python.exe app.py
) else (
  where py >nul 2>nul
  if %errorlevel%==0 (
    py app.py
  ) else (
    echo No ComfyUI embedded Python was found under C:\ComfyUI, and no Python launcher was found.
    echo Finish the ComfyUI setup first, or install Python from python.org.
  )
)
pause

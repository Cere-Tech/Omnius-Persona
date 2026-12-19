@echo off
REM Finds ComfyUI portable in either common layout:
REM   C:\ComfyUI\python_embeded\...
REM   C:\ComfyUI\ComfyUI_windows_portable\python_embeded\...
if exist C:\ComfyUI\python_embeded\python.exe (
  cd /d C:\ComfyUI
) else if exist C:\ComfyUI\ComfyUI_windows_portable\python_embeded\python.exe (
  cd /d C:\ComfyUI\ComfyUI_windows_portable
) else (
  echo Could not find ComfyUI portable under C:\ComfyUI.
  echo Expected python_embeded\python.exe in C:\ComfyUI or C:\ComfyUI\ComfyUI_windows_portable.
  pause
  exit /b 1
)
echo Starting ComfyUI in low-VRAM mode from %CD%
.\python_embeded\python.exe -s ComfyUI\main.py --windows-standalone-build --lowvram --preview-method none --listen 127.0.0.1 --port 8188
pause

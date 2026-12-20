@echo off
rem Omnius Persona pose lock installer (v0.20.8)
rem Downloads thibaud control-lora-openposeXL2-rank256 (about 774 MB)
rem into ComfyUI\models\controlnet so reference sets can lock pose
rem with an OpenPose skeleton instead of relying on prompt wording.
setlocal
set "DEST=C:\ComfyUI\ComfyUI_windows_portable\ComfyUI\models\controlnet"
if not exist "%DEST%" (
  echo ComfyUI controlnet folder not found at:
  echo   %DEST%
  echo Edit DEST at the top of this file to your ComfyUI models\controlnet folder, then run again.
  pause
  exit /b 1
)
if exist "%DEST%\control-lora-openposeXL2-rank256.safetensors" (
  echo Pose lock model already installed. Nothing to do.
  pause
  exit /b 0
)
echo Downloading pose lock model (about 774 MB)...
powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://huggingface.co/thibaud/controlnet-openpose-sdxl-1.0/resolve/main/control-lora-openposeXL2-rank256.safetensors' -OutFile '%DEST%\control-lora-openposeXL2-rank256.safetensors'"
if errorlevel 1 (
  echo Download failed. Check your connection and run this again.
  pause
  exit /b 1
)
echo Done. Restart the ComfyUI engine (Admin tab), then generate a reference set.
pause

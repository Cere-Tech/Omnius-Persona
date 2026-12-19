@echo off
setlocal
REM One-click installer for the face/hand detailer add-on.
REM Downloads Impact Pack + Impact Subpack + face/hand detector models,
REM installs their Python requirements into ComfyUI's embedded Python.
set "COMFY=C:\ComfyUI\ComfyUI_windows_portable"
if not exist "%COMFY%\python_embeded\python.exe" set "COMFY=C:\ComfyUI"
if not exist "%COMFY%\python_embeded\python.exe" (
  echo Could not find ComfyUI portable under C:\ComfyUI. Nothing was changed.
  pause
  exit /b 1
)
echo Using ComfyUI at %COMFY%
echo.
echo Step 1 of 4: downloading Impact Pack...
curl -L -o "%TEMP%\impact-pack.zip" "https://github.com/ltdrdata/ComfyUI-Impact-Pack/archive/refs/heads/Main.zip" || goto :fail
echo Step 2 of 4: downloading Impact Subpack...
curl -L -o "%TEMP%\impact-subpack.zip" "https://github.com/ltdrdata/ComfyUI-Impact-Subpack/archive/refs/heads/main.zip" || goto :fail
powershell -NoProfile -Command "Expand-Archive -Force '%TEMP%\impact-pack.zip' '%TEMP%\impact-pack'; Expand-Archive -Force '%TEMP%\impact-subpack.zip' '%TEMP%\impact-subpack'" || goto :fail
if exist "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Pack" rmdir /s /q "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Pack"
if exist "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Subpack" rmdir /s /q "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Subpack"
for /d %%D in ("%TEMP%\impact-pack\*") do move "%%D" "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Pack" >nul
for /d %%D in ("%TEMP%\impact-subpack\*") do move "%%D" "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Subpack" >nul
echo Step 3 of 4: downloading face and hand detector models...
if not exist "%COMFY%\ComfyUI\models\ultralytics\bbox" mkdir "%COMFY%\ComfyUI\models\ultralytics\bbox"
curl -L -o "%COMFY%\ComfyUI\models\ultralytics\bbox\face_yolov8m.pt" "https://huggingface.co/Bingsu/adetailer/resolve/main/face_yolov8m.pt" || goto :fail
curl -L -o "%COMFY%\ComfyUI\models\ultralytics\bbox\hand_yolov8s.pt" "https://huggingface.co/Bingsu/adetailer/resolve/main/hand_yolov8s.pt" || goto :fail
echo Step 4 of 4: installing Python requirements (this can take a few minutes)...
"%COMFY%\python_embeded\python.exe" -s -m pip install -r "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Pack\requirements.txt" || goto :fail
"%COMFY%\python_embeded\python.exe" -s -m pip install -r "%COMFY%\ComfyUI\custom_nodes\ComfyUI-Impact-Subpack\requirements.txt" || goto :fail
echo.
echo DONE. Now restart the engine from the dashboard (Restart engine button),
echo then refresh the page. The engine panel should say: Detailer: ready
pause
exit /b 0
:fail
echo.
echo Something failed above. Nothing is broken - your existing setup still works.
echo Copy the error text and send it to Muse.
pause
exit /b 1

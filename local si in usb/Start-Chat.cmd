@echo off
setlocal
pushd "%~dp0" || exit /b 1
if not exist "runtime\llama-server.exe" goto missing
if not exist "Qwen3-1.7B-Q4_K_M.gguf" goto missing
echo After the model loads, open http://127.0.0.1:8080 in your browser.
echo Keep this window open while chatting. Press Ctrl+C before removing the USB drive.
runtime\llama-server.exe -m "Qwen3-1.7B-Q4_K_M.gguf" --alias qwen3-1.7b --host 127.0.0.1 --port 8080 -ngl 0 -t 6 -c 2048 -np 1 --offline
if errorlevel 1 pause
popd
exit /b

:missing
echo Run Prepare-Online.cmd once on a computer with Internet access.
pause
popd
exit /b 1

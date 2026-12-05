@echo off
setlocal
pushd "%~dp0" || exit /b 1
if not exist "runtime\llama-server.exe" (
    curl.exe --fail --location --retry 2 --output "runtime.zip.part" "https://github.com/ggml-org/llama.cpp/releases/download/b12973/llama-b12973-bin-win-cpu-x64.zip"
    if errorlevel 1 goto failed
    powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; if ((Get-FileHash -LiteralPath 'runtime.zip.part').Hash -ne '617e10f8d9ad0029660fa2507c330e2141f98fb29c8712af6f4e4af7a2b3785f') { throw 'Runtime SHA-256 mismatch' }; Move-Item -LiteralPath 'runtime.zip.part' -Destination 'runtime.zip' -Force; Expand-Archive -LiteralPath 'runtime.zip' -DestinationPath 'runtime' -Force; Remove-Item -LiteralPath 'runtime.zip'"
    if errorlevel 1 goto failed
)
if not exist "runtime\llama-server.exe" goto failed
if not exist "Qwen3-1.7B-Q4_K_M.gguf" (
    curl.exe --fail --location --retry 2 --output "model.part" "https://huggingface.co/ggml-org/Qwen3-1.7B-GGUF/resolve/main/Qwen3-1.7B-Q4_K_M.gguf"
    if errorlevel 1 goto failed
    powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; if ((Get-FileHash -LiteralPath 'model.part').Hash -ne 'd2387ca2dbfee2ffabce7120d3770dadca0b293052bc2f0e138fdc940d9bc7b5') { throw 'Model SHA-256 mismatch' }; Move-Item -LiteralPath 'model.part' -Destination 'Qwen3-1.7B-Q4_K_M.gguf'"
    if errorlevel 1 goto failed
)
echo Ready. Run Start-Chat.cmd.
pause
popd
exit /b 0

:failed
echo Setup could not finish. Check the error above and rerun Prepare-Online.cmd.
pause
popd
exit /b 1

@echo off
setlocal
cd /d "%~dp0"
echo Smooth 0.4.1 - unofficial iTop compatibility fix
where cargo >nul 2>nul
if errorlevel 1 (
  echo Rust and Cargo are missing. See FIX_README_RU.md for build requirements.
  pause
  exit /b 1
)
where rustc >nul 2>nul
if errorlevel 1 (
  echo rustc is missing. See FIX_README_RU.md.
  pause
  exit /b 1
)
echo [1/2] Running workspace tests...
cargo test --workspace --locked
if errorlevel 1 goto failed
echo [2/2] Building Windows executable...
cargo build --release --locked -p smooth-shell
if errorlevel 1 goto failed
if not exist "target\release\smooth.exe" goto failed
echo.
echo Build succeeded: %CD%\target\release\smooth.exe
echo Test without installing. Keep your original smooth.exe.
pause
exit /b 0
:failed
echo.
echo Build or tests failed. No existing Smooth installation was modified.
pause
exit /b 1

@echo off
echo ========================================
echo AuraOS Minimal Setup for Windows
echo ========================================
echo.

echo This script will install the minimal tools needed:
echo 1. NASM (Assembler)
echo 2. MinGW-w64 (GCC compiler)
echo 3. QEMU (Emulator)
echo.

set /p choice="Proceed with installation? (Y/N): "
if /i "%choice%" neq "Y" (
    echo Installation cancelled.
    pause
    exit /b 0
)

echo.
echo [1/3] Installing NASM...
powershell -Command "& {Invoke-WebRequest -Uri 'https://www.nasm.us/pub/nasm/releasebuilds/2.16.01/win64/nasm-2.16.01-win64.zip' -OutFile 'nasm.zip'}"
if not exist "C:\Tools" mkdir "C:\Tools"
powershell -Command "& {Expand-Archive -Path 'nasm.zip' -DestinationPath 'C:\Tools' -Force}"
del nasm.zip
setx PATH "C:\Tools;%PATH%" /M

echo [2/3] Installing MinGW-w64...
winget install MinGW.MinGW --accept-package-agreements --accept-source-agreements --silent

echo [3/3] Installing QEMU...
winget install QEMU.QEMU --accept-package-agreements --accept-source-agreements --silent

echo.
echo ========================================
echo Setup completed!
echo.
echo Next steps:
echo 1. Restart your terminal
echo 2. cd scripts
echo 3. build.bat  (to compile kernel)
echo 4. run.bat    (to test in QEMU)
echo ========================================
echo.
pause
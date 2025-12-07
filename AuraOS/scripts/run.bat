@echo off
echo ========================================
echo Running AuraOS in QEMU
echo ========================================
echo.

REM 检查内核文件
if not exist "..\build\auraos.bin" (
    echo Kernel not found! Building first...
    call build.bat
    if errorlevel 1 (
        echo Build failed!
        pause
        exit /b 1
    )
)

REM 检查QEMU
where qemu-system-i386 >nul 2>nul
if errorlevel 1 (
    echo [ERROR] QEMU not found!
    echo Please install QEMU first.
    echo You can download from: https://www.qemu.org/download/
    pause
    exit /b 1
)

echo Starting AuraOS...
echo.
echo Press Ctrl+C or close QEMU window to exit.
echo.

REM 运行内核
qemu-system-i386 ^
  -kernel "..\build\auraos.elf" ^
  -m 512M ^
  -serial stdio ^
  -no-reboot ^
  -monitor none

echo.
echo QEMU has exited.
pause
@echo off
echo ========================================
echo Building Minimal AuraOS
echo ========================================
echo.

REM 检查工具
where nasm >nul 2>nul
if errorlevel 1 (
    echo [ERROR] NASM not found!
    echo Please install NASM first.
    pause
    exit /b 1
)

where gcc >nul 2>nul
if errorlevel 1 (
    echo [ERROR] GCC not found!
    echo Please install MinGW-w64 first.
    pause
    exit /b 1
)

REM 创建构建目录
if not exist "..\build" mkdir "..\build"
if not exist "..\build\obj" mkdir "..\build\obj"

REM 清理旧文件
del "..\build\*.elf" 2>nul
del "..\build\*.bin" 2>nul
del "..\build\obj\*.o" 2>nul

echo Step 1: Compiling bootloader...
nasm -f elf32 "..\boot\boot.asm" -o "..\build\obj\boot.o"
if errorlevel 1 goto error

echo Step 2: Compiling kernel...
gcc -c "..\kernel\src\main.c" -o "..\build\obj\main.o" ^
  -std=gnu99 -ffreestanding -O2 -Wall -Wextra ^
  -I "..\kernel\include" -m32
if errorlevel 1 goto error

echo Step 3: Linking kernel...
ld -m elf_i386 -T "..\linker.ld" -o "..\build\auraos.elf" ^
  "..\build\obj\boot.o" "..\build\obj\main.o" ^
  -nostdlib -static
if errorlevel 1 goto error

echo Step 4: Creating binary...
objcopy -O binary "..\build\auraos.elf" "..\build\auraos.bin"
if errorlevel 1 goto error

echo.
echo ========================================
echo Build Successful!
echo.
echo Generated files:
echo   build\auraos.elf
echo   build\auraos.bin
echo.
echo Ready to run: scripts\run.bat
echo ========================================
pause
exit /b 0

:error
echo.
echo [ERROR] Build failed!
pause
exit /b 1
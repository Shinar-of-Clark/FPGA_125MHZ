@echo off
chcp 65001 >nul
title 环境配置 / Environment Setup

echo ========================================
echo        FPGA 仿真环境自动配置 (v6.0.0)
echo ========================================

:: 使用你提供的最新 v6.0.0 链接
set "GHDL_URL=https://github.com/ghdl/ghdl/releases/download/v6.0.0/ghdl-mcode-6.0.0-mingw64.zip"
:: 稳定的 GTKWave 链接 (SourceForge 镜像)
set "GTKWAVE_URL=https://twds.dl.sourceforge.net/project/gtkwave/gtkwave-3.3.100-bin-win64/gtkwave-3.3.100-bin-win64.zip?viasf=1&fid=68f113f5a202b550"

:: 1. 检查/下载 GHDL
if exist "ghdl\bin\ghdl.exe" (
    echo [OK] GHDL 已经存在。
) else (
    echo [1/2] 正在下载 GHDL v6.0.0...
    curl -L -o ghdl.zip "%GHDL_URL%"
    if %errorlevel% neq 0 (
        echo [错误] 下载失败。请手动下载并重命名为 'ghdl': %GHDL_URL%
        pause
        exit /b 1
    )
    echo 正在解压 GHDL...
    :: 创建临时目录解压，防止路径混乱
    mkdir ghdl_temp 2>nul
    tar -xf ghdl.zip -C ghdl_temp
    
    :: 智能移动：寻找包含 bin 的文件夹并重命名为 ghdl
    for /d %%i in (ghdl_temp\*) do (
        if exist "%%i\bin\ghdl.exe" (
            move /y "%%i" "ghdl" >nul
        )
    )
    if not exist "ghdl" move /y "ghdl_temp" "ghdl" >nul
    
    if exist ghdl_temp rmdir /s /q ghdl_temp
    if exist ghdl.zip del /f /q ghdl.zip
    echo [OK] GHDL 配置完毕！
)

echo.

:: 2. 检查/下载 GTKWave
if exist "gtkwave64\gtkwave64\bin\gtkwave.exe" (
    echo [OK] GTKWave 已经存在。
) else (
    echo [2/2] 正在下载 GTKWave...
    curl -L -o gtkwave.zip "%GTKWAVE_URL%"
    if %errorlevel% neq 0 (
        echo [错误] 下载失败。请手动下载并重命名为 'gtkwave64': %GTKWAVE_URL%
        pause
        exit /b 1
    )
    echo 正在解压 GTKWave...
    mkdir gtkwave_temp 2>nul
    tar -xf gtkwave.zip -C gtkwave_temp
    
    for /d %%i in (gtkwave_temp\*) do (
        if exist "%%i\bin\gtkwave.exe" (
            move /y "%%i" "gtkwave64" >nul
        )
    )
    if not exist "gtkwave64" move /y "gtkwave_temp" "gtkwave64" >nul
    
    if exist gtkwave_temp rmdir /s /q gtkwave_temp
    if exist gtkwave.zip del /f /q gtkwave.zip
    echo [OK] GTKWave 配置完毕！
)

echo.
echo ========================================
echo 配置完成！现在你可以运行 run_sim.bat 了。
echo ========================================
pause
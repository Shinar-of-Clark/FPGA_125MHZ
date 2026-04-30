@echo off
chcp 65001 >nul
echo ========================================
echo [1/3] 正在分析代码... / Analyzing code...
.\ghdl\bin\ghdl.exe -a adc_test.vhd tb_adc_test.vhd

echo [2/3] 正在生成仿真文件... / Generating simulation files...
.\ghdl\bin\ghdl.exe -e tb_adc_test

echo [3/3] 正在运行仿真并生成波形... / Running simulation and generating waveforms...
.\ghdl\bin\ghdl.exe -r tb_adc_test --vcd=wave.vcd --stop-time=2000ns

:: 检查 GTKWave 是否已经在运行 / Check if GTKWave is already running
tasklist /nh /fi "imagename eq gtkwave.exe" | find /i "gtkwave.exe" >nul
if %errorlevel% neq 0 (
    echo [提示/Info] 正在启动 GTKWave... / Starting GTKWave...
    start "" ".\gtkwave64\gtkwave64\bin\gtkwave.exe" wave.vcd
) else (
    echo [提示/Info] GTKWave 已在运行，请在软件内按 Ctrl+R 刷新波形。 / GTKWave is already running, press Ctrl+R to reload.
)
echo ========================================
# FPGA 125MHz ADC Simulation

This is an FPGA-based 125MHz ADC data acquisition simulation test project. This project includes VHDL source code and automated simulation scripts, capable of completing code compilation, simulation, and automatically popping up waveforms with one click.

<p align="center">
  <img src="images/FPGA_125MHZ.png" width="80%">
  <br><b>FPGA 125MHz Project Overview</b>
</p>

## 📂 Project Structure

- `adc_test.vhd`: Core VHDL logic for ADC data processing or control.
- `tb_adc_test.vhd`: Testbench code for the ADC module.
- `run_sim.bat`: One-click simulation run script for Windows environment.
- `setup_env.bat`: Script to automatically download, extract, and configure the simulation toolchain with one click in the Windows environment.

## 🧬 Core Logic

The base acquisition logic (`adc_test.vhd`) is very simple, essentially a digital comparator. It compares the 12-bit input `adc_data` with an internally set `THRESHOLD`. If the input data is greater than the threshold, the `trigger` signal will be set to a high level.

<p align="center">
  <img src="images/Base_Acquisition_Logic.png" width="60%">
  <br><b>Base Acquisition Logic</b>
</p>

## 🛠️ Dependencies

Running this project requires the following simulation tools:
- **GHDL**: Open-source VHDL simulator.
- **GTKWave**: Open-source waveform viewer.

## 🛠️ Installation and Configuration Guide (Zero-Config Portable Version)

To make the project truly "out of the box", we provide a one-click installation script. **You do not need to manually install software, nor do you need to configure any complex Windows system environment variables**:

1. In the project root directory, double-click to run `setup_env.bat`.
2. The script will automatically download the portable archives of GHDL and GTKWave from the network, extract them, and configure them to the correct relative paths (`ghdl` and `gtkwave64` folders).

> **💡 Tip**: This script relies on the `curl` and `tar` commands built into Windows 10/11. If the download is slow due to network reasons, you can open `setup_env.bat` to check the download links and use a download tool to download them manually. Because the project's `.gitignore` has ignored these tool folders, your locally configured software environment will not be uploaded to the GitHub repository.

## 🚀 How to Run

1. Ensure that `setup_env.bat` has been run and the toolchain is configured and ready.
2. Double-click to run the `run_sim.bat` script.
3. The script will execute in sequence:
   - Analyze and compile VHDL code
   - Generate simulation top-level entity
   - Run a 2000ns simulation and generate the `wave.vcd` waveform file
   - Automatically launch GTKWave and display the simulation waveform in the software.

## 💡 Expected Simulation Results

After the script finishes running, GTKWave will automatically open and load the `wave.vcd` file. You should see a waveform diagram similar to the one below, which includes the clock (`clk`), simulated 12-bit ADC data (`data`), and the trigger signal (`trig`).

<p align="center">
  <img src="images/High-Frequency_PD_Capture.png" width="80%">
  <br><b>High-Frequency PD Capture Waveform</b>
</p>

It can be clearly observed from the waveform that between `1200ns` and `1288ns`, a high-frequency pulse (simulating a partial discharge signal) injected by the Testbench appears on the `data` signal. Its amplitude exceeds the threshold (`2000`) set in the design, causing the `trig` signal to be pulled high to '1' during this period.

## 🔄 Viewing Updated Waveforms

If GTKWave is already running and you have modified the code and re-run the simulation, there is no need to close and reopen GTKWave. Just press `Ctrl + R` or `Shift + Ctrl + R` directly in the software interface to reload the latest `wave.vcd` waveform.

## 📄 License
This project is licensed under the MIT License.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- 文件名必须保存为 adc_test.vhd / File name must be saved as adc_test.vhd
entity adc_test is
    port (
        clk_125m : in  std_logic;                      -- 125MHz 采样时钟 / 125MHz sampling clock
        adc_data : in  std_logic_vector(11 downto 0); -- FL9627 的12位数据 / FL9627 12-bit data
        trigger  : out std_logic                      -- 局放触发信号 / Partial discharge trigger signal
    );
end entity;

architecture rtl of adc_test is
    -- 设定一个阈值（例如 12位ADC的最大值是4095，这里设为2000） / Set a threshold (e.g., 12-bit ADC max value is 4095, here set to 2000)
    constant THRESHOLD : unsigned(11 downto 0) := x"7D0"; 
begin
    process(clk_125m)
begin
        if rising_edge(clk_125m) then
            if unsigned(adc_data) > THRESHOLD then
                trigger <= '1';
            else
                trigger <= '0';
            end if;
        end if;
end process;
end architecture;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_adc_test is
end entity;

architecture sim of tb_adc_test is
    signal clk : std_logic := '0';
    signal data : std_logic_vector(11 downto 0) := (others => '0');
    signal trig : std_logic;
begin
    -- 1. Generate 125MHz clock (8ns period)
    clk <= not clk after 4 ns;

    -- 2. Instantiate the acquisition module
    uut: entity work.adc_test
        port map ( clk_125m => clk, adc_data => data, trigger => trig );

    -- 3. Generate simulated data
    process
        variable v_sin : real;
        variable v_combined : integer;
    begin
            -- Simulate 1000 points, running for 8000ns
            for i in 0 to 1000 loop
                -- Calculate sine wave: amplitude 1000, superimposed on the midpoint 2048
                v_sin := 1000.0 * sin(2.0 * MATH_PI * real(i) / 100.0);
                
                -- Inject a huge "PD pulse" between the 150th and 160th points
                if i >= 150 and i <= 160 then
                    v_combined := integer(2048.0 + v_sin + 1500.0); -- Pulse superimposition
                else
                    v_combined := integer(2048.0 + v_sin);
                end if;

                -- Simulate ADC saturation to prevent value overflow causing wrap-around
                if v_combined > 4095 then
                    v_combined := 4095;
                elsif v_combined < 0 then
                    v_combined := 0;
                end if;

                data <= std_logic_vector(to_unsigned(v_combined, 12));
                wait for 8 ns; -- 125MHz period
            end loop;
            wait;
    end process;
end architecture;
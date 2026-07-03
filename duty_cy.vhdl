library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity duty_cy is
	port (
		clk			:	in std_logic;
		rst			:	in std_logic;
		slow_tick	:	in std_logic;
		btn_up		:	in std_logic;
		btn_down	:	in std_logic;
		out_duty	:	out std_logic_vector(7 downto 0)
	);
end duty_cy;

architecture rtl of duty_cy is
signal o_duty	:	unsigned(7 downto 0) := (others => '0');
begin
	process(clk)
	begin
		if rising_edge(clk) then
			if rst = '1' then
				o_duty <= x"00";
			elsif slow_tick = '1' and btn_up = '1' and o_duty < x"FF" then
				o_duty <= o_duty + 1;
			elsif slow_tick = '1' and btn_down = '1' and o_duty > x"00" then
				o_duty <= o_duty - 1;
			end if;
		end if;
	end process;
	out_duty <= std_logic_vector(o_duty);
end architecture rtl;
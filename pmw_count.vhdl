library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pwm_count is
	port (
		clk			:	in std_logic;
		rst			:	in std_logic;
		in_duty		:	in std_logic_vector(7 downto 0);
		out_pwm		:	out std_logic
	);
end pwm_count;

architecture rtl of pwm_count is
signal p_count	:	unsigned(7 downto 0) := (others => '0');
begin
	process(clk)
	begin
		if rising_edge(clk) then
			if rst = '1' then
				p_count <= x"00";
			else
				p_count <= p_count + 1;
			end if;
		end if;
	end process;
	out_pwm <= '1' when p_count < unsigned(in_duty) else '0';
end architecture rtl;
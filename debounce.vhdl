library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity debounce is
	port (
		clk			:	in std_logic;
		rst			:	in std_logic;
		slow_tick	:	in std_logic;
		btn_raw		:	in std_logic;
		btn_clean	:	out std_logic
	);
end debounce;

architecture rtl of debounce is
signal shift_reg	:	std_logic_vector (3 downto 0) := (others => '0');
begin
	process(clk)
	begin
		if rising_edge(clk) then
			if rst = '1' then
				shift_reg <= (others => '0');
			elsif slow_tick = '1' then
				shift_reg <= shift_reg (2 downto 0) & btn_raw;
			end if;
		end if;
	end process;
	btn_clean <= '1' when shift_reg = "1111" else '0';
end architecture rtl;
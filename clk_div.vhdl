library ieee; 
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity clk_div is
	generic (
		CLK_FREQ	:	integer := 125_000_000;
		OUT_FREQ	:	integer := 9600
	);
	port (
		clk			:	in std_logic;
		rst			:	in std_logic;
		slow_tick	:	out std_logic
	);
end clk_div;
	
architecture rtl of clk_div is
	function clog2(n : integer) return integer is
		variable result	:	integer := 0;
		variable remaining	:	integer := n - 1;
	begin
		while remaining > 0 loop
			remaining := remaining / 2;
			result := result + 1;
		end loop;
		return result;
	end function;

	constant DIVIDER	:	integer := CLK_FREQ / OUT_FREQ;
	constant CNT_WIDTH	:	integer := clog2(DIVIDER);
	signal count		:	unsigned(CNT_WIDTH-1 downto 0);	
begin
	assert OUT_FREQ /= 0 report "OUT_FREQ must not be zero" severity failure;
	process(clk)
	begin
		if rising_edge(clk) then
			if (rst = '1') or (count = DIVIDER - 1) then
				count <= (others => '0');
			else
				count <= count + 1;
			end if;
		end if;
	end process;
	slow_tick <= '1' when count = DIVIDER - 1 else '0';
end architecture rtl;

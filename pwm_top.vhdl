library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pwm_top is
	port (
		clk				:	in std_logic;
		rst				:	in std_logic;
		btn_up_raw		:	in std_logic;
		btn_down_raw	:	in std_logic;
		eth_rst_b		:	out std_logic;
		out_pwm			:	out std_logic
	);
end pwm_top;

architecture rtl of pwm_top is
signal out_duty			:	std_logic_vector(7 downto 0) := (others => '0');
signal slow_tick		:	std_logic;
signal btn_up_clean		:	std_logic;
signal btn_down_clean	:	std_logic;
begin
	eth_rst_b <= '1';							--must drive this as 1 always
	clk_div_inst	:	entity work.clk_div
		port map (
			clk			=>	clk,
			rst			=>	rst,
			slow_tick 	=>	slow_tick
		);
	up_debounce_inst	:	entity work.debounce
		port map (
			clk			=>	clk,
			rst			=>	rst,
			slow_tick	=>	slow_tick,
			btn_raw		=>	btn_up_raw,
			btn_clean	=>	btn_up_clean
		);
	down_debounce_inst	:	entity work.debounce
		port map (
			clk			=>	clk,
			rst			=>	rst,
			slow_tick	=>	slow_tick,
			btn_raw		=>	btn_down_raw,
			btn_clean	=>	btn_down_clean
		);
	duty_inst	:	entity work.duty_cy
		port map (
			clk			=>	clk,
			rst			=>	rst,
			slow_tick	=>	slow_tick,
			btn_up		=>	btn_up_clean,
			btn_down	=>	btn_down_clean,
			out_duty	=>	out_duty
		);
	pwm_count_inst	:	entity work.pwm_count
		port map (
			clk			=>	clk,
			rst			=>	rst,
			in_duty		=>	out_duty,
			out_pwm		=>	out_pwm
		);
end architecture rtl;
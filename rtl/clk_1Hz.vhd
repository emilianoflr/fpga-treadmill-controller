library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity clk_1Hz is
    Port (
        clk_50M : in  STD_LOGIC;
        clk_1H: out STD_LOGIC
    );
end clk_1Hz;

architecture Behavioral of clk_1Hz is
    signal temporal: STD_LOGIC := '0';
    signal counter : integer range 0 to 24999999 := 0;
	begin
		 freq_div: process (clk_50M) begin
			  if (clk_50M'event and clk_50M = '1') then
					if (counter = 24999999) then
						 temporal <= NOT(temporal);
						 counter <= 0;
					else
						 counter <= counter + 1;
					end if;
			  end if;
		 end process;
		 
		 clk_1H <= temporal;
		 
	end Behavioral;

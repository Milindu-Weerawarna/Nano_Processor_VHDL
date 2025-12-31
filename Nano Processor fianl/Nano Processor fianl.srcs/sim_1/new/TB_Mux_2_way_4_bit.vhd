----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2025 10:37:01 PM
-- Design Name: 
-- Module Name: TB_Mux_2_way_4_bit - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity TB_Mux_2_way_4_bit is
--  Port ( );
end TB_Mux_2_way_4_bit;

architecture Behavioral of TB_Mux_2_way_4_bit is
COMPONENT Mux_2_way_4_bit
    Port ( immediate_value : in STD_LOGIC_VECTOR (3 downto 0);
       input_num : in STD_LOGIC_VECTOR (3 downto 0);
       load_select : in STD_LOGIC;
       out_to_reg_bank : out STD_LOGIC_VECTOR (3 downto 0));
END COMPONENT;

SIGNAL A, B, out_to_reg_bank: STD_LOGIC_VECTOR (3 downto 0);
SIGNAL Selector: STD_LOGIC;

begin
    UUT: Mux_2_way_4_bit
        port map (immediate_value => A,
                  input_num => B,
                  load_select => Selector,
                  out_to_reg_bank => out_to_reg_bank);
    
process begin
                  
                      A<="0000";
                      B<="0001";
                      Selector<='0';    
                      wait for 100ns;
                      
                      Selector<='1';    
                      wait for 100ns;
                      
                      A<="0010";
                      B<="0011";
                      Selector<='0';    
                      wait for 100ns;
                      
                      Selector<='1';    
                      wait for 100ns;
                      
                      wait;
                  end process;

end Behavioral;

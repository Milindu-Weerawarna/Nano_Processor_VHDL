----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2025 10:43:06 PM
-- Design Name: 
-- Module Name: TB_Mux_8_way_4_bit - Behavioral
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

entity TB_Mux_8_way_4_bit is
--  Port ( );
end TB_Mux_8_way_4_bit;

architecture Behavioral of TB_Mux_8_way_4_bit is
COMPONENT Mux_8_way_4_bit
    Port ( in0 : in STD_LOGIC_VECTOR (3 downto 0);
       in1 : in STD_LOGIC_VECTOR (3 downto 0);
       in2 : in STD_LOGIC_VECTOR (3 downto 0);
       in3 : in STD_LOGIC_VECTOR (3 downto 0);
       in4 : in STD_LOGIC_VECTOR (3 downto 0);
       in5 : in STD_LOGIC_VECTOR (3 downto 0);
       in6 : in STD_LOGIC_VECTOR (3 downto 0);
       in7 : in STD_LOGIC_VECTOR (3 downto 0);
       RegSel : in STD_LOGIC_VECTOR (2 downto 0);
       Output : out STD_LOGIC_VECTOR (3 downto 0));
 END COMPONENT;
 
 SIGNAL A0, A1, A2, A3, A4, A5, A6, A7, Output: STD_LOGIC_VECTOR (3 downto 0);
 SIGNAL Selector: STD_LOGIC_VECTOR (2 downto 0);


begin
    UUT: Mux_8_way_4_bit
        port map ( in0 => A0,
                   in1 => A1,
                   in2 => A2,
                   in3 => A3,
                   in4 => A4,
                   in5 => A5,
                   in6 => A6,
                   in7 => A7,
                   RegSel => Selector,
                   Output => Output);
                   
process begin
                       A0 <= "1111";
                       A1 <= "1011";
                       A2 <= "1100";
                       A3 <= "1110";
                       A4 <= "0111";
                       A5 <= "0011";
                       A6 <= "1010";
                       A7 <= "0000";
                       
                       Selector <= "111";
                       wait for 100 ns;
                       
                       Selector <= "000";
                       wait for 100 ns;
                       
                       Selector <= "101";
                       wait for 100 ns;
                       
                       Selector <= "100";
                       wait for 100 ns;
                       
                       Selector <= "001";
                       wait for 100 ns;
                       
                       Selector <= "010";
                       wait for 100 ns;
                       
                       Selector <= "110";
                       wait for 100 ns;
                       
                       Selector <= "011";
                       wait for 100 ns; 
                       
                   end process;

end Behavioral;

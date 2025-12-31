----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2025 10:19:00 PM
-- Design Name: 
-- Module Name: TB_Add_Sub_Unit - Behavioral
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

entity TB_Add_Sub_Unit is
--  Port ( );
end TB_Add_Sub_Unit;

architecture Behavioral of TB_Add_Sub_Unit is
COMPONENT Add_Sub_Unit
    Port ( RegA : in STD_LOGIC_VECTOR (3 downto 0);
           RegB : in STD_LOGIC_VECTOR (3 downto 0);
           Sel : in STD_LOGIC;
           Output : out STD_LOGIC_VECTOR (3 downto 0);
           Overflow : out STD_LOGIC;
           Zero : out STD_LOGIC;
           Negative: out STD_LOGIC
           );
END COMPONENT;

SIGNAL A, B, Output: STD_LOGIC_VECTOR (3 downto 0);
SIGNAL M, Overflow, Zero, Negative: STD_LOGIC;

begin
    UUT: Add_Sub_Unit
        port map (RegA => A,
                  RegB => B,
                  Sel => M,
                  Output => Output,
                  Overflow => Overflow,
                  Zero => Zero,
                  Negative => Negative);
                  
process begin
                     
                      -- 1 + 2 --
                      A <= "0001";
                      B <= "0010";
                      M <= '0';
                      wait for 50 ns;
                      
                      -- 7 + 7 --
                      A <= "0111";
                      B <= "0111";
                      M <= '0';
                      wait for 50 ns;
                      
                      -- 7 - 5 --
                      A <= "0111";
                      B <= "0101";
                      M <= '1';
                      wait for 50 ns;
                  
                      -- 3 + (-3) --
                      A <= "0011";
                      B <= "1101";
                      M <= '0';
                      wait for 50 ns;
                      
                      -- 4 - 4 --
                      A <= "0100";
                      B <= "0100";
                      M <= '1';
                      wait for 50 ns;
                      
                      -- 1 - 2 --
                      A <= "0001";
                      B <= "0010";
                      M <= '1';
                      wait for 50 ns;
                      
                      -- (-1) + (-1) --
                      A <= "1111";
                      B <= "1111";
                      M <= '0';
                      wait for 50 ns;
                  
                      -- (-3) - (-7) --
                      A <= "1101";
                      B <= "1001";
                      M <= '1';
                      wait for 50 ns; 
                        
                      -- (-7) + (-3) --
                      A <= "1001";
                      B <= "1101";
                      M <= '0';
                      wait for 50 ns;
                      
                      -- (-2) - (-2) --
                      A <= "1110";
                      B <= "1110";
                      M <= '1';
                      wait for 50ns;
                      
                      A <= "0000";
                      B <= "0011";
                      M <= '1';
                      wait for 50ns;
                      
                      A <= "0000";
                      B  <= "1111";
                      M <= '1';
                      WAIT;
                      
                  end process;


end Behavioral;

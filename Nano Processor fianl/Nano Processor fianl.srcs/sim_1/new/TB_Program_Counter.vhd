----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2025 10:01:24 PM
-- Design Name: 
-- Module Name: TB_Program_Counter - Behavioral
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

entity TB_Program_Counter is
--  Port ( );
end TB_Program_Counter;

architecture Behavioral of TB_Program_Counter is
COMPONENT Program_Counter_3_bits
    Port ( In_Address : in STD_LOGIC_VECTOR (2 downto 0);
           Reset : in STD_LOGIC;
           Clk : in STD_LOGIC;
           Out_Address : out STD_LOGIC_VECTOR (2 downto 0) := "000");
END COMPONENT;

SIGNAL Data_Bus, Out_Address: STD_LOGIC_VECTOR(2 downto 0);
SIGNAL Reset, Clk: STD_LOGIC := '1';

begin
    UUT: Program_Counter_3_bits
        port map ( In_Address => Data_Bus,
                   Reset => Reset,
                   Clk => Clk,
                   Out_Address => Out_Address);
                   
process begin
    Clk <= NOT Clk;
    wait for 10ns;
end process;

process begin
    Reset <= '1'; 
   
Data_Bus <= "001";
wait for 100 ns;

Data_Bus <= "101";
wait for 100 ns;
-----------------------------------------------------
Reset <= '0';
    
Data_Bus <= "001";
wait for 100 ns;            

Data_Bus <= "111";
wait for 100 ns;
----------------------------------------------------   
Reset <= '1'; 
   
Data_Bus <= "001";
wait for 100 ns;

Data_Bus <= "101";
wait for 100 ns;
-----------------------------------------------------
Reset <= '0';
    
Data_Bus <= "001";
wait for 100 ns;            

Data_Bus <= "111";
wait for 100 ns;    

Data_Bus <= "101";
wait ;
end process;        
    

end Behavioral;

----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2025 05:25:05 PM
-- Design Name: 
-- Module Name: TB_NanoProcessor - Behavioral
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

entity TB_NanoProcessor is
--  Port ( );
end TB_NanoProcessor;

architecture Behavioral of TB_NanoProcessor is
COMPONENT Nano_Processor
    Port (
        Clk: in STD_LOGIC;
        Reset: in STD_LOGIC;
        Display: out STD_LOGIC_VECTOR (3 downto 0);
        Zero_Flag: out STD_LOGIC;
        Overflow_Flag: out STD_LOGIC;
        Negative_Flag: out STD_LOGIC
    );
END COMPONENT;

SIGNAL Clk, Reset, Zero_Flag, Overflow_Flag, Negative_Flag: STD_LOGIC := '0';
SIGNAL Display:  STD_LOGIC_VECTOR (3 downto 0);

begin
    UUT :Nano_Processor
        Port map (Clk => Clk,
                   Reset => Reset,
                   Display => Display,
                   Zero_Flag => Zero_Flag,
                   Overflow_Flag => Overflow_Flag,
                   Negative_Flag => Negative_Flag);
                   
            
           process begin 
               Clk <= not Clk; 
               wait for 25 ns;        
           end process; 
           
           process begin
               Reset <= '1';
               wait for 100 ns;
               
               Reset <= '0';
               wait for 2000 ns;
               
               Reset <= '1';
               wait;
               
            end process;
                   

end Behavioral;

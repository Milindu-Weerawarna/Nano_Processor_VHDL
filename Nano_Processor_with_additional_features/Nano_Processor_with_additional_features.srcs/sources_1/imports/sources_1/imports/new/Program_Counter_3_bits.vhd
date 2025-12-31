----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/04/2023 02:06:52 AM
-- Design Name: 
-- Module Name: Program_Counter_3_bits - Behavioral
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

entity Program_Counter_3_bits is
    Port ( In_Address : in STD_LOGIC_VECTOR (2 downto 0);
           Reset : in STD_LOGIC;
           Clk : in STD_LOGIC;
           Out_Address : out STD_LOGIC_VECTOR (2 downto 0) := "000");
end Program_Counter_3_bits;

architecture Behavioral of Program_Counter_3_bits is
begin
    process (Clk, Reset)
    begin
        if Reset = '1' then
            Out_Address <= "000";  -- Reset immediately
        elsif rising_edge(Clk) then
            Out_Address <= In_Address;
        end if;
    end process;
end Behavioral;




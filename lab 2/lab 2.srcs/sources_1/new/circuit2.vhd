----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/18/2025 01:59:02 PM
-- Design Name: 
-- Module Name: circuit2 - Behavioral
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

entity circuit2 is
    Port ( g0 : in STD_LOGIC;
           g1 : in STD_LOGIC;
           g2 : in STD_LOGIC;
           g : out STD_LOGIC;
           a : out STD_LOGIC;
           r : out STD_LOGIC);
end circuit2;

architecture Behavioral of circuit2 is
signal NOT_g0, NOT_g1, NOT_g2:std_logic;


begin
    NOT_g0 <= NOT g0;
    NOT_g1 <= NOT g1;
    NOT_g2 <= NOT g2;
    g <= g0 AND g1 AND g2;
    a <= (NOT_g0 AND g1 AND g2) OR (g0 AND NOT_g1 AND g2) OR (g0 AND g1 AND NOT_g2);
    r <=(NOT_g0 AND NOT_g1) OR (NOT_g0 AND NOT_g2) OR (NOT_g1 AND NOT_g2);
end Behavioral;

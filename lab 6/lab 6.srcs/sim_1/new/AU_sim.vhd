----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/06/2025 03:24:29 PM
-- Design Name: 
-- Module Name: AU_sim - Behavioral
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

entity AU_sim is
--  Port ( );
end AU_sim;

architecture Behavioral of AU_sim is
component Au
Port ( A : in STD_LOGIC_VECTOR (3 downto 0);
       RegSel : in STD_LOGIC;
       Clk : in STD_LOGIC;
       S : out STD_LOGIC_VECTOR (3 downto 0);
       Zero : out STD_LOGIC;
       Carry : out STD_LOGIC);
end component;
signal A,S : STD_LOGIC_VECTOR (3 downto 0):="0000";
signal RegSel,Clk,Zero,Carry : STD_LOGIC:='0';

begin
UUT : AU
PORT MAP( A =>A,
          S =>S,
          RegSel => RegSel,
          Clk => Clk,
          Zero => Zero,
          Carry => Carry );
process begin
          clk <= (not clk);
          wait for 5ns;
end process;
-- Register No : 230699E
-- Converted Binary Number : 0011 1000 0101 0010 1011
process begin
    a <= "1011";
    regsel <= '0';
    wait for 100ns;
    regsel <= '1';
    a <= "0010";
    wait for 100ns;
    a <= "0101";
    regsel <= '0';
    wait for 100ns;
    a <= "0101";
    regsel <= '1';
    wait for 100ns;
    a <= "0011";
    regsel <= '0';
    wait for 100ns;
    end process;
end Behavioral;



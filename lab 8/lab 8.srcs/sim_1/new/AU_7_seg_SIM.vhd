----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/24/2025 07:17:52 AM
-- Design Name: 
-- Module Name: AU_7_seg_SIM - Behavioral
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

entity AU_7_seg_SIM is
--  Port ( );
end AU_7_seg_SIM;

architecture Behavioral of AU_7_seg_SIM is
component AU_7_seg
Port (  A : in STD_LOGIC_VECTOR (3 downto 0);
        Clk : in STD_LOGIC;
        RegSel : in STD_LOGIC;
        S_LED : out STD_LOGIC_VECTOR (3 downto 0);
        S_7Seg : out STD_LOGIC_VECTOR (6 downto 0);
        Carry : out STD_LOGIC;
        Zero : out STD_LOGIC;
        Anode : out STD_LOGIC_VECTOR (3 downto 0));
end component;
signal S_LED,A : STD_LOGIC_VECTOR (3 downto 0):="0000";
signal RegSel,Clk,Zero,Carry:STD_LOGIC:='0';
signal Anode : STD_LOGIC_VECTOR (3 downto 0);
signal S_7Seg : STD_LOGIC_VECTOR (6 downto 0);

begin
UUT:AU_7_seg
PORT MAP(
A=>A,
S_LED=>S_LED,
S_7Seg=>S_7Seg,
RegSel => RegSel,
Clk => Clk,
Zero => Zero ,
Carry => Carry,
Anode=>Anode
);

process begin
    Clk <= NOT(Clk);
    wait for 5ns;
end process;
-- Register No : 230699E
-- Converted Binary Number : 0011 1000 0101 0010 1011

process begin
    A <= "1011";
    RegSel <= '0';
    wait for 100ns;
    RegSel <= '1';
    A <= "0010";
    wait for 100ns;
    A <= "0101";
    RegSel <= '0';
    wait for 100ns;
    A <= "0101";
    RegSel <= '1';
    wait for 100ns;
    A <= "0011";
    RegSel <= '0';
    wait for 100ns;
    end process;
end Behavioral;


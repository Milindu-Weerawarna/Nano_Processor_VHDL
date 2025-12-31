----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/11/2025 01:51:41 PM
-- Design Name: 
-- Module Name: Multiplier - Behavioral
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

entity Multiplier is
    Port ( A : in STD_LOGIC_VECTOR (1 downto 0);
           B : in STD_LOGIC_VECTOR (1 downto 0);
           Y : out STD_LOGIC_VECTOR (3 downto 0));
end Multiplier;

architecture Behavioral of Multiplier is
component FA_0 is
    Port(
    A: in STD_LOGIC;
    B: in STD_LOGIC;
    C_in : in STD_LOGIC;
    S : out STD_LOGIC;
    C_out : out STD_LOGIC
    );
end component;

signal b0a0, b0a1, b1a0, b1a1: STD_LOGIC;
signal c1, s1, c2, s2 : STD_LOGIC;

begin
--calculate partial products
b0a0 <= A(0) AND B(0);
b0a1 <= A(1) AND B(0);
b1a0 <= A(0) AND B(1);
b1a1 <= A(1) AND B(1);

--1st Full Adder
FA1: FA_0 port map(
A => b1a0,
B => b0a1,
C_in => '0',
S => s1,
C_out => c1
);

--2nd Full Adder
FA2: FA_0 port map(
A => b1a1,
B => '0',
C_in => c1,
S => s2,
C_out => c2
);



--Output Assignment
Y(0) <= b0a0;
Y(1) <= s1;
Y(2) <= s2;
Y(3) <= c2;

end Behavioral;

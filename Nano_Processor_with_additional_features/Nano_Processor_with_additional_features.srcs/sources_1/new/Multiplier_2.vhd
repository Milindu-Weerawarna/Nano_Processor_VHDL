----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/11/2025 01:55:48 PM
-- Design Name: 
-- Module Name: Multiplier_2 - Behavioral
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

entity Multiplier_2 is
    Port ( RegA : in STD_LOGIC_VECTOR (3 downto 0);
           RegB : in STD_LOGIC_VECTOR (3 downto 0);
           Output : out STD_LOGIC_VECTOR (3 downto 0);
           Overflow : out STD_LOGIC;
           Zero : out STD_LOGIC;
           Negative: out STD_LOGIC);
end Multiplier_2;

architecture Behavioral of Multiplier_2 is
component FA
Port ( 
       A : in STD_LOGIC;
       B : in STD_LOGIC;
       C_in : in STD_LOGIC;
       S : out STD_LOGIC;
       C_out : out STD_LOGIC);
end component;

SIGNAL b0a0, b0a1, b1a0, b1a1 :std_logic;
SIGNAL s_0_0 , s_0_1 , c_0_0 , c_0_1 :std_logic;
signal Outmul : std_logic_vector(3 downto 0);

begin
    FA_0_0 : FA
    port map(
           A=>b0a1,
           B=>b1a0,
           C_in=>'0',
           S=>s_0_0,
           C_out=>c_0_0
           );
           
    FA_0_1 : FA
    port map(
            A=>'0',
            B=>b1a1,
            C_in=>c_0_0,
            S=>s_0_1,
            C_out=>c_0_1
    );
    
    b0a0<= RegB(0) AND RegA(0);
    b1a0<= RegB(1) AND RegA(0);
    b0a1<= RegB(0) AND RegA(1);
    b1a1<= RegB(1) AND RegA(1);
    
    Outmul(0)<=b0a0;
    Outmul(1)<=s_0_0;
    Outmul(2)<=s_0_1;
    Outmul(3)<=c_0_1;
    
    Output <= Outmul;
    Negative <= '0';
    OverFlow <= '0';
    Zero <= NOT (Outmul(0) OR Outmul(1) OR Outmul(2) OR Outmul(3));
    

end Behavioral;
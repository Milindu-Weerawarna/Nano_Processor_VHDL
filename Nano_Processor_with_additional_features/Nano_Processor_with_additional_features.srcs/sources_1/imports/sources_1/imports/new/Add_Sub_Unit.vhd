----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/02/2023 12:29:58 PM
-- Design Name: 
-- Module Name: Add_Sub_Unit - Behavioral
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

entity Add_Sub_Unit is
    Port ( RegA : in STD_LOGIC_VECTOR (3 downto 0);
           RegB : in STD_LOGIC_VECTOR (3 downto 0);
           Sel : in STD_LOGIC;
           Output : out STD_LOGIC_VECTOR (3 downto 0);
           Overflow : out STD_LOGIC;
           Zero : out STD_LOGIC;
           Negative: out STD_LOGIC
           );
end Add_Sub_Unit;

architecture Behavioral of Add_Sub_Unit is

component FA 
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           C_in : in STD_LOGIC;
           S : out STD_LOGIC;
           C_out : out STD_LOGIC);
end component;
signal BM, OutSum : std_logic_vector(3 downto 0);
signal C1,C2,C3,C4 : std_logic;


begin
 
    BM(0) <= RegB(0) XOR Sel;
    BM(1) <= RegB(1) XOR Sel;
    BM(2) <= RegB(2) XOR Sel;
    BM(3) <= RegB(3) XOR Sel;

    FA_0 : FA
        port map(
            A => RegA(0),
            B => BM(0),
            C_in => Sel,
            S => OutSum(0),
            C_out => C1
        );
        
    FA_1 : FA
        port map(
            A => RegA(1),
            B => BM(1),
            C_in => C1,
            S => OutSum(1),
            C_out => C2
        );
        
    FA_2 : FA
        port map(
            A => RegA(2),
            B => BM(2),
            C_in => C2,
            S => OutSum(2),
            C_out => C3
        );
        
    FA_3 : FA
        port map(
            A => RegA(3),
            B => BM(3),
            C_in => C3,
            S => OutSum(3),
            C_out => C4
        );
        
        Output <= OutSum;                          
        OverFlow <= C4 XOR C3;
        Negative <= OutSum(3);                                                                                                           
        Zero <= NOT (OutSum(0) OR OutSum(1) OR OutSum(2) OR OutSum(3));                                                                                    
     
end Behavioral;

----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/26/2025 10:02:18 AM
-- Design Name: 
-- Module Name: RCA_4 - Behavioral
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

entity RCA_4 is
    Port (
    A0, A1, A2, A3 : in STD_LOGIC;
    B0, B1, B2, B3 : in STD_LOGIC;
    Sub : in STD_LOGIC; -- 0 for add, 1 for subtract
    S0, S1, S2, S3 : out STD_LOGIC;
    C_out : out STD_LOGIC;
    Overflow : out STD_LOGIC
);
end RCA_4;

architecture Behavioral of RCA_4 is
component FA
port (
            A : in STD_LOGIC;
B : in STD_LOGIC;
C_in : in STD_LOGIC;
S : out STD_LOGIC;
C_out : out STD_LOGIC
);
end component;
signal B0_eff, B1_eff, B2_eff, B3_eff : STD_LOGIC;
signal FA0_C, FA1_C, FA2_C, FA3_C : STD_LOGIC;
begin
    -- XOR with Sub to conditionally invert B
B0_eff <= B0 xor Sub;
B1_eff <= B1 xor Sub;
B2_eff <= B2 xor Sub;
B3_eff <= B3 xor Sub;

-- Full Adder instances
FA_0 : FA port map(A => A0, B => B0_eff, C_in => Sub, S => S0, C_out => FA0_C);
FA_1 : FA port map(A => A1, B => B1_eff, C_in => FA0_C, S => S1, C_out => FA1_C);
FA_2 : FA port map(A => A2, B => B2_eff, C_in => FA1_C, S => S2, C_out => FA2_C);
FA_3 : FA port map(A => A3, B => B3_eff, C_in => FA2_C, S => S3, C_out => FA3_C);

C_out <= FA3_C;

-- Overflow detection for 2's complement: Cout ^ Carry into MSB
Overflow <= FA3_C xor FA2_C;

end Behavioral;

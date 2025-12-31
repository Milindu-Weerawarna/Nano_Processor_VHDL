----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/26/2025 10:12:20 AM
-- Design Name: 
-- Module Name: TB_4_RCA - Behavioral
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

entity TB_4_RCA is
--  Port ( );
end TB_4_RCA;

architecture Behavioral of TB_4_RCA is
COMPONENT RCA_4
    PORT( A0, A1, A2, A3, B0, B1, B2, B3, C_in:IN STD_LOGIC;
          S0, S1, S2, S3, C_out:OUT STD_LOGIC);
END COMPONENT;
SIGNAL A0, A1, A2, A3, B0, B1, B2, B3, C_in : std_logic;
SIGNAL S0, S1, S2, S3, C_out                : std_logic;

begin
UUT: RCA_4 PORT MAP(
    A0 => A0, A1 => A1, A2 => A2, A3 => A3,
    B0 => B0, B1 => B1, B2 => B2, B3 => B3,
    C_in => C_in,
    S0 => S0, S1 => S1, S2 => S2, S3 => S3,
    C_out => C_out
);



PROCESS
BEGIN
    -- Test case 1: 1011 + 0010 = 1101, C_out = 0
    C_in <= '0';
    A3 <= '1'; A2 <= '0'; A1 <= '1'; A0 <= '1';  -- 1011
    B3 <= '0'; B2 <= '0'; B1 <= '1'; B0 <= '0';  -- 0010
    WAIT FOR 100 ns;

    -- Test case 2: 0101 + 1000 = 1101, C_out = 0
    A3 <= '0'; A2 <= '1'; A1 <= '0'; A0 <= '1';  -- 0101
    B3 <= '1'; B2 <= '0'; B1 <= '0'; B0 <= '0';  -- 1000
    WAIT FOR 100 ns;

    -- Test case 3: 1100 + 0110 = 0010, C_out = 1
    A3 <= '1'; A2 <= '1'; A1 <= '0'; A0 <= '0';  -- 1100
    B3 <= '0'; B2 <= '1'; B1 <= '1'; B0 <= '0';  -- 0110
    WAIT FOR 100 ns;

    -- Test case 4: 0011 + 1011 = 1110, C_out = 0
    A3 <= '0'; A2 <= '0'; A1 <= '1'; A0 <= '1';  -- 0011
    B3 <= '1'; B2 <= '0'; B1 <= '1'; B0 <= '1';  -- 1011
    WAIT FOR 100 ns;

    -- Test case 5: 1111 + 0001 = 0000, C_out = 1
    A3 <= '1'; A2 <= '1'; A1 <= '1'; A0 <= '1';  -- 1111
    B3 <= '0'; B2 <= '0'; B1 <= '0'; B0 <= '1';  -- 0001
    WAIT FOR 100 ns;

    -- Test case 6: 0100 + 0101 = 1001, C_out = 0
    A3 <= '0'; A2 <= '1'; A1 <= '0'; A0 <= '0';  -- 0100
    B3 <= '0'; B2 <= '1'; B1 <= '0'; B0 <= '1';  -- 0101
    WAIT FOR 100 ns;

    WAIT; -- Stop simulation
END PROCESS;


end Behavioral;

----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/14/2025 11:02:35 PM
-- Design Name: 
-- Module Name: TB_Register_Bank - Behavioral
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

entity TB_Register_Bank is
--  Port ( );
end TB_Register_Bank;

architecture Behavioral of TB_Register_Bank is
COMPONENT RegBank
    Port ( RegSel : in STD_LOGIC_VECTOR (2 downto 0);
       Clk : in STD_LOGIC;
       Reset : in STD_LOGIC;
       Data_IN : in STD_LOGIC_VECTOR(3 downto 0);
       Data_Bus_0 : out STD_LOGIC_VECTOR (3 downto 0);
       Data_Bus_1 : out STD_LOGIC_VECTOR (3 downto 0);
       Data_Bus_2 : out STD_LOGIC_VECTOR (3 downto 0);
       Data_Bus_3 : out STD_LOGIC_VECTOR (3 downto 0);
       Data_Bus_4 : out STD_LOGIC_VECTOR (3 downto 0);
       Data_Bus_5 : out STD_LOGIC_VECTOR (3 downto 0);
       Data_Bus_6 : out STD_LOGIC_VECTOR (3 downto 0);
       Data_Bus_7 : out STD_LOGIC_VECTOR (3 downto 0));
END COMPONENT;

SIGNAL Reg_EN: STD_LOGIC_VECTOR (2 downto 0);
SIGNAL Clk, Reset: STD_LOGIC;
SIGNAL MUX_Out, D0, D1, D2, D3, D4, D5, D6, D7: STD_LOGIC_VECTOR (3 downto 0);

begin
    UUT: RegBank
        port map (RegSel => Reg_EN,
                  Clk => Clk,
                  Reset => Reset,
                  Data_IN => MUX_Out,
                  Data_Bus_0 => D0,
                  Data_Bus_1 => D1,
                  Data_Bus_2 => D2,
                  Data_Bus_3 => D3,
                  Data_Bus_4 => D4,
                  Data_Bus_5 => D5,
                  Data_Bus_6 => D6,
                  Data_Bus_7 => D7);
                  
process begin
                      Clk <= '1';
                      wait for 10 ns;
                      Clk <='0';
                      wait for 10 ns;
                  end process;
                  
                  process begin
                      Reg_EN <= "010";
                      Reset <= '0';
                      MUX_Out <= "1010";
                      wait for 100ns;
                      
                      Reg_EN <= "010";
                      Reset <= '1';
                      MUX_Out <= "1010";
                      wait for 100ns;
                      
                      Reg_EN <= "011";
                      Reset <= '0';
                      MUX_Out <= "1110";
                      wait for 100ns;
                      
                      Reg_EN <= "110";
                      Reset <= '1';
                      MUX_Out <= "1011";
                      wait for 100ns;
                      
                      Reg_EN <= "000";
                      Reset <= '0';
                      MUX_Out <= "0010";
                      wait for 100ns;
                      
                      wait;
                  end process;                

end Behavioral;

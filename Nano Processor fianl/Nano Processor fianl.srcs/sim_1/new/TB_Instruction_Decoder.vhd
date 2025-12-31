----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/16/2025 11:23:21 AM
-- Design Name: 
-- Module Name: TB_Instruction_Decoder - Behavioral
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

entity TB_Instruction_Decoder is
--  Port ( );
end TB_Instruction_Decoder;

architecture Behavioral of TB_Instruction_Decoder is
component Instruction_decoder
    Port (
    Instruction_Code : in  STD_LOGIC_VECTOR(11 downto 0);
    Operation : out STD_LOGIC_VECTOR(1 downto 0);
    Register_Enabler : out STD_LOGIC_VECTOR(2 downto 0);
    Add_Sub_Select : out STD_LOGIC;
    Load_Selecter : out STD_LOGIC;
    Immediate_Value : out STD_LOGIC_VECTOR(3 downto 0);
    RegA_Address : out STD_LOGIC_VECTOR(2 downto 0);
    RegB_Address : out STD_LOGIC_VECTOR(2 downto 0);
    Jump_Address : out STD_LOGIC_VECTOR(2 downto 0)
);
end component;

signal instruction_code: std_logic_vector (11 downto 0);
signal operation: std_logic_vector (1 downto 0);
signal immediate_value: std_logic_vector (3 downto 0);
signal register_enabler, regA_address, regB_address, jump_address: std_logic_vector (2 downto 0);
signal add_sub_select, load_selecter: std_logic;
 
begin
    UUT: Instruction_Decoder
        port map (Instruction_Code => instruction_code,
                  Operation => operation,
                  Register_Enabler => register_enabler,
                  Add_Sub_Select => add_sub_select,
                  Load_Selecter => load_selecter,
                  Immediate_Value => immediate_value,
                  RegA_Address => regA_address,
                  RegB_Address => regB_address,
                  Jump_Address => jump_address);
                  
       process begin
        
       instruction_code <= "100010000100";
       WAIT FOR 100ns;
       
       instruction_code <= "100100000001";
       WAIT FOR 100ns;
              
       instruction_code <= "100110000111";
       WAIT FOR 100ns;
                     
       instruction_code <= "000010100011";
       WAIT FOR 100ns;
                            
        instruction_code <= "110010000111";
        WAIT FOR 100ns;
        
        instruction_code <= "001110010010";
        WAIT FOR 100ns;
                
        instruction_code <= "110000000011";
        WAIT FOR 100ns;
                        
        instruction_code <= "110000000111";
        WAIT FOR 100ns;
       
        WAIT;
        end process;        

end Behavioral;

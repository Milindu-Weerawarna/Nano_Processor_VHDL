library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Instruction_Decoder is
Port (
    Instruction_Code : in  STD_LOGIC_VECTOR(12 downto 0);
    Operation : out STD_LOGIC_VECTOR(2 downto 0);
    Register_Enabler : out STD_LOGIC_VECTOR(2 downto 0);
    Load_Selecter : out STD_LOGIC;
    Immediate_Value : out STD_LOGIC_VECTOR(3 downto 0);
    RegA_Address : out STD_LOGIC_VECTOR(2 downto 0);
    RegB_Address : out STD_LOGIC_VECTOR(2 downto 0);
    Jump_Address : out STD_LOGIC_VECTOR(2 downto 0)
);
end Instruction_Decoder;

architecture Behavioral of Instruction_Decoder is

begin
    -- Direct wiring for zero-delay paths (0 gates)
    Operation       <= Instruction_Code(12 downto 10);
    Immediate_Value <= Instruction_Code(3 downto 0); 
    Jump_Address    <= Instruction_Code(2 downto 0);
    
    -- Control signals (2 gates total)
    Load_Selecter <= Instruction_Code(12) OR Instruction_Code(11) OR Instruction_Code(10);
    
    
    
process(Instruction_Code)
        variable opcode : STD_LOGIC_VECTOR(2 downto 0);
        variable srcA, srcB : STD_LOGIC_VECTOR(2 downto 0);
    begin
        opcode := Instruction_Code(12 downto 10);
        srcA := Instruction_Code(6 downto 4);
        srcB := Instruction_Code(9 downto 7);
    
        -- Register Enabler: disabled for opcodes "110" and "101"
        if (opcode = "110" or opcode = "101") then
            Register_Enabler <= "000";
        else
            Register_Enabler <= srcB;
        end if;
    
        -- Swap srcA and srcB for opcode "011"
        if (opcode = "011") then
            RegA_Address <= srcB;
            RegB_Address <= srcA;
        else
            RegA_Address <= srcA;
            RegB_Address <= srcB;
        end if;
    end process;

    
    
           
end Behavioral;
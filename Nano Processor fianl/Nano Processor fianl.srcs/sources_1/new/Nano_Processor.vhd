LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY Nano_Processor IS
   PORT
   (
      Clk            : IN STD_LOGIC;
      Reset          : IN STD_LOGIC;
      Display        : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
      Zero_Flag      : OUT STD_LOGIC;
      Overflow_Flag  : OUT STD_LOGIC;
      Negative_Flag  : OUT STD_LOGIC := '0'
   );
END Nano_Processor;
ARCHITECTURE Behavioral OF Nano_Processor IS
   COMPONENT Instruction_Decoder
      PORT
      (
         Instruction_Code  : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
         Operation         : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
         Register_Enabler  : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
         Add_Sub_Select    : OUT STD_LOGIC;
         Load_Selecter     : OUT STD_LOGIC;
         Immediate_Value   : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
         RegA_Address      : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
         RegB_Address      : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
         Jump_Address      : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
      );
   END COMPONENT;
   COMPONENT Add_Sub_Unit
      PORT
      (
         RegA      : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         RegB      : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         Sel       : IN STD_LOGIC;
         Output    : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Overflow  : OUT STD_LOGIC;
         Zero      : OUT STD_LOGIC;
         Negative  : OUT STD_LOGIC
      );
   END COMPONENT;
   COMPONENT Adder_3_bit
      PORT
      (
         Input   : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
         Output  : OUT STD_LOGIC_VECTOR (2 DOWNTO 0)
      );
   END COMPONENT;
   COMPONENT Program_Counter_3_bits
      PORT
      (
         In_Address   : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
         Reset        : IN STD_LOGIC;
         Clk          : IN STD_LOGIC;
         Out_Address  : OUT STD_LOGIC_VECTOR (2 DOWNTO 0) := "000"
      );
   END COMPONENT;
   COMPONENT Program_ROM
      PORT
      (
         Address          : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
         Intruction_Code  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0)
      );
   END COMPONENT;
   COMPONENT Mux_8_way_4_bit
      PORT
      (
         in0     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         in1     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         in2     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         in3     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         in4     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         in5     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         in6     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         in7     : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         RegSel  : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
         Output  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
      );
   END COMPONENT;
   COMPONENT Mux_2_way_3_bit
      PORT
      (
         Incremented_addr  : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
         Jump_to_addr      : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
         Jump_flag         : IN STD_LOGIC;
         Out_addr          : OUT STD_LOGIC_VECTOR (2 DOWNTO 0)
      );
   END COMPONENT;
   COMPONENT mux_2_way_4_bit
      PORT
      (
         immediate_value  : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         input_num        : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
         load_select      : IN STD_LOGIC;
         out_to_reg_bank  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
      );
   END COMPONENT;
   COMPONENT RegBank
      PORT
      (
         RegSel      : IN STD_LOGIC_VECTOR (2 DOWNTO 0);
         Clk         : IN STD_LOGIC;
         Reset       : IN STD_LOGIC;
         Data_IN     : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
         Data_Bus_0  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Data_Bus_1  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Data_Bus_2  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Data_Bus_3  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Data_Bus_4  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Data_Bus_5  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Data_Bus_6  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
         Data_Bus_7  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
      );
   END COMPONENT;
   SIGNAL Add_Sub_Select, Load_Selecter, Jump_Flag, zero_f : STD_LOGIC;
   SIGNAL Curr_Address, ROM_Address, Register_Enabler, RegA_Address, RegB_Address, Jump_Address : STD_LOGIC_VECTOR (2 DOWNTO 0);
   SIGNAL Data_Bus_0, Data_Bus_1, Data_Bus_2, Data_Bus_3, Data_Bus_4, Data_Bus_5, Data_Bus_6, Data_Bus_7 : STD_LOGIC_VECTOR(3 DOWNTO 0) := "0000";
   SIGNAL Instruction_Code : STD_LOGIC_VECTOR (11 DOWNTO 0);
   SIGNAL Operation : STD_LOGIC_VECTOR(1 DOWNTO 0);
   SIGNAL Immediate_Value, Add_Sub_Unit_Output, Reg_Bank_Input : STD_LOGIC_VECTOR (3 DOWNTO 0);
   SIGNAL RegA_Value, RegB_Value : STD_LOGIC_VECTOR(3 DOWNTO 0);
   SIGNAL Adder_Output : STD_LOGIC_VECTOR(2 DOWNTO 0);
BEGIN
   Program_Counter : Program_Counter_3_bits
   PORT MAP
   (
      In_Address   => Curr_Address,
      Reset        => Reset,
      Clk          => Clk,
      Out_Address  => ROM_Address
   );
   Program_ROM0 : Program_ROM
   PORT MAP
   (
      Address          => ROM_Address,
      Intruction_Code  => Instruction_Code
   );
   Jump_Flag <= '1' WHEN (RegB_Value = "0000" AND Operation = "11") ELSE '0';
   Mux2Way3Bit : Mux_2_way_3_bit
   PORT MAP
   (
      Incremented_addr  => Adder_Output,
      Jump_to_addr      => Jump_Address,
      Jump_flag         => Jump_Flag,
      Out_addr          => Curr_Address
   );
   Instrucion_Decoder0 : Instruction_Decoder
   PORT MAP
   (
      Instruction_Code  => Instruction_Code,
      Operation         => Operation,
      Register_Enabler  => Register_Enabler,
      Add_Sub_Select    => Add_Sub_Select,
      Load_Selecter     => Load_Selecter,
      Immediate_Value   => Immediate_Value,
      RegA_Address      => RegA_Address,
      RegB_Address      => RegB_Address,
      Jump_Address      => Jump_Address
   );
   Mux8way4bitA : Mux_8_way_4_bit
   PORT MAP
   (
      in0     => Data_Bus_0,
      in1     => Data_Bus_1,
      in2     => Data_Bus_2,
      in3     => Data_Bus_3,
      in4     => Data_Bus_4,
      in5     => Data_Bus_5,
      in6     => Data_Bus_6,
      in7     => Data_Bus_7,
      RegSel  => RegA_Address,
      Output  => RegA_Value
   );
   Mux8way4bitB : Mux_8_way_4_bit
   PORT MAP
   (
      in0     => Data_Bus_0,
      in1     => Data_Bus_1,
      in2     => Data_Bus_2,
      in3     => Data_Bus_3,
      in4     => Data_Bus_4,
      in5     => Data_Bus_5,
      in6     => Data_Bus_6,
      in7     => Data_Bus_7,
      RegSel  => RegB_Address,
      Output  => RegB_Value
   );
   ALU_Unit : Add_Sub_Unit
   PORT MAP
   (
      RegA      => RegA_Value,
      RegB      => RegB_Value,
      Sel       => Add_Sub_Select,
      Output    => Add_Sub_Unit_Output,
      Overflow  => Overflow_Flag,
      Zero      => zero_f,
      Negative  => Negative_Flag
   );
   Zero_Flag <= '0' WHEN (Jump_Flag = '1') ELSE zero_f;
   Mux2Way4Bit : mux_2_way_4_bit
   PORT MAP
   (
      immediate_value  => Immediate_Value,
      input_num        => Add_Sub_Unit_Output,
      load_select      => Load_Selecter,
      out_to_reg_bank  => Reg_Bank_Input
   );
   Register_Bank : RegBank
   PORT MAP
   (
      RegSel      => Register_Enabler,
      Clk         => Clk,
      Reset       => Reset,
      Data_IN     => Reg_Bank_Input,
      Data_Bus_0  => Data_Bus_0,
      Data_Bus_1  => Data_Bus_1,
      Data_Bus_2  => Data_Bus_2,
      Data_Bus_3  => Data_Bus_3,
      Data_Bus_4  => Data_Bus_4,
      Data_Bus_5  => Data_Bus_5,
      Data_Bus_6  => Data_Bus_6,
      Data_Bus_7  => Data_Bus_7
   );
   Adder : Adder_3_bit
   PORT MAP
   (
      Input   => ROM_Address,
      Output  => Adder_Output
   );
   Display <= Data_Bus_7;
END Behavioral;

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY mux_2_way_4_bit IS
   PORT
   (
      immediate_value  : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
      input_num        : IN STD_LOGIC_VECTOR (3 DOWNTO 0);
      load_select      : IN STD_LOGIC;
      out_to_reg_bank  : OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
   );
END mux_2_way_4_bit;
ARCHITECTURE Behavioral OF mux_2_way_4_bit IS
BEGIN
   out_to_reg_bank <= input_num WHEN (load_select = '1') ELSE immediate_value;
END behavioral;

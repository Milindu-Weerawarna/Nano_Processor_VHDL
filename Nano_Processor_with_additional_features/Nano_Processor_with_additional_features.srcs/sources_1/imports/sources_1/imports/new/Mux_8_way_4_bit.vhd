LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY Mux_8_way_4_bit IS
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
END Mux_8_way_4_bit;
ARCHITECTURE Behavioral OF Mux_8_way_4_bit IS
BEGIN
   PROCESS (RegSel, in0, in1, in2, in3, in4, in5, in6, in7)
   BEGIN
      CASE RegSel IS
         WHEN "000" => Output <= in0;
         WHEN "001" => Output <= in1;
         WHEN "010" => Output <= in2;
         WHEN "011" => Output <= in3;
         WHEN "100" => Output <= in4;
         WHEN "101" => Output <= in5;
         WHEN "110" => Output <= in6;
         WHEN "111" => Output <= in7;
         WHEN OTHERS => Output <= (OTHERS => '0');
      END CASE;
   END PROCESS;
END Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity TB_Nanoprocessor is
end TB_Nanoprocessor;

architecture Behavioral of TB_Nanoprocessor is

    -- Component declaration of the Unit Under Test (UUT)
    component Nano_Processor
        Port (
            Clk            : in  STD_LOGIC;
            Reset          : in  STD_LOGIC;
            Display        : out STD_LOGIC_VECTOR (3 downto 0);
            Zero_Flag      : out STD_LOGIC;
            Overflow_Flag  : out STD_LOGIC;
            Negative_Flag  : out STD_LOGIC;
            Equal          : out STD_LOGIC;
            Greater        : out STD_LOGIC;
            Lesser         : out STD_LOGIC
        );
    end component;

    -- Internal signals to connect to UUT
    signal Clk            : STD_LOGIC := '0';
    signal Reset          : STD_LOGIC := '1';
    signal Display_tb        : STD_LOGIC_VECTOR (3 downto 0);
    signal Zero_Flag_tb      : STD_LOGIC;
    signal Overflow_Flag_tb  : STD_LOGIC;
    signal Negative_Flag_tb  : STD_LOGIC;
    signal Equal_tb          : STD_LOGIC;
    signal Greater_tb        : STD_LOGIC;
    signal Lesser_tb         : STD_LOGIC;

    -- Clock period
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    UUT: Nano_Processor
        port map (
            Clk           => Clk,
            Reset         => Reset,
            Display       => Display_tb,
            Zero_Flag     => Zero_Flag_tb,
            Overflow_Flag => Overflow_Flag_tb,
            Negative_Flag => Negative_Flag_tb,
            Equal         => Equal_tb,
            Greater       => Greater_tb,
            Lesser        => Lesser_tb
        );

           process begin 
               Clk <= not Clk; 
               wait for 25 ns;        
           end process; 
           
           process begin
               Reset <= '1';
               wait for 100 ns;
               
               Reset <= '0';
               wait for 2000 ns;
               
               Reset <= '1';
               wait;
           end process;

end Behavioral;

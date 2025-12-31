----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/18/2025 03:31:02 PM
-- Design Name: 
-- Module Name: ALU - Behavioral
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

entity ALU is
    port (RegA : in STD_LOGIC_VECTOR (3 downto 0);
          RegB : in STD_LOGIC_VECTOR (3 downto 0);
          Operation: in STD_LOGIC_VECTOR (2 downto 0);
          Output : out STD_LOGIC_VECTOR (3 downto 0);
          Overflow : out STD_LOGIC;
          Zero : out STD_LOGIC;
          Negative: out STD_LOGIC;
          equal   : OUT STD_LOGIC;
          greater : OUT STD_LOGIC;
          lesser  : OUT STD_LOGIC);
end ALU;

architecture Behavioral of ALU is

    COMPONENT Add_Sub_Unit
        Port (
            RegA     : in  STD_LOGIC_VECTOR (3 downto 0);
            RegB     : in  STD_LOGIC_VECTOR (3 downto 0);
            Sel      : in  STD_LOGIC;
            Output   : out STD_LOGIC_VECTOR (3 downto 0);
            Overflow : out STD_LOGIC;
            Zero     : out STD_LOGIC;
            Negative : out STD_LOGIC
        );
    end COMPONENT;

    COMPONENT Comp_4_bit
        PORT (
            num1    : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
            num2    : IN  STD_LOGIC_VECTOR (3 DOWNTO 0);
            En      : IN  STD_LOGIC;
            equal   : OUT STD_LOGIC;
            greater : OUT STD_LOGIC;
            lesser  : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT Multiplier_2
        Port (
            RegA     : in  STD_LOGIC_VECTOR (3 downto 0);
            RegB     : in  STD_LOGIC_VECTOR (3 downto 0);
            Output   : out STD_LOGIC_VECTOR (3 downto 0);
            Overflow : out STD_LOGIC;
            Zero     : out STD_LOGIC;
            Negative : out STD_LOGIC
        );
    end COMPONENT;

    -- Internal signals for outputs
    signal add_out, sub_out, neg_out, mul_out : STD_LOGIC_VECTOR(3 downto 0);
    signal ov_add, ov_sub, ov_neg, ov_mul     : STD_LOGIC;
    signal z_add, z_sub, z_neg, z_mul         : STD_LOGIC;
    signal n_add, n_sub, n_neg, n_mul         : STD_LOGIC;
    signal comp_enabler: STD_LOGIC;
    signal eq, gt, ls : STD_LOGIC;

begin


    -- ADD
    ADD_UNIT : Add_Sub_Unit
        port map (
            RegA     => RegA,
            RegB     => RegB,
            Sel      => operation(1),  -- 0 for ADD
            Output   => add_out,
            Overflow => ov_add,
            Zero     => z_add,
            Negative => n_add
        );


    -- MUL
    MUL_UNIT : Multiplier_2
        port map (
            RegA     => RegA,
            RegB     => RegB,
            Output   => mul_out,
            Overflow => ov_mul,
            Zero     => z_mul,
            Negative => n_mul
        );

    comp_enabler <= operation(2) AND operation(0) AND (NOT operation(1)); 

    -- COMP
    COMP_UNIT : Comp_4_bit
        port map (
            num1    => RegB,
            num2    => RegA,
            En      => comp_enabler,
            equal   => equal,
            greater => greater,
            lesser  => lesser
        );

        -- Process to select operation
        process(Operation, add_out, sub_out, neg_out, mul_out,
                ov_add, ov_sub, ov_neg, ov_mul,
                z_add, z_sub, z_neg, z_mul,
                n_add, n_sub, n_neg, n_mul)
        begin
            -- Default outputs
            Output <= (others => '0');
            Overflow <= '0';
            Zero <= '0';
            Negative <= '0';
            
            case Operation is
                when "001" | "010" | "011" =>  -- ADD/SUB/NEG
                    Output <= add_out;
                    Overflow <= ov_add;
                    Zero <= z_add;
                    Negative <= n_add;
                    
                when "100" =>  -- MUL
                    Output <= mul_out;
                    Overflow <= ov_mul;
                    Zero <= z_mul;
                    Negative <= n_mul;
                    
                when others => 

                end case;
                
               end process;

end Behavioral;

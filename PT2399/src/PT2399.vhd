LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
use IEEE.math_real.all;
use IEEE.electrical_systems.all; --models VHDL-AMS

ENTITY PT2399 IS
PORT ( 
         VCO   : in std_logic;
		 CLK   : in std_logic;
	  OP1_IN   : in std_logic;
	  OP2_IN   : in std_logic;
	  LPF1_IN  : in std_logic;
	  LPF2_IN  : in std_logic;
	  OP1_OUT  : out std_logic;
	  OP2_OUT  : out std_logic;
	  LPF1_OUT : out std_logic;
	  LPF2_OUT : out std_logic;
	  CLK_O    : out std_logic;
	   );
END PT2399;
ARCHITECTURE behavior OF PT2399 IS
    SIGNAL ...... : std_logic;
	
	COMPONENT OP1 IS
		PORT( OP1_IN, OP1_IN_P : IN STD_LOGIC;
			           OP1_OUT : OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT OP2 IS
		PORT( OP2_IN, OP2_IN_P : IN STD_LOGIC;
			           OP2_OUT : OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT LPF1 IS
		PORT( LPF1_IN, LPF1_IN_P : IN STD_LOGIC;
			            LPF1_OUT : OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT LPF2 IS
		PORT( LPF2_IN, LPF2_IN_P : IN STD_LOGIC;
			            LPF2_OUT : OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT COMP IS
		PORT( COMP_IN, COMP_IN_P : IN STD_LOGIC;
			            COMP_OUT : OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT RAM_44K IS
		PORT(RAM_ADDR: in std_logic_vector(12 downto 0); -- Address to write/read RAM
             RAM_MI: in std_logic_vector(7 downto 0); -- Data to write into RAM
			 RAM_MO: out std_logic_vector(7 downto 0) -- Data output of RAM
             RAM_WR: in std_logic; -- Write enable 
             RAM_CLOCK: in std_logic; -- clock input for RAM
             );
	END COMPONENT;
	
	COMPONENT MODU IS
		PORT( DO0, OP1_IN : IN STD_LOGIC;
			          CC0 : OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT DEM IS
		PORT( DO1, OP2_IN : IN STD_LOGIC;
			          CC1 : OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT DELAY_LINE IS
		PORT(DI: in std_logic_vector(12 downto 0); -- Address to write/read RAM
             DO0: out std_logic; -- Data to write into RAM
			 DO1: out std_logic; -- Data output of RAM
             AUTO_RESET: in std_logic; -- Write enable 
             CLK: in std_logic; -- clock input for RAM
             );
	END COMPONENT;
	
	BEGIN
      op1 : OP1
      PORT MAP(OP1_IN => OP1_IN,
               b =>INB,
               sum => s1,
               carry_out => s2);
			   
begin

uut: PT2399  
  generic map (
    max_count => 50000000 --needs to be updated at some point
  )
  port map(
    clk       => clk,
    reset     => reset,
    output    => output
  );
	
END behavior;


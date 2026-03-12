-- ----------------------------------------------------------------------------
-- Smart High-Level Synthesis Tool Version 2025.1
-- Copyright (c) 2015-2025 Microchip Technology Inc. All Rights Reserved.
-- For support, please visit https://onlinedocs.microchip.com/v2/keyword-lookup?keyword=techsupport&redirect=true&version=latest.
-- Date: Fri Feb  6 13:25:59 2026
-- ----------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;


entity ALU_top_vhdl is
port (
	                clk	:	in	std_logic;
	              reset	:	in	std_logic;
	              start	:	in	std_logic;
	              ready	:	out	std_logic;
	             finish	:	out	std_logic;
	            a_clken	:	out	std_logic;
	        a_read_en_a	:	out	std_logic;
	        a_address_a	:	out	std_logic_vector(6 downto 0);
	      a_read_data_a	:	in	std_logic_vector(31 downto 0);
	        a_read_en_b	:	out	std_logic;
	        a_address_b	:	out	std_logic_vector(6 downto 0);
	      a_read_data_b	:	in	std_logic_vector(31 downto 0);
	            b_clken	:	out	std_logic;
	        b_read_en_a	:	out	std_logic;
	        b_address_a	:	out	std_logic_vector(6 downto 0);
	      b_read_data_a	:	in	std_logic_vector(31 downto 0);
	        b_read_en_b	:	out	std_logic;
	        b_address_b	:	out	std_logic_vector(6 downto 0);
	      b_read_data_b	:	in	std_logic_vector(31 downto 0);
	       result_clken	:	out	std_logic;
	  result_write_en_a	:	out	std_logic;
	result_write_data_a	:	out	std_logic_vector(63 downto 0);
	   result_read_en_a	:	out	std_logic;
	   result_address_a	:	out	std_logic_vector(6 downto 0);
	 result_read_data_a	:	in	std_logic_vector(63 downto 0);
	  result_write_en_b	:	out	std_logic;
	result_write_data_b	:	out	std_logic_vector(63 downto 0);
	   result_read_en_b	:	out	std_logic;
	   result_address_b	:	out	std_logic_vector(6 downto 0);
	 result_read_data_b	:	in	std_logic_vector(63 downto 0)
);

-- Put your code here ... 

end ALU_top_vhdl;

architecture behavior of ALU_top_vhdl is

component ALU_top
port (
	                clk	:	in	std_logic;
	              reset	:	in	std_logic;
	              start	:	in	std_logic;
	              ready	:	out	std_logic;
	             finish	:	out	std_logic;
	            a_clken	:	out	std_logic;
	        a_read_en_a	:	out	std_logic;
	        a_address_a	:	out	std_logic_vector(6 downto 0);
	      a_read_data_a	:	in	std_logic_vector(31 downto 0);
	        a_read_en_b	:	out	std_logic;
	        a_address_b	:	out	std_logic_vector(6 downto 0);
	      a_read_data_b	:	in	std_logic_vector(31 downto 0);
	            b_clken	:	out	std_logic;
	        b_read_en_a	:	out	std_logic;
	        b_address_a	:	out	std_logic_vector(6 downto 0);
	      b_read_data_a	:	in	std_logic_vector(31 downto 0);
	        b_read_en_b	:	out	std_logic;
	        b_address_b	:	out	std_logic_vector(6 downto 0);
	      b_read_data_b	:	in	std_logic_vector(31 downto 0);
	       result_clken	:	out	std_logic;
	  result_write_en_a	:	out	std_logic;
	result_write_data_a	:	out	std_logic_vector(63 downto 0);
	   result_read_en_a	:	out	std_logic;
	   result_address_a	:	out	std_logic_vector(6 downto 0);
	 result_read_data_a	:	in	std_logic_vector(63 downto 0);
	  result_write_en_b	:	out	std_logic;
	result_write_data_b	:	out	std_logic_vector(63 downto 0);
	   result_read_en_b	:	out	std_logic;
	   result_address_b	:	out	std_logic_vector(6 downto 0);
	 result_read_data_b	:	in	std_logic_vector(63 downto 0)
);
end component;

begin


ALU_top_inst : ALU_top
port map (
	                clk	=>	clk,
	              reset	=>	reset,
	              start	=>	start,
	              ready	=>	ready,
	             finish	=>	finish,
	            a_clken	=>	a_clken,
	        a_read_en_a	=>	a_read_en_a,
	        a_address_a	=>	a_address_a,
	      a_read_data_a	=>	a_read_data_a,
	        a_read_en_b	=>	a_read_en_b,
	        a_address_b	=>	a_address_b,
	      a_read_data_b	=>	a_read_data_b,
	            b_clken	=>	b_clken,
	        b_read_en_a	=>	b_read_en_a,
	        b_address_a	=>	b_address_a,
	      b_read_data_a	=>	b_read_data_a,
	        b_read_en_b	=>	b_read_en_b,
	        b_address_b	=>	b_address_b,
	      b_read_data_b	=>	b_read_data_b,
	       result_clken	=>	result_clken,
	  result_write_en_a	=>	result_write_en_a,
	result_write_data_a	=>	result_write_data_a,
	   result_read_en_a	=>	result_read_en_a,
	   result_address_a	=>	result_address_a,
	 result_read_data_a	=>	result_read_data_a,
	  result_write_en_b	=>	result_write_en_b,
	result_write_data_b	=>	result_write_data_b,
	   result_read_en_b	=>	result_read_en_b,
	   result_address_b	=>	result_address_b,
	 result_read_data_b	=>	result_read_data_b
);


end behavior;


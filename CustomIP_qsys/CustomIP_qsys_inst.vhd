	component CustomIP_qsys is
		port (
			clk_clk       : in  std_logic                    := 'X'; -- clk
			ledout_ledout : out std_logic_vector(9 downto 0)         -- ledout
		);
	end component CustomIP_qsys;

	u0 : component CustomIP_qsys
		port map (
			clk_clk       => CONNECTED_TO_clk_clk,       --    clk.clk
			ledout_ledout => CONNECTED_TO_ledout_ledout  -- ledout.ledout
		);


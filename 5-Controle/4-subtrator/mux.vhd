library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MUX is
    generic(
        N: integer := 3
    );
    port(
        in0, in1 : in std_logic_vector(N downto 0);
        sel: in std_logic;
        saida: out std_logic_vector(N downto 0)
    );
end MUX;

architecture mux2_1 of MUX is
begin
    saida <= in0 when (sel = '0') else in1;
end mux2_1;
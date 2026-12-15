library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity somador is
    generic(N: integer := 7);
    port(
        cin: in std_logic;
        in1, in2: in std_logic_vector(N downto 0);
        saida: out std_logic_vector(N downto 0)
    );
end somador;

architecture estrutura of somador is 
begin
    saida <= std_logic_vector(unsigned(in1) + unsigned(in2) + unsigned'(0 => cin));
end estrutura;
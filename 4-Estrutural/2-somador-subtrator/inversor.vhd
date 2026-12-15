library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity inversor is
    generic(N : integer := 7);
    port(
        enable: in std_logic;
        entrada: in std_logic_vector(N downto 0);
        saida: out std_logic_vector(N downto 0)
    );
end inversor;

architecture estrutura of inversor is
begin
    saida <= entrada when (enable = '0') else (not entrada);
end estrutura;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity somador is
    generic(
        N: integer := 3
    );
    port(
        A, B: in std_logic_vector(N downto 0);
        cin: in std_logic;
        soma: out std_logic_vector(N downto 0)
    );
end somador;

architecture somador_cin of somador is
    -- Converte o bit 'cin' em um vetor unsigned de 1 bit para somar
    signal cin_u : unsigned(0 downto 0);
begin
    cin_u(0) <= cin;
    soma <= std_logic_vector(unsigned(A) + unsigned(B) + cin_u);
end somador_cin;
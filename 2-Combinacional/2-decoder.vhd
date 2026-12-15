-- Projetar um decodificador binário de 2 entradas para 4 saídas (2 -> 4) com sinal de habilitação (enable — en).
-- Quando en = '0', todas as saídas devem permanecer em '0'.
-- Quando en = '1', apenas o bit da saída correspondente ao índice binário indicado por a (de 2 bits) deve ir para '1'.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decoder is
    port(
    entrada: in std_logic_vector(1 downto 0);
    enable: in std_logic;
    saida: out std_logic_vector(3 downto 0)
    );
end decoder;

architecture decodificador of decoder is
begin
    saida: "0000" when (enable = '0') else
            "0001" when (entrada = "00") else
            "0010" when (entrada = "01") else
            "0100" when (entrada = "10") else
            "1000"
end decodificador;
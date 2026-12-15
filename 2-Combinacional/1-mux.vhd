-- Projetar um multiplexador (MUX) 4 para 1 de 1 bit. 
-- Ele recebe 4 entradas de dados (a0, a1, a2, a3) e um sinal seletor de 2 bits (s). 
-- Dependendo do valor binário de s, apenas uma das quatro entradas deve ser roteada para a saída y.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MUX is
    port(
        a0, a1, a2, a3: in std_logic;
        s: in std_logic_vector(1 downto 0);
        y: out std_logic
    );
end MUX;

architecture multiplexador of MUX is
begin
    y <= a0 when (s == "00") else
        a1 when (s = "01") else
        a2 when (s = "10") else
        a3;
end multiplexador;
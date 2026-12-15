-- Escreva um código VHDL completo (library, entity e architecture) para um circuito que:
-- receba dois barramentos sem sinal A e B de 8 bits (std_logic_vector) 
-- e produza duas saídas de 8 bits: SOMA ($A + B$) e SUB ($A - B$)

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity A2E1 is
    port(
        A, B: in std_logic_vector(7 downto 0);
        SOMA, SUB: out std_logic_vector(7 downto 0)
    );
end A2E1;

architecture soma_sub of A2E1 is
begin
    -- Converte A e B para unsigned, soma e converte o resultado para std_logic_vector
    SOMA <= std_logic_vector(unsigned(A) + unsigned(B));
    -- Converte A e B para unsigned, subtrai e converte o resultado para std_logic_vector
    SUB <= std_logic_vector(unsigned(A) - unsigned(B));
end soma_sub;
-- Projetar um codificador de prioridade (priority encoder) de 4 entradas de requisição (r(3 downto 0)).
-- O circuito deve identificar qual é a entrada ativa ('1') de maior índice (maior prioridade) e 
-- informar seu número em binário na saída Opcode de 2 bits.
--  Caso nenhuma requisição esteja ativa (r = "0000"), pcode deve indicar "00" 
-- (nota: em circuitos reais costuma-se adicionar um bit extra valid, mas aqui seguimos exatamente a entidade do slide 8).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity encoder is
    port(
        entrada: in std_logic_vector(3 downto 0);
        opcode: out std_logic_vector(1 downto 0)
    );
end encoder;

architecture codificador of encoder is
begin
    opcode <= "11" when (entrada(3) = '1') else
            "10" when (entrada(2) = '1') else
            "01" when (entrada(1) = '1') else
            "00"
end codificador;
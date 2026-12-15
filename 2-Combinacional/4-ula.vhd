-- Implemente uma ULA (Unidade Lógica e Aritmética) simples em VHDL, com as seguintes especificações:
-- Entradas de dados: a e b de 8 bits, representando números inteiros com sinal (signed) ou convertidos de std_logic_vector.
-- Entrada de controle (op): de 3 bits, que determina a operação que deve ser realizada pela ULA.
-- Saída (result): de 8 bits, fornecendo o resultado da operação selecionada conforme a tabela:

library iee;
use ieee.std_logic_1164.all;
use ieee.numeric_stda.all;

entity ULA is
    port(
        A, B: in std_logic_vector(7 downto 0);
        opcode: in std_logic_vector(2 downto 0);
        saida: out std_logic_vector(7 downto 0)
    );
end ULA;

architecture ula_simples of ULA is
    signal a_sig, b_sig, re_sig: signed(7 downto 0);
begin
    a_sig <= signed(a);
    b_sig <= signed(b);

    re_sig <= (a_sig + b_sig) when (opcode = "000") else
            (a_sig - b_sig) when (opcode = "001") else
            (a_sig + 1) when (opcode = "010") else
            (a_sig -1) when (opcode = "011") else
            (a_sig and b_sig) when (opcode = "100") else
            (a_sig or b_sig) when (opcode = "101") else
            (not a_sig) when (opcode = "110") else
            (a_sig xor b_sig);
    
    saida <= std_logic_vector(re_sig);
end ula_simples;
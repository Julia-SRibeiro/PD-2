-- Projete uma entidade chamada manipula_byte que:
-- receba um vetor entrada de 8 bits e 
-- gere uma saída saida de 8 bits onde: 
-- os 4 bits mais significativos de saida sejam a operação XOR bit a bit entre a metade superior e a metade inferior de entrada, e 
-- os 4 bits menos significativos de saida sejam preenchidos com "1010".

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity A2E2 is
    port(
        A: in std_logic_vector(7 downto 0);
        B: out std_logic_vector(7 downto 0);
    );
end A2E2;

architecture manipula_byte of A2E2 is
    signal AB: std_logic_vector(3 downto 0);
begin
    -- Calcula o XOR bit a bit entre os 4 bits superiores e os 4 inferiores
    AB <= A(7 downto 4) XOR A(3 downto 0);
    -- Concatena formando o vetor de 8 bits: bits 7..4 recebem AB, bits 3..0 recebem "1010"
    B <= AB & "1010";
end manipula_byte;
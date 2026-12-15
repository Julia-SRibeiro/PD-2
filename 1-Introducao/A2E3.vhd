-- Escreva o código VHDL de um circuito que possua: 
-- uma entrada dado_in de 16 bits e 
-- duas saídas:
-- byte_trocado (std_logic_vector(15 downto 0)): deve inverter a posição dos dois bytes da entrada 
-- (ou seja, os 8 bits inferiores passam a ser os 8 superiores, e vice-versa). 
-- limpo (std_logic_vector(15 downto 0)): deve ter todos os seus bits zerados utilizando a cláusula others.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity A2E3 is
    port(
        entrada: in std_logic_vector(15 downto 0);
        byte_trocado, limpo: out std_logic_vector(15 downto 0)
    );
end A2E3;

architecture manipula_bytes of A2E3 is
begin
    -- Concatena o byte inferior (7 downto 0) à esquerda do byte superior (15 downto 8)
    byte_trocado <= entrada(7 downto 0) & entrada(15 downto 8);
    -- Atribui '0' a todos os 16 bits usando others
    limpo <= (others => '0');
end manipula_bytes;
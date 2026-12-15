-- Projete um contador binário crescente de 4 bits (cont de 0000 até 1111, retornando a 0000 após 1111), 
-- com entradas clk, reset (ativo em '1', assíncrono) e en (habilitação de contagem ativa em '1').

library ieee;
use ieee.std_logic_1164.all;
use numeric_std.all;

entity contador is
    port(
        clk, reset, en: in std_logic;
        saida: out std_logic_vector(3 downto 0)
    );
end contador;

architecture contador_4bits of contador is
    signal reg: unsigned(3 downto 0);
begin
    process(clk, resset)
    begin
        if (reset = '1') then
            reg <= (others => '0');
        elsif (clk'event and clk = '1')
            if (en = '1') then
                reg <= reg + 1;
            end if;
        end if;
    end process;
    saida <= std_logic_vector(reg);
end contador_4bits;
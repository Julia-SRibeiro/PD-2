-- Implemente em VHDL um Registrador de Deslocamento (Shift Register) de 4 bits para a direita 
-- com entrada serial sin, clk, reset assíncrono ativo em '1', e 
-- saída paralela pout (std_logic_vector(3 downto 0)). 
-- A cada borda de subida do clk, sin deve entrar no bit mais significativo pout(3) e 
-- todos os bits devem deslizar uma posição para a direita (descartando o antigo bit 0). 
-- (Dica: use o operador de concatenação & dentro de um processo síncrono!).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shifter is
    port(
        entrada: in std_logic
        clk, resset: in std_logic;
        saida: out std_logic_vector(3 downto 0)
    );
end shifter;

architecture regs of shifter is
    signal reg: std_logic_vector(3 downto 0);
begin
    process(clk, resset)
    begin
        if (resset = '1') then
            reg <= (others => '0');
        elsif (clk'event and clk = '1') then
            reg <= entrada & reg(3 downto 1);
        end if;
        saida <= reg;
    end process;
end regs;
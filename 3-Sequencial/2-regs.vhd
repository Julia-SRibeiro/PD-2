-- Escreva o código VHDL de um Registrador de 8 bits com Carga Paralela (load) e Reset Síncrono Ativo em Nível Baixo (rst_n = '0').
-- Quando rst_n = '0' na borda de subida do clk, a saída q (std_logic_vector(7 downto 0)) deve ir para "00000000". 
-- Caso contrário, na borda de subida do clk, se load = '1', q recebe d (std_logic_vector(7 downto 0)); se load = '0', q mantém seu valor atual.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity regs is
    ports(
        entrada: in std_logic_vector(7 downto 0);
        clk, resset, load: in std_logic;
        saida: out std_logic_vector(7 downto 0)
    );
end regs;

architecture registrador of regis is
begin
    process(clk)
    begin
        if (clk'event and clk = '1') then
            if(resset = '0') then
                saida <= (others => '0');
            elsif (load = '1') then
                saida <= entrada;
            end if;
        end if;
    end process;
end registrador;
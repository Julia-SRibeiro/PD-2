-- Implemente em VHDL um componente chamado calculo_media que 
-- receba dois valores inteiros sem sinal X e Y de 8 bits (std_logic_vector(7 downto 0)) e 
-- forneça na saída MEDIA de 8 bits a divisão inteira $(X + Y) / 2$. 
-- (Dica: dividir um número binário sem sinal por 2 equivale a deslocá-lo 1 bit para a direita! Utilize numeric_std ou concatenação).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity A2E4 is
    port(
        X, Y: in std_logic_vector(7 downto 0);
        media: out std_logic_vector(7 downto 0)
    );
end A2E4;

architecture media of A2E4 is
begin
    media <= shift_right(unsigned(X) + unsigned(Y), 1);
end media;
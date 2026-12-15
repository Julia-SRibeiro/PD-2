library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg is
    generic(
        N: integer := 3
    );
    port(
        clk, reset, enable: in  std_logic;
        entrada: in  std_logic_vector(N downto 0);
        saida: out std_logic_vector(N downto 0)
    );
end reg;

architecture registrador of reg is
begin
    process(clk, reset)
    begin
        if (reset = '1') then
            saida <= (others => '0');
        elsif rising_edge(clk) then
            if (enable = '1') then
                saida <= entrada;
            end if;
        end if;
    end process;
end registrador;
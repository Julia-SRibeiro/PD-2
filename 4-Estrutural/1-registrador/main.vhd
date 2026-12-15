-- Suponha que você já possua o componente reg_n (registrador parametrizado de largura N visto na Seção 5). 
-- Escreva uma arquitetura estrutural chamada pipeline_16bits que receba 
-- uma entrada dado_in de 16 bits (std_logic_vector(15 downto 0)), clk, reset e en, e 
-- passe esse dado por dois estágios de registradores de 16 bits em série (ESTAGIO_1 e ESTAGIO_2) até chegar à 
-- saída dado_out de 16 bits.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity po_pipeline is
    generic(
        N: integer := 15
    );
    port(
        clk, reset, enable: in std_logic;
        entrada: in std_logic_vector(N downto 0);
        saida: out std_logic_vector(N downto 0)
    );
end po_pipeline;

architecture pipeline_16bits of po_pipeline is
    -- COMPONENTES
    component reg is
        generic(
            N: integer := 0
        );
        port(
            clk, reset, enable: in  std_logic;
            entrada: in  std_logic_vector(N downto 0);
            saida: out std_logic_vector(N downto 0)
        );
    end component;

    -- FIOS
    signal estagio12: std_logic_vector(N downto 0);
begin
    ESTAGIO_1: reg
        generic map(
            N => N
        )
        port map(
            clk => clk,
            reset => reset, 
            enable => enable,
            entrada => entrada,
            saida => estagio12
        );
    ESTAGIO_2: reg
        generic map(
            N => N
        )
        port map(
            clk => clk,
            reset => reset, 
            enable => enable,
            entrada => estagio12,
            saida => saida
        );
end pipeline_16bits;
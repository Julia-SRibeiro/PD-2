-- Escreva o código VHDL de um Detector de Borda de Subida de Botão (detector_pulso_mealy).
-- Máquina de Mealy de apenas 1 único estado (ou 2 estados, se preferir manter memória de liberação) 
-- mas faça uma FSM Mealy de 2 estados AGUARDANDO e ATIVO onde,
-- no estado AGUARDANDO, a saída pulso_inicio vai para '1' imediatamente assim que botao = '1', avançando para ATIVO na borda do clock, e 
-- no estado ATIVO pulso_inicio fica em '0' até que botao volte para '0'). 


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity botao is
    port(
        clk, reset: in std_logic;
        botao: in std_logic;
        pulso_inicio: out std_logic
    );
end botao;

architecture mealy of botao is
    type state is (AGUARDANDO, ATIVO);
    signal estado, prox_estado: state;
begin
    -- Sequencial: registrador de estado
    process(clk, reset)
    begin
        if(reset = '1') then
            estado <= AGUARDANDO;
        elsif (clk'event and clk = '1') then
            estado <= prox_estado;
        end if;
    end process;
    -- Combinacional: troca de estado e saida
    process(estado, botao)
    begin
        prox_estado <= estado;
        pulso_inicio <= '0';
        
        case estado is
            when AGUARDANDO =>
                if (botao = '1') then
                    pulso_inicio <= '1';
                    prox_estado <= ATIVO;
                end if;
            when ATIVO =>
                pulso_inicio <= '0';
                if (botao = '0') then
                    prox_estado <= AGUARDANDO;
                end if;
            end case;
    end process;
end mealy;
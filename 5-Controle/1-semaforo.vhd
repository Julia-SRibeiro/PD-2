-- Projete uma Máquina de Estados de Moore em VHDL para controlar um semáforo de trânsito simples com 3 estados cíclicos: VERDE, AMARELO e VERMELHO.
-- O sistema possui entradas clk, reset (assíncrono, leva ao estado VERMELHO) e timer_fim ('1' indica que o temporizador daquela luz acabou).
-- Enquanto timer_fim = '0', o semáforo permanece no estado atual. 
-- Quando timer_fim = '1', ele avança na borda do clock na ordem: VERMELHO -> VERDE -> AMARELO -> VERMELHO.
-- As saídas são três pinos de 1 bit: luz_vd, luz_am e luz_vm (apenas uma luz acesa por vez).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity semaforo is
    port(
        clk, reset: in std_logic;
        timer_fim: in std_logic;
        luz_vd, luz_am, luz_vm: out std_logic
    );
end semaforo;

architecture moore of semaforo is
    type state is (VERMELHO, AMARELO, VERDE);
    signal estado, prox_estado: state;
begin
    -- Processo Sequencial: Registrador de Estado
    process(clk, reset)
    begin
        if (reset = '1') then
            estado <= VERMELHO;
        elsif (clk'event and clk = '1') then
            estado <= prox_estado;
        end if
    end process;

    -- Processo Combinacional: Próximo Estado e Saídas Moore
    process(estado, timer_fim)
    begin
        prox_estado <= estado;
        luz_vd <= '0';
        luz_am <= '0';
        luz_vm <= '0';

            case estado is
                when VERMELHO =>
                    luz_vm <= '1';
                    if (timer_fim = '1') then
                        prox_estado <= VERDE
                    end if;
                when VERDE =>
                    luz_vd <= '1';
                    if (timer_fim = '1') then
                        prox_estado <= AMARELO
                    end if;
                when AMARELO =>
                    luz_am <= '1';
                    if (timer_fim = '1') then
                        prox_estado <= VERMELHO
                    end if;
            end case;
    end process;
end moore;
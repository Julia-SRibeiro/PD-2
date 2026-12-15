-- Escreva o código VHDL de uma Máquina de Moore chamada catraca_fsm que controla uma catraca de acesso com 2 estados (TRAVADA e LIBERADA):
-- Entradas: clk, reset (assíncrono, leva para TRAVADA), cartao_ok ('1' libera a catraca) e passou ('1' indica que a pessoa girou a catraca).
-- Saída: destravar ('0' no estado TRAVADA; '1' no estado LIBERADA).
-- Transições: Em TRAVADA, se cartao_ok = '1', vai para LIBERADA; caso contrário permanece em TRAVADA. 
-- Em LIBERADA, se passou = '1', retorna para TRAVADA; caso contrário permanece em LIBERADA.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity catraca is
    port(
        clk, reset: in std_logic;
        liberou, passou: in std_logic;
        trava: out std_logic
    );
end catraca;

architecture moore of catraca is
    type state is (TRAVADA, DESTRAVADA);
    signal estado, prox_estado: state; 
begin
    -- Sequencial
    process(clk, resset)
    begin
        if (reset = '1') then
            estado <= TRAVADA;
        elsif(clk'event and clk = '1') then
            estado <= prox_estado;
        end if;
    end process;
    -- Combinacional
    process(estado, liberou, passou)
    begin
        prox_estado <= estado;
        trava <= '0';

        case estado is
            when TRAVADA =>
                trava <= '0';
                if (liberou = '1') then
                    prox_estado <= DESTRAVADA;
                end if;
            when DESTRAVADA =>
                trava <= '1';
                if (passou ='1') then
                    prox_estado <= TRAVADA;
                end if;
        end case;
    end process;
end moore;
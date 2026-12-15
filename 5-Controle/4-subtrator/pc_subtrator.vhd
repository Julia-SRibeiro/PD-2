library ieee;
use ieee.std_logic_1164.all;

entity pc_subtrator is
    port(
        clk, reset                : in  std_logic;
        start                     : in  std_logic; -- Inicia a operação quando '1'
        en_A, en_B, en_C          : out std_logic; -- Habilitações dos registradores da PO
        sel_1, sel_2, cin         : out std_logic; -- Seletores de MUX e Carry-In da PO
        done                      : out std_logic  -- Indica conclusão da operação
    );
end pc_subtrator;

architecture moore_arch of pc_subtrator is
    type state_type is (ESPERA, CARGA, COMP2, SOMA_FINAL);
    signal state_reg, state_next : state_type;
begin
    -- Processo 1: Memória de Estado (Sequencial)
    process(clk, reset)
    begin
        if (reset = '1') then
            state_reg <= ESPERA;
        elsif rising_edge(clk) then
            state_reg <= state_next;
        end if;
    end process;

    -- Processo 2: Lógica de Próximo Estado e Saídas de Controle (Combinacional)
    process(state_reg, start)
    begin
        -- Valores padrão seguros (tudo desligado)
        state_next <= state_reg;
        en_A  <= '0';
        en_B  <= '0';
        en_C  <= '0';
        sel_1 <= '0';
        sel_2 <= '0';
        cin   <= '0';
        done  <= '0';

        case state_reg is
            when ESPERA =>
                if (start = '1') then
                    state_next <= CARGA;
                end if;

            when CARGA =>
                en_A       <= '1'; -- Carrega A_in em REG_A
                en_B       <= '1'; -- Carrega B_inv em REG_B (sel_2 já é '0')
                state_next <= COMP2;

            when COMP2 =>
                sel_1      <= '0'; -- MUX_1 seleciona ZEROS
                cin        <= '1'; -- Soma +1 para Complemento de 2
                sel_2      <= '1'; -- MUX_2 seleciona saída do somador
                en_B       <= '1'; -- Atualiza REG_B com (~B + 1)
                state_next <= SOMA_FINAL;

            when SOMA_FINAL =>
                sel_1      <= '1'; -- MUX_1 seleciona REG_A
                cin        <= '0'; -- Soma pura sem carry extra
                en_C       <= '1'; -- Grava resultado final em REG_C
                done       <= '1'; -- Sinaliza conclusão
                state_next <= ESPERA;
        end case;
    end process;
end moore_arch;
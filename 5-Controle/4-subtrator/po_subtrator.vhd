-- Diagrama 1

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity po_subtrator is
    generic(N: integer := 3);
    port(
        clk, reset: in std_logic;
        A_in, B_in: in std_logic_vector(N downto 0);
        en_A, en_B, en_C: in  std_logic;
        sel_1, sel_2, cin: in std_logic;
        C_out: out std_logic_vector(N downto 0)
    );
end po_subtrator;

architecture estrutural of po_subtrator is
    -- COMPONENTES
    component reg is
        generic(N: integer := 3);
        port(
            clk, reset, en: in std_logic;
            entrada: in std_logic_vector(N-1 downto 0);
            saida: out std_logic_vector(N-1 downto 0)
        );
    end component;

    component mux is
        generic(N: integer := 3);
        port(
            in0, in1: in std_logic_vector(N downto 0);
            sel: in std_logic;
            saida: out std_logic_vector(N downto 0)
        );
    end component;

    component somador is
        generic(N : integer := 3);
        port(
            op1, op2: in std_logic_vector(N downto 0);
            cin: in std_logic;
            soma: out std_logic_vector(N downto 0)
        );
    end component;

    -- FIOS
    signal regA_out, regB_in, regB_out: std_logic_vector(N downto 0);
    signal B_inv, mux1_out, soma_out: std_logic_vector(N downto 0);
    constant ZEROS: std_logic_vector(N downto 0) := (others => '0');

begin
    -- Inversor bit a bit para obter o Complemento de 1 de B_in
    B_inv <= not B_in;

    -- Instância 1: Registrador A (armazena o operando A_in)
    REG_A: reg
        generic map(N => N)
        port map(clk => clk, reset => reset, en => en_A, entrada => A_in, saida => regA_out);

    -- Instância 2: MUX_2 (escolhe entre B_inv na carga inicial ou soma_out no passo 1)
    MUX_2: mux2_1
        generic map(N => N)
        port map(in0 => B_inv, in1 => soma_out, sel => sel_2, saida => regB_in);

    -- Instância 3: Registrador B (armazena inicialmente ~B e depois ~B + 1)
    REG_B: reg
        generic map(N => N)
        port map(clk => clk, reset => reset, en => en_B, entrada => regB_in, saida => regB_out);

    -- Instância 4: MUX_1 (escolhe entre ZEROS no passo 1 ou regA_out no passo 2)
    MUX_1: mux2_1
        generic map(N => N)
        port map(in0 => ZEROS, in1 => regA_out, sel => sel_1, saida => mux1_out);

    -- Instância 5: Somador único reutilizado nos dois passos
    SOMA_UNIT: somador
        generic map(N => N)
        port map(op1 => mux1_out, op2 => regB_out, cin => cin, soma => soma_out);

    -- Instância 6: Registrador C (armazena o resultado final C = A - B)
    REG_C: reg
        generic map(N => N)
        port map(clk => clk, reset => reset, en => en_C, d => soma_out, q => C_out);

end estrutural;
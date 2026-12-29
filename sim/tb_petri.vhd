library ieee;
use ieee.std_logic_1164.all;

entity tb_petri is
end tb_petri;

architecture simulation of tb_petri is
    signal M, Vm, Vp, Pm, Pp, B, A, I : std_logic := '0';
    signal S : std_logic := '1';
    signal Clk, Rst : std_logic := '0';
    signal C0, C1, P0, P1 : std_logic;
begin
    dut : entity work.petri
        port map (
            M => M, Vm => Vm, Vp => Vp, Pm => Pm, Pp => Pp,
            B => B, A => A, I => I, S => S, Clk => Clk, Rst => Rst,
            C0 => C0, C1 => C1, P0 => P0, P1 => P1
        );

    stimulus : process
        procedure tick is
        begin
            Clk <= '0';
            wait for 5 ns;
            Clk <= '1';
            wait for 5 ns;
        end procedure;

        procedure check_outputs(
            constant speed_0, speed_1, incline_0, incline_1 : in std_logic;
            constant scenario : in string
        ) is
        begin
            assert C0 = speed_0 and C1 = speed_1 and
                   P0 = incline_0 and P1 = incline_1
                report scenario severity error;
        end procedure;
    begin
        -- Manual adjustments and presence-loss behavior.
        Rst <= '1'; tick;
        Rst <= '0'; M <= '1'; tick;
        M <= '0'; I <= '1'; tick;
        I <= '0'; Vp <= '1'; tick;
        check_outputs('1', '0', '0', '0', "manual: first speed");
        Vp <= '0'; Pp <= '1'; tick;
        check_outputs('1', '0', '1', '0', "manual: incline increment");
        Pp <= '0'; S <= '0'; tick;
        check_outputs('0', '0', '1', '0', "manual: speed stops, incline state holds");
        I <= '1'; tick;
        I <= '0'; tick;
        check_outputs('0', '0', '0', '0', "manual: finalized");

        -- Select high, then low, to exercise both intensity inputs.
        S <= '1'; Rst <= '1'; tick;
        Rst <= '0'; A <= '1'; tick;
        A <= '0'; B <= '1'; tick;
        B <= '0'; I <= '1'; tick;
        I <= '0';
        check_outputs('1', '0', '0', '0', "low: first state");
        for n in 1 to 15 loop tick; end loop;
        check_outputs('0', '1', '1', '0', "low: transition after 15 ticks");
        for n in 1 to 10 loop tick; end loop;
        check_outputs('0', '0', '0', '0', "low: transition after 10 more ticks");
        I <= '1'; tick;
        I <= '0'; tick;
        check_outputs('0', '0', '0', '0', "low: finalized");

        -- High profile: intended reduced intervals 10 + 15 + 10 + 5.
        Rst <= '1'; tick;
        Rst <= '0'; A <= '1'; tick;
        A <= '0'; I <= '1'; tick;
        I <= '0';
        check_outputs('1', '0', '0', '0', "high: first state");
        for n in 1 to 10 loop tick; end loop;
        check_outputs('0', '1', '1', '0', "high: 10-tick transition");
        for n in 1 to 15 loop tick; end loop;
        check_outputs('1', '1', '0', '1', "high: 15-tick transition");
        for n in 1 to 10 loop tick; end loop;
        check_outputs('1', '1', '1', '1', "high: next 10-tick transition");
        for n in 1 to 5 loop tick; end loop;
        check_outputs('0', '0', '0', '0', "high: final 5-tick transition");
        I <= '1'; tick;
        I <= '0'; tick;

        -- Presence loss on the same edge as a pending timed transition.
        Rst <= '1'; tick;
        Rst <= '0'; A <= '1'; tick;
        A <= '0'; I <= '1'; tick;
        I <= '0';
        for n in 1 to 9 loop tick; end loop;
        S <= '0'; tick;
        check_outputs('0', '0', '0', '0', "presence loss holds the automatic state");
        I <= '1'; tick;
        I <= '0'; tick;

        -- Simultaneous stop press and presence loss must keep the incline state.
        S <= '1'; Rst <= '1'; tick;
        Rst <= '0'; A <= '1'; tick;
        A <= '0'; I <= '1'; tick;
        I <= '0';
        for n in 1 to 10 loop tick; end loop;
        S <= '0'; I <= '1'; tick;
        I <= '0'; tick;
        check_outputs('0', '0', '1', '0', "presence loss has priority over stop press");
        I <= '1'; tick;
        I <= '0'; tick;
        check_outputs('0', '0', '0', '0', "presence-loss path finalized");

        -- Reset must win over an otherwise enabled stop transition.
        S <= '1'; Rst <= '1'; tick;
        Rst <= '0'; I <= '1'; tick;
        Rst <= '1';
        wait for 1 ns;
        check_outputs('0', '0', '0', '0', "asynchronous reset while clock is high");
        tick;
        Rst <= '0'; tick;
        check_outputs('1', '0', '0', '0', "reset priority allows a fresh start");
        I <= '0';

        assert false report "tb_petri completed" severity note;
        wait;
    end process;
end simulation;

`timescale 1ns/1ps

module four_switch_four_led_tb;

    // Testbench inputs
    reg sw1, sw2, sw3, sw4;

    // Testbench outputs
    wire led1, led1_en;
    wire led2, led2_en;
    wire led3, led3_en;
    wire led4, led4_en;
    wire onboard_led, onboard_led_en;

    // Instantiate the design
    four_switch_four_led uut (
        .sw1(sw1),
        .sw2(sw2),
        .sw3(sw3),
        .sw4(sw4),

        .led1(led1),
        .led1_en(led1_en),
        .led2(led2),
        .led2_en(led2_en),
        .led3(led3),
        .led3_en(led3_en),
        .led4(led4),
        .led4_en(led4_en),

        .onboard_led(onboard_led),
        .onboard_led_en(onboard_led_en)
    );

    integer i;

    initial begin

        // Generate waveform
        $dumpfile("dump.vcd");
        $dumpvars(0, four_switch_four_led_tb);

        $display("SW1 SW2 SW3 SW4 | LED1 LED2 LED3 LED4 | ONBOARD");

        // Test all 16 combinations
        for (i = 0; i < 16; i = i + 1) begin

            {sw1, sw2, sw3, sw4} = i;

            #10;

            $display("%b %b %b %b | %b %b %b %b | %b",
                sw1, sw2, sw3, sw4,
                led1, led2, led3, led4,
                onboard_led
            );

        end

        $finish;

    end

endmodule

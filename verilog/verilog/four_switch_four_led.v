module four_switch_four_led (

    input wire sw1,
    input wire sw2,
    input wire sw3,
    input wire sw4,

    output wire led1,
    output wire led1_en,

    output wire led2,
    output wire led2_en,

    output wire led3,
    output wire led3_en,

    output wire led4,
    output wire led4_en,

    output wire onboard_led,
    output wire onboard_led_en
);

    // Enable LED output buffers
    assign led1_en = 1'b1;
    assign led2_en = 1'b1;
    assign led3_en = 1'b1;
    assign led4_en = 1'b1;

    // Individual switch control
    assign led1 = ~sw1;
    assign led2 = ~sw2;
    assign led3 = ~sw3;
    assign led4 = ~sw4;

    // Enable onboard LED output
    assign onboard_led_en = 1'b1;

    // Onboard LED glows if any switch is pressed
    assign onboard_led = ~(sw1 & sw2 & sw3 & sw4);

endmodule

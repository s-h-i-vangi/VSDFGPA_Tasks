module top (
    output led_red,
    output led_blue,
    output led_green,
    input  hw_clk,
    output testwire
);

    wire clk;

    // Internal high-frequency oscillator
    SB_HFOSC #(
        .CLKHF_DIV("0b10")
    ) hfosc_inst (
        .CLKHFEN(1'b1),
        .CLKHFPU(1'b1),
        .CLKHF(clk)
    );

    // 32-bit counter
    reg [31:0] counter = 0;

    always @(posedge clk) begin
        counter <= counter + 1;
    end

    // RGB LED driver
    SB_RGBA_DRV #(
        .CURRENT_MODE("0b1"),
        .RGB0_CURRENT("0b000001"),
        .RGB1_CURRENT("0b000001"),
        .RGB2_CURRENT("0b000001")
    ) rgb_drv (
        .RGB0PWM(counter[23]),
        .RGB1PWM(counter[24]),
        .RGB2PWM(counter[25]),
        .RGBLEDEN(1'b1),
        .CURREN(1'b1),
        .RGB0(led_red),
        .RGB1(led_green),
        .RGB2(led_blue)
    );

    // Test signal output
    assign testwire = counter[26];

endmodule

`timescale 1ns/1ps

module elevator_controller_tb;

reg clk;
reg rst;
reg request;
reg [1:0] target_floor;

wire [1:0] current_floor;
wire moving_up;
wire moving_down;

top DUT(
    .clk(clk),
    .rst(rst),
    .request(request),
    .target_floor(target_floor),
    .current_floor(current_floor),
    .moving_up(moving_up),
    .moving_down(moving_down)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst = 1;
    request = 0;
    target_floor = 0;

    #20 rst = 0;

    // Move to Floor 3
    #10 target_floor = 2'd3;
    request = 1;
    #40 request = 0;

    // Move to Floor 1
    #20 target_floor = 2'd1;
    request = 1;
    #30 request = 0;

    #50 $finish;
end

initial
begin
    $dumpfile("elevator_controller.vcd");
    $dumpvars(0, elevator_controller_tb);
end

endmodule

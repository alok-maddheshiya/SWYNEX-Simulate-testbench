`timescale 1ns/1ps

module tb_digital_controller;
    reg  clk = 1'b0;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire output_y;

    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    always #5 clk = ~clk;

    reg [3:0] exp_vec [0:15];
    reg       exp_y   [0:15];
    integer   i;
    integer   errors = 0;

    initial begin
        exp_vec[0]  = 4'b0000; exp_y[0]  = 1'b0; // T01
        exp_vec[1]  = 4'b0001; exp_y[1]  = 1'b0; // T02
        exp_vec[2]  = 4'b0010; exp_y[2]  = 1'b0; // T03
        exp_vec[3]  = 4'b0011; exp_y[3]  = 1'b0; // T04
        exp_vec[4]  = 4'b0100; exp_y[4]  = 1'b0; // T05
        exp_vec[5]  = 4'b0101; exp_y[5]  = 1'b0; // T06
        exp_vec[6]  = 4'b0110; exp_y[6]  = 1'b0; // T07
        exp_vec[7]  = 4'b0111; exp_y[7]  = 1'b1; // T08
        exp_vec[8]  = 4'b1000; exp_y[8]  = 1'b0; // T09
        exp_vec[9]  = 4'b1001; exp_y[9]  = 1'b0; // T10
        exp_vec[10] = 4'b1010; exp_y[10] = 1'b0; // T11
        exp_vec[11] = 4'b1011; exp_y[11] = 1'b0; // T12
        exp_vec[12] = 4'b1100; exp_y[12] = 1'b0; // T13
        exp_vec[13] = 4'b1101; exp_y[13] = 1'b0; // T14
        exp_vec[14] = 4'b1110; exp_y[14] = 1'b0; // T15
        exp_vec[15] = 4'b1111; exp_y[15] = 1'b0; // T16

        reset = 1'b1; enable = 1'b0; input_a = 1'b0; input_b = 1'b0;
        @(posedge clk); #1;

        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = exp_vec[i];
            @(posedge clk); #1;
            if (output_y !== exp_y[i]) begin
                $display("FAIL T%02d: exp=%b got=%b", i+1, exp_y[i], output_y);
                errors = errors + 1;
            end else begin
                $display("PASS T%02d: rst=%b en=%b a=%b b=%b -> y=%b",
                         i+1, reset, enable, input_a, input_b, output_y);
            end
        end

        if (errors == 0)
            $display("SUMMARY: 16/16 VECTORS PASSED");
        else
            $display("SUMMARY: %0d ERRORS", errors);

        $finish;
    end
endmodule

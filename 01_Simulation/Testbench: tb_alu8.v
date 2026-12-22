`timescale 1ns/1ps
// Self-checking testbench for alu8 (uses a reference model, no waveform needed to pass/fail)
module tb_alu8;
    reg        clk = 0, rst_n = 0;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] y;
    wire       zero, carry;

    alu8 dut (.clk(clk), .rst_n(rst_n), .a(a), .b(b), .op(op),
              .y(y), .zero(zero), .carry(carry));

    always #5 clk = ~clk;   // 100 MHz

    reg [8:0] exp;
    integer i, errors = 0;

    function [8:0] model(input [7:0] ma, input [7:0] mb, input [2:0] mop);
        case (mop)
            3'd0: model = {1'b0, ma} + {1'b0, mb};
            3'd1: model = {1'b0, ma} - {1'b0, mb};
            3'd2: model = {1'b0, ma & mb};
            3'd3: model = {1'b0, ma | mb};
            3'd4: model = {1'b0, ma ^ mb};
            3'd5: model = {ma, 1'b0};
            3'd6: model = {2'b0, ma[7:1]};
            default: model = {1'b0, ~ma};
        endcase
    endfunction

    initial begin
        $dumpfile("alu8.vcd");
        $dumpvars(0, tb_alu8);
        a = 0; b = 0; op = 0;
        repeat (3) @(posedge clk);
        rst_n = 1;

        for (i = 0; i < 2000; i = i + 1) begin
            a  = $random;
            b  = $random;
            op = $random;
            exp = model(a, b, op);
            @(posedge clk);   // inputs captured
            #1;               // let registered outputs settle
            if (y !== exp[7:0] || carry !== exp[8] || zero !== (exp[7:0] == 0)) begin
                errors = errors + 1;
                $display("MISMATCH op=%0d a=%h b=%h -> y=%h c=%b z=%b (exp %h)",
                         op, a, b, y, carry, zero, exp);
            end
        end

        if (errors == 0) $display("PASS: all 2000 vectors matched");
        else             $display("FAIL: %0d mismatches", errors);
        $finish;
    end
endmodule

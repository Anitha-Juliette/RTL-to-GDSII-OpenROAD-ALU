// 8-bit registered ALU: small enough for a fast OpenLane run,
// but has real datapath logic, a clock and a reset.
module alu8 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [2:0] op,
    output reg  [7:0] y,
    output reg        zero,
    output reg        carry
);
    reg [8:0] result;

    always @(*) begin
        case (op)
            3'd0:    result = {1'b0, a} + {1'b0, b};   // ADD
            3'd1:    result = {1'b0, a} - {1'b0, b};   // SUB
            3'd2:    result = {1'b0, a & b};           // AND
            3'd3:    result = {1'b0, a | b};           // OR
            3'd4:    result = {1'b0, a ^ b};           // XOR
            3'd5:    result = {a, 1'b0};               // SHL
            3'd6:    result = {2'b0, a[7:1]};          // SHR
            default: result = {1'b0, ~a};              // NOT
        endcase
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            y     <= 8'd0;
            zero  <= 1'b1;
            carry <= 1'b0;
        end else begin
            y     <= result[7:0];
            zero  <= (result[7:0] == 8'd0);
            carry <= result[8];
        end
    end
endmodule

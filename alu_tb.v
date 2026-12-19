`timescale 1ns/1ps
module alu_tb;
    reg [7:0] A;
    reg [7:0] B;
    reg [3:0] ALU_Sel;
    wire [7:0] Result;
    wire Zero;
    wire Sign;
    wire Carry;
    wire Overflow;

    alu uut (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .Result(Result),
    .Zero(Zero),
    .Sign(Sign),
    .Carry(Carry),
    .Overflow(Overflow)
);

initial begin
    $dumpfile("alu.vcd");
$dumpvars(0, alu_tb);
    $timeformat(-9, 0, " ns", 0);
    $monitor("Time=%0t | A=%d | B=%d | Sel=%b | Result=%d | Flags: %b %b | Carry=%b | Overflow=%b",
         $time, A, B, ALU_Sel, Result, Zero, Sign, Carry, Overflow);
    A = 8'd127;
    B = 8'd1;
//arithmetic
    ALU_Sel = 4'b0000;
    #10;

    ALU_Sel = 4'b0001;
    #10;

    ALU_Sel = 4'b0010;
    #10;

    ALU_Sel= 4'b0011;
    #10;
//logical
    ALU_Sel = 4'b0100;
    #10;
    ALU_Sel = 4'b0101;
    #10;
    ALU_Sel = 4'b0110;
    #10;
    ALU_Sel = 4'b0111;
    #10;
    ALU_Sel = 4'b1000;
    #10;
    ALU_Sel = 4'b1001;
    #10;
    ALU_Sel = 4'b1010;
    #10;
    ALU_Sel = 4'b1011;
    #10;
    ALU_Sel = 4'b1100;
    #10;
    ALU_Sel = 4'b1101;
    #10;
    ALU_Sel = 4'b1110;
    #10;
    ALU_Sel = 4'b1111;
    #10;

    $finish;
end


endmodule
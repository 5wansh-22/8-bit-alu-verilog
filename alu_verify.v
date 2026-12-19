`timescale 1ns/1ps
module alu_verify;
    reg [7:0] A, B;
    reg [3:0] ALU_Sel;
    wire [7:0] Result;
    wire Zero, Sign, Carry, Overflow;
    alu dut(.A(A), .B(B), .ALU_Sel(ALU_Sel), .Result(Result),
            .Zero(Zero), .Sign(Sign), .Carry(Carry), .Overflow(Overflow));

    integer op, i, j, x, y, math, tests, errors, before_op;
    reg [7:0] r;
    reg c, v;
    reg [11:0] expected;
    initial begin
        tests = 0;
        errors = 0;
        for (op=0; op<16; op=op+1) begin
            before_op = errors;
            ALU_Sel = op;
            for (i=0; i<256; i=i+1) begin
                A = i;
                x = (i<128) ? i : i-256;
                for (j=0; j<256; j=j+1) begin
                    B = j;
                    y = (j<128) ? j : j-256;
                    #1; // Let combinational outputs settle.
                    c = 0;
                    math = 0;
                    // Signed arithmetic uses full integers. Carry means borrow for SUB/DEC.
                    case (op)
                        0: begin math=x+y; c=(i+j>255); end
                        1: begin math=x-y; c=(i<j); end
                        2: begin math=x+1; c=(i==255); end
                        3: begin math=x-1; c=(i==0); end
                        4: r=i & j;
                        5: r=i | j;
                        6: r=i ^ j;
                        7: r=255-i;
                        8: r=255-(i & j);
                        9: r=255-(i | j);
                        10: r=255-(i ^ j);
                        11: begin r=i*2; c=(i>=128); end
                        12: begin r=i/2; c=i%2; end
                        13: begin r=i/2 + (i>=128 ? 128 : 0); c=i%2; end
                        14: r=(i==j);
                        15: r=(i>j);
                    endcase
                    if (op<4) r=math;
                    v=(math < -128 || math > 127);
                    expected={r,(r==0),r[7],c,v};
                    tests=tests+1;
                    if ({Result,Zero,Sign,Carry,Overflow} !== expected) begin
                        if (errors-before_op<3)
                            $display("op=%b A=%0d B=%0d expected Result/ZSCV=%0d/%b got %0d/%b",
                                ALU_Sel,i,j,r,expected[3:0],Result,{Zero,Sign,Carry,Overflow});
                        errors=errors+1;
                    end
                end
            end
            $display("op=%b failed=%0d/65536",ALU_Sel,errors-before_op);
        end
        $display("Total=%0d Passed=%0d Failed=%0d",tests,tests-errors,errors);
        if (errors) $fatal(1,"Verification failed");
        $finish;
    end
endmodule

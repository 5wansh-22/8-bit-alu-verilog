module alu(
    input [7:0] A,
    input [7:0] B,
    input [3:0] ALU_Sel,
    output reg [7:0] Result,
    output Zero,
    output Sign,
    output reg Carry,
    output reg Overflow

);

    // Write your logic here
    always @(*) begin
    Carry = 1'b0;
    Overflow = 1'b0;

        case(ALU_Sel)
        //Arithmetic Operations
    4'b0000: begin
    {Carry, Result} = A + B;
    Overflow = (A[7] == B[7]) && (Result[7] != A[7]);
    end
    
    4'b0001: begin
    {Carry, Result} = A - B;
    Overflow = (A[7] != B[7]) && (Result[7] != A[7]);
    end
    
    4'b0010: begin
    {Carry, Result} = A + 8'd1;
    Overflow = (A == 8'd127);
    end
    
    4'b0011: begin
    {Carry, Result} = A - 8'd1;
    Overflow = (A == 8'd128);
    end
        
        //Logical Operations
        4'b0100: Result=A&B;
        4'b0101: Result=A|B;        
        4'b0110: Result=A^B;
        4'b0111: Result=~A;
        4'b1000: Result=~(A & B);
        4'b1001: Result=~(A | B);
        4'b1010: Result=~(A ^ B);
    
    4'b1011: begin
    Result = A << 1;
    Carry = A[7];
    end
    
    4'b1100: begin
    Result = A >> 1;
    Carry = A[0];
    end

    4'b1101: begin
    Result = $signed(A) >>> 1;
    Carry = A[0];
    end
    
    4'b1110: Result=A==B;
    4'b1111: Result=(A>B);
    default: Result=0;
    endcase

    end
    assign Zero = (Result == 8'd0);
    assign Sign = Result[7];
endmodule
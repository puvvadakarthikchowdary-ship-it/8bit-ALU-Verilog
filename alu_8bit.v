// ============================================================
// Project  : 8-bit ALU Design and Verification
// Author   : Puvvada Karthik Chowdary
// Tool     : ModelSim / Xilinx Vivado
// Description: 8-bit ALU supporting arithmetic and logical
//              operations with RTL-level implementation
// ============================================================

module alu_8bit (
    input  [7:0] A,       // Operand A
    input  [7:0] B,       // Operand B
    input  [3:0] opcode,  // Operation select
    output reg [7:0] result, // ALU output
    output reg       carry,  // Carry flag
    output reg       zero,   // Zero flag
    output reg       overflow // Overflow flag
);

    // Opcode definitions
    parameter ADD  = 4'b0000;
    parameter SUB  = 4'b0001;
    parameter AND  = 4'b0010;
    parameter OR   = 4'b0011;
    parameter XOR  = 4'b0100;
    parameter NOT  = 4'b0101;
    parameter SHL  = 4'b0110; // Shift left
    parameter SHR  = 4'b0111; // Shift right
    parameter NAND = 4'b1000;
    parameter NOR  = 4'b1001;
    parameter XNOR = 4'b1010;
    parameter INC  = 4'b1011; // Increment A
    parameter DEC  = 4'b1100; // Decrement A
    parameter MUL  = 4'b1101; // Multiply (lower 8 bits)
    parameter CMP  = 4'b1110; // Compare (A == B)
    parameter PASS = 4'b1111; // Pass A through

    reg [8:0] temp; // 9-bit temp for carry detection

    always @(*) begin
        carry    = 1'b0;
        overflow = 1'b0;
        temp     = 9'b0;

        case (opcode)
            ADD: begin
                temp     = {1'b0, A} + {1'b0, B};
                result   = temp[7:0];
                carry    = temp[8];
                overflow = (~A[7] & ~B[7] & result[7]) |
                            (A[7]  &  B[7] & ~result[7]);
            end
            SUB: begin
                temp     = {1'b0, A} - {1'b0, B};
                result   = temp[7:0];
                carry    = temp[8];
                overflow = (~A[7] &  B[7] & result[7]) |
                            (A[7]  & ~B[7] & ~result[7]);
            end
            AND:  result = A & B;
            OR:   result = A | B;
            XOR:  result = A ^ B;
            NOT:  result = ~A;
            SHL:  begin result = A << 1; carry = A[7]; end
            SHR:  begin result = A >> 1; carry = A[0]; end
            NAND: result = ~(A & B);
            NOR:  result = ~(A | B);
            XNOR: result = ~(A ^ B);
            INC:  begin temp = {1'b0, A} + 1; result = temp[7:0]; carry = temp[8]; end
            DEC:  begin temp = {1'b0, A} - 1; result = temp[7:0]; carry = temp[8]; end
            MUL:  result = A * B;           // Lower 8 bits
            CMP:  result = (A == B) ? 8'h01 : 8'h00;
            PASS: result = A;
            default: result = 8'h00;
        endcase

        zero = (result == 8'h00);
    end

endmodule

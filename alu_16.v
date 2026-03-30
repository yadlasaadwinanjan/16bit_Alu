module alu_16(
    input  [15:0] A, B,
    input  [2:0] sel,
    output reg [15:0] Y,
    output Z, C, S, V
);

reg [16:0] temp;     // to store carry
reg carry;
reg overflow;

always @(*) begin
    temp = 0;
    carry = 0;
    overflow = 0;

    case(sel)
        3'b000: begin // ADD
            temp = A + B;
            Y = temp[15:0];
            carry = temp[16];
            overflow = (A[15] == B[15]) && (Y[15] != A[15]);
        end

        3'b001: begin // SUB
            temp = A - B;
            Y = temp[15:0];
            carry = temp[16]; // borrow
            overflow = (A[15] != B[15]) && (Y[15] != A[15]);
        end

        3'b010: Y = A & B;   // AND
        3'b011: Y = A | B;   // OR
        3'b100: Y = A ^ B;   // XOR
        3'b101: Y = ~A;      // NOT
        3'b110: Y = A << 1;  // SHIFT LEFT
        3'b111: Y = A >> 1;  // SHIFT RIGHT

        default: Y = 16'b0;
    endcase
end

// FLAGS
assign Z = (Y == 16'b0); // Zero
assign S = Y[15];        // Sign
assign C = carry;        // Carry
assign V = overflow;     // Overflow


endmodule

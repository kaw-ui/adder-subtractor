module top (
    input [31:0] a,
    input [31:0] b,
    input sub,          // 0 = soma, 1 = subtração
    output [31:0] result,
    output carry_out,
    output overflow
);

wire [31:0] b_xor;
wire [32:0] carry;

assign carry[0] = sub;
assign b_xor = b ^ {32{sub}};

genvar i;

generate
    for (i = 0; i < 32; i = i + 1)
    begin : adders
        full_adder fa (
            .a(a[i]),
            .b(b_xor[i]),
            .cin(carry[i]),
            .s(result[i]),
            .cout(carry[i+1])
        );
    end
endgenerate

assign carry_out = carry[32];
assign overflow = carry[32] ^ carry[31];

endmodule
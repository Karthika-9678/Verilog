
`timescale 1ns / 1ps
`default_nettype none

//======================================================
// MODULE 1: 4-BIT ADDER
//======================================================

module add4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    input  wire       inv_b,
    output wire [3:0] sum,
    output wire       cout
);

    wire [3:0] bx;

    assign bx = inv_b ? ~b : b;

    assign {cout, sum} = a + bx + cin;

endmodule


//======================================================
// MODULE 2: 4-BIT LOGIC UNIT
//======================================================

module logic4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [1:0] op,
    output reg  [3:0] y
);

    always @(*) begin
        case (op)
            2'b00: y = a & b;
            2'b01: y = a | b;
            2'b10: y = a ^ b;
            2'b11: y = ~(a | b);
            default: y = 4'b0000;
        endcase
    end

endmodule


//======================================================
// MODULE 3: 4-BIT 2:1 MULTIPLEXER
//======================================================

module mux2x4 (
    input  wire [3:0] d0,
    input  wire [3:0] d1,
    input  wire       sel,
    output wire [3:0] y
);

    assign y = sel ? d1 : d0;

endmodule


//======================================================
// MODULE 4: 8-BIT ALU TOP MODULE
//======================================================

module alu_top (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [2:0] op,
    output wire [7:0] y,
    output wire       cout,
    output wire       zero
);

    wire is_sub;
    wire is_arith;
    wire is_logic;
    wire is_valid;

    wire [1:0] logic_op;

    wire [7:0] arith_y;
    wire [7:0] logic_y;
    wire [7:0] selected_y;

    wire c_mid;
    wire arith_cout;


    // OPERATION DECODING

    assign is_sub   = (op == 3'b001);
    assign is_arith = (op == 3'b000) || (op == 3'b001);
    assign is_logic = (op >= 3'b010) && (op <= 3'b101);
    assign is_valid = (op <= 3'b101);

    // Logic operation mapping
    assign logic_op = op[1:0] + 2'b10;


    // ARITHMETIC UNIT

    add4 u_add_lo (
        .a(a[3:0]),
        .b(b[3:0]),
        .cin(is_sub),
        .inv_b(is_sub),
        .sum(arith_y[3:0]),
        .cout(c_mid)
    );

    add4 u_add_hi (
        .a(a[7:4]),
        .b(b[7:4]),
        .cin(c_mid),
        .inv_b(is_sub),
        .sum(arith_y[7:4]),
        .cout(arith_cout)
    );


    // LOGIC UNIT

    logic4 u_logic_lo (
        .a(a[3:0]),
        .b(b[3:0]),
        .op(logic_op),
        .y(logic_y[3:0])
    );

    logic4 u_logic_hi (
        .a(a[7:4]),
        .b(b[7:4]),
        .op(logic_op),
        .y(logic_y[7:4])
    );


    // RESULT SELECTION

    mux2x4 u_mux_lo (
        .d0(arith_y[3:0]),
        .d1(logic_y[3:0]),
        .sel(is_logic),
        .y(selected_y[3:0])
    );

    mux2x4 u_mux_hi (
        .d0(arith_y[7:4]),
        .d1(logic_y[7:4]),
        .sel(is_logic),
        .y(selected_y[7:4])
    );


    // FINAL OUTPUTS

    assign y = is_valid ? selected_y : 8'b0;

    assign cout = is_arith ? arith_cout : 1'b0;

    assign zero = (y == 8'b0);

endmodule

`default_nettype wire

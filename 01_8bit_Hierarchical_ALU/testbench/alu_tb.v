`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 19:25:16
// Design Name: 
// Module Name: alu_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module tb;
  reg  [7:0] a, b;
  reg  [2:0] op;
  wire [7:0] y;
  wire       cout, zero;

  alu_top dut (.a(a), .b(b), .op(op), .y(y), .cout(cout), .zero(zero));

  task check(input [7:0] ey, input ec);
    begin
      #1;
      if (y === ey && cout === ec && zero === (ey == 8'd0))
        $display("ok   op=%b a=%h b=%h -> y=%h cout=%b zero=%b", op, a, b, y, cout, zero);
      else
        $display("FAIL op=%b a=%h b=%h -> y=%h cout=%b zero=%b (expected y=%h cout=%b zero=%b)", op, a, b, y, cout, zero, ey, ec, ey == 8'd0);
    end
  endtask

  initial begin
    op = 3'b000; a = 8'd25;  b = 8'd17;  check(8'd42,  1'b0);
    op = 3'b000; a = 8'd200; b = 8'd100; check(8'd44,  1'b1);
    op = 3'b001; a = 8'd90;  b = 8'd40;  check(8'd50,  1'b1);
    op = 3'b001; a = 8'd40;  b = 8'd90;  check(8'd206, 1'b0);
    op = 3'b010; a = 8'hF0;  b = 8'h3C;  check(8'h30,  1'b0);
    op = 3'b101; a = 8'hF0;  b = 8'h0F;  check(8'h00,  1'b0);
    op = 3'b110; a = 8'h12;  b = 8'h34;  check(8'h00,  1'b0);
    $finish;
  end
endmodule


`timescale 1ns / 1ps
module test;
  wire light;
  reg clk = 1'b0;
  reg b = 1'b0;
  // Include clock with your custom frequency here
  always #5 clk = ~clk;
  // Instantiate device under test
  laser_surgery_sys uut(.b(b),
                        .clk(clk),
                        .light(light));
  initial #500 $finish;
  initial begin
    $dumpfile("dump.vcd"); $dumpvars;
    #10
    b = 1'b1;
    #10
    b = 1'b0;
    #10
    b = 1'b1;
    #10
    b = 1'b0;
    #10
    b = 1'b1;
    #10
    b = 1'b0;
  end
endmodule
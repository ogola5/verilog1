module tb;
  reg clk = 0;
  reg rst = 1;
  wire[3:0] count;


  counter dut (clk, rst, count);

  always #5 clk = ~clk;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    $monitor ("time =%0t rst=%b count= %d", $time, rst, count);
    #12 rst = 0;
    #200 $finish;
  end
endmodule

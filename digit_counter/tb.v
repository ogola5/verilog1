module tb;
  reg clk = 0;
  reg rst = 1;
  wire [6:0] seg;
  integer i;

  digit_counter dut (.clk(clk), .rst(rst), .seg(seg));

  always #5 clk = ~clk;

  initial begin
    repeat (2) @(negedge clk);
    rst = 0;
    for (i = 0; i < 12; i = i + 1) begin
      $display(" %s ",   seg[0] ? "_" : " ");
      $display("%s%s%s", seg[5] ? "|" : " ", seg[6] ? "_" : " ", seg[1] ? "|" : " ");
      $display("%s%s%s", seg[4] ? "|" : " ", seg[3] ? "_" : " ", seg[2] ? "|" : " ");
      @(negedge clk);
    end
    $finish;
  end
endmodule
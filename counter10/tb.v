module tb;
  reg clk = 0;
  reg rst = 1;
  wire [3:0] count;
  reg  [3:0] expected = 0;
  integer errors = 0;

  counter10 dut (.clk(clk), .rst(rst), .count(count));

  always #5 clk = ~clk;

  task check;
    if (count !== expected) begin
      errors = errors + 1;
      $display("ERROR time=%0t expected=%0d got=%0d", $time, expected, count);
    end
  endtask

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);

    repeat (2) @(negedge clk);
    check;

    rst = 0;
    repeat (25) begin
      @(negedge clk);
      expected = (expected == 9) ? 0 : expected + 1;
      check;
    end

    rst = 1;
    @(negedge clk);
    expected = 0;
    check;

    if (errors == 0) $display("PASS");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
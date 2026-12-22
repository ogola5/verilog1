module tb;
  reg engine, door, belt_off;
  wire beep;
  integer i;

  car_beep dut (engine, door, belt_off, beep);

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    $display("engine door belt_off | beep");
    for (i = 0; i < 8; i = i + 1) begin
      {engine, door, belt_off} = i;
      #1 $display("   %b     %b      %b     |  %b",
                  engine, door, belt_off, beep);
    end
    $finish;
  end
endmodule

module digit_counter(
    input clk,rst,
    output [6:0] seg
);
wire [3:0] number;  //carries the count between the boxes
counter10 v_count (.clk(clk), .rst(rst), .count(number));
seven_seg v_seg (.digit(number), .seg(seg));
endmodule
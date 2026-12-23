module tb;
    reg [3:0] digit;
    wire[6:0] seg;
    reg[6:0] expected;
    integer i,errors = 0;

    //for each bar: which digits light it? Bit 9 is digit 9,bit 0 is digit 0.
    reg [15:0] a = 16'b1111101101, b = 16'b1110011111, c = 16'b1111111011,
             d = 16'b1101101101, e = 16'b0101000101, f = 16'b1101110001,
             g = 16'b1101111100;
    seven_seg dut (.digit(digit), .seg(seg));

    initial begin
        for(i=0;i<16;i=i+1) begin
            digit =i;
            #1;
            expected = {g[i],f[i],e[i],d[i],c[i],b[i],a[i]};
            $display("digit %0d",i);
            $display(" %s ",seg[0] ? "_" : "   ");
            $display("%s%s%s",seg[5] ? "|" : " ", seg[6] ? "_" : " ", seg[1] ? "|" : " ");
            $display("%s%s%s",seg[4] ? "|" : " ", seg[3] ? "_" : " ", seg[2] ? "|" : " ");
            if(seg !== expected) begin
                errors = errors + 1;
                $display("Error: expected=%b, got=%b",expected,seg);
            end
        end
        if(errors == 0) $display("PASS");
        else $display("FAIL: %0d errors",errors);
        $finish;
    end
endmodule
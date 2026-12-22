module tb_and_gate;
	reg a,b;
	wire y;

	//connect the module
	and_gate uut(.a(a),.b(b),.y(y));
	
	initial begin
		// tell GTKWave where to save the data
		$dumpfile("waveform.vcd");
		$dumpvars(0,tb_and_gate);

		//test the inputs
		a =0; b=0; #10;
		a =0; b =1; #10;
		a =1; b=0; #10;
		a=1; b=1; #10;

		$finish;
	end
endmodule


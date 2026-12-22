module car_beep(
	input engine,door,belt_off,
	output beep
);
	assign beep = engine & (door | belt_off);
endmodule

module testbench;
reg [2:0]a;
wire [7:0]y;
decoder uut(.a(a),.y(y));
initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0,testbench);
    $monitor("time=%t a=%b y=%b",$time,a,y);
    //samples
    a=3'd7;#10;
    a=3'd6;#10;
    a=3'd5;#10;
    a=3'd4;#10;
    a=3'd3;#10;
    a=3'd2;#10;
    a=3'd1;#10;
    a=3'd0;#10;
    $finish;
end
endmodule

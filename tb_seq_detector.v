module tb_seq_detector;

reg clk;
reg rst;
reg din;
wire y;

seq_detector uut(
    .clk(clk),
    .rst(rst),
    .din(din),
    .y(y)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst = 1;
    din = 0;

    #10 rst = 0;

    // Pattern 101
    din = 1; #10;
    din = 0; #10;
    din = 1; #10;

    // Continue with overlapping pattern
    din = 0; #10;
    din = 1; #10;

    // Another sequence
    din = 1; #10;
    din = 0; #10;
    din = 1; #10;

    #20;

    $finish;
end

initial
begin
    $dumpfile("seq_detector.vcd");
    $dumpvars(0,tb_seq_detector);
end

endmodule



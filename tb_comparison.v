module tb_comparison;
    reg clk, rstn, in;
    wire out_moore, out_mealy;

    // Instantiate both models
    detector moore_unit (.clk(clk), .rstn(rstn), .in(in), .out(out_moore));
    integrity_monitor_mealy mealy_unit (.clk(clk), .rstn(rstn), .in(in), .out(out_mealy));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("comparison.vcd");
        $dumpvars(1, tb_comparison);
        clk = 0; rstn = 0; in = 0;
        #10 rstn = 1;

        // Pattern 1011
        #10 in = 1; #10 in = 0; #10 in = 1; #10 in = 1;
        #10 in = 0;
        #40 $finish;
    end
endmodule
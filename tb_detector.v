module tb_detector;
    reg clk, rstn, in;
    wire out;

    // Connect the Brain to the Tester
    detector uut (.clk(clk), .rstn(rstn), .in(in), .out(out));

    // Generate the Heartbeat (Clock)
    always #5 clk = ~clk;

    initial begin
        // Setup the Waveform file (for GTKWave)
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_detector);

        clk = 0; rstn = 0; in = 0;
        #10 rstn = 1; // Turn it on

        // Feed it the secret code: 1 -> 0 -> 1 -> 1
        #10 in = 1; #10 in = 0; #10 in = 1; #10 in = 1;
        
        #20 in = 0; // Random noise
        #40 $finish; // Stop the experiment
    end
endmodule
// This is the Brain that looks for 1011
module detector(
    input clk,      // The heartbeat of the chip
    input rstn,     // Reset button (0 = reset, 1 = run)
    input in,       // The 1s and 0s coming in
    output out      // The "Unlock" signal (1 when 1011 is found)
);

    parameter S0=0, S1=1, S2=2, S3=3, S4=4; // The 5 states of our board game
    reg [2:0] state, next_state;

    // 1. Move to the next state on every heartbeat
    always @(posedge clk or negedge rstn) begin
        if (!rstn) state <= S0;
        else state <= next_state;
    end

    // 2. The Logic: Where do we go next?
    always @(*) begin
        case (state)
            S0: next_state = (in) ? S1 : S0;    // Wait for a '1'
            S1: next_state = (in) ? S1 : S2;    // Found '1', look for '0'
            S2: next_state = (in) ? S3 : S0;    // Found '10', look for '1'
            S3: next_state = (in) ? S4 : S2;    // Found '101', look for final '1'
            S4: next_state = (in) ? S1 : S2;    // Found '1011'! Now reset and look again.
            default: next_state = S0;
        endcase
    end

    // 3. Unlock the door only in State 4
    assign out = (state == S4);

endmodule
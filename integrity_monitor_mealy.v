module integrity_monitor_mealy(
    input clk, rstn, in,
    output reg out // 'reg' because we define it in an always block
);
    parameter S0=0, S1=1, S2=2, S3=3; 
    reg [1:0] state, next_state;

    always @(posedge clk or negedge rstn) begin
        if (!rstn) state <= S0;
        else state <= next_state;
    end

    always @(*) begin
        out = 0; // Default output
        case (state)
            S0: next_state = (in) ? S1 : S0;
            S1: next_state = (in) ? S1 : S2;
            S2: next_state = (in) ? S3 : S0;
            S3: begin 
                next_state = (in) ? S1 : S2;
                if (in) out = 1; // IMMEDIATE detection!
            end
            default: next_state = S0;
        endcase
    end
endmodule
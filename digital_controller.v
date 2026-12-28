
module digital_controller (
    input clk,
    input reset,
    input enable,
    input input_a,
    input input_b,
    output reg out
);

    always @(posedge clk)
    begin
        if (reset == 1'b1)
            out <= 1'b0;
        else
            out <= enable & input_a & input_b;
    end

endmodule

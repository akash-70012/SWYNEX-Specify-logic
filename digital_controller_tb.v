
`timescale 1ns/1ps

module digital_controller_tb;

    // Testbench inputs
    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    // Expected output
    reg expected;

    // Actual DUT output
    wire out;

    integer i;
    integer pass_count;
    integer fail_count;

    // Instantiate the Digital Controller
    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    // 10 ns clock period
    initial begin
        clk = 1'b0;
    end

    always #5 clk = ~clk;

    // Test sequence
    initial begin

        $dumpfile("digital_controller.vcd");
        $dumpvars(0, digital_controller_tb);

        pass_count = 0;
        fail_count = 0;

        reset = 0;
        enable = 0;
        input_a = 0;
        input_b = 0;
        expected = 0;

        $display("==============================================");
        $display("       DIGITAL CONTROLLER TESTBENCH");
        $display("==============================================");
        $display("Case | Reset Enable A B | Expected | Observed | Result");

        // Test all 16 input combinations
        for (i = 0; i < 16; i = i + 1)
        begin

            @(negedge clk);

            reset  = (i >> 3) & 1;
            enable = (i >> 2) & 1;
            input_a = (i >> 1) & 1;
            input_b = i & 1;

            expected = (~reset) & enable & input_a & input_b;

            @(posedge clk);
            #1;

            if (out === expected)
            begin
                pass_count = pass_count + 1;

                $display("T%02d  |   %b     %b    %b %b |    %b     |    %b    | PASS",
                         i+1, reset, enable, input_a, input_b,
                         expected, out);
            end
            else
            begin
                fail_count = fail_count + 1;

                $display("T%02d  |   %b     %b    %b %b |    %b     |    %b    | FAIL",
                         i+1, reset, enable, input_a, input_b,
                         expected, out);
            end

        end

        $display("==============================================");
        $display("Total Cases : %0d", pass_count + fail_count);
        $display("Passed      : %0d", pass_count);
        $display("Failed      : %0d", fail_count);

        if (fail_count == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: TESTS FAILED");

        $display("==============================================");

        $finish;
    end

endmodule

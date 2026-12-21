`timescale 1ns / 1ps

module tb_task6;
    reg  A, B, C;
    wire F;
    integer i;

    // Instantiate the design module
    task6 uut (
        .A(A),
        .B(B),
        .C(C),
        .F(F)
    );

    initial begin
        $dumpfile("task6_wave.vcd");
        $dumpvars(0, tb_task6);

        $display("Time | A B C | F");
        $display("-----|-------|---");

        // Test all 8 input combinations (000 to 111)
        for (i = 0; i < 8; i = i + 1) begin
            {A, B, C} = i[2:0];
            #10;
            $display("%3t  | %b %b %b | %b", $time, A, B, C, F);
        end

        $finish;
    end
endmodule

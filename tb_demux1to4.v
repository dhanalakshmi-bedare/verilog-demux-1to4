`timescale 1ns / 1ps

module tb_demux1to4;
    reg        din;
    reg  [1:0] sel;
    wire [3:0] y;
    integer    errors;

    demux1to4 uut (.din(din), .sel(sel), .y(y));

    initial begin
        errors = 0;
        $display("=== 1-to-4 Demux ===");
        din = 1;
        sel = 2'b00; #1; if (y !== 4'b0001) errors = errors + 1;
        sel = 2'b01; #1; if (y !== 4'b0010) errors = errors + 1;
        sel = 2'b10; #1; if (y !== 4'b0100) errors = errors + 1;
        sel = 2'b11; #1; if (y !== 4'b1000) errors = errors + 1;
        din = 0; sel = 2'b10; #1; if (y !== 4'b0000) errors = errors + 1;
        if (errors == 0) $display("ALL TESTS PASSED");
        else $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule

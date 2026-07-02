`timescale 1ns / 1ps
module tb;
    reg clk;
    reg reset;
    // Declare other inputs as reg, outputs as wire
    
    // Instantiate your design
    your_module_name uut (
        .clk(clk),
        .reset(reset)
        // ... connect other ports
    );

    // Generate Clock
    always #5 clk = ~clk;

    // Generate VCD Dump
    initial begin
        $dumpfile("design.vcd");
        $dumpvars(0, tb);
        
        // Stimulus
        clk = 0; reset = 1;
        #10 reset = 0;
        #100 $finish;
    end
endmodule

     

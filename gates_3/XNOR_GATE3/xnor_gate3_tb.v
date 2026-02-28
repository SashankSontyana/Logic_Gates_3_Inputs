`timescale 1ns/1ps
module xnor_gate3_tb();
    reg t_a,t_b,t_c;
    wire t_y;

    xnor_gate3 gut (
        .A(t_a), .B(t_b), .C(t_c), .Y(t_y)
    );

    initial begin 
        //generate waveform
        $dumpfile("xnor_gate3.vcd");
        $dumpvars(0,xnor_gate3_tb);
        $display("A | B | C | Y");
        //Case-1
        t_a=0; t_b=0; t_c=0;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        //Case-2
        t_a=0; t_b=0; t_c=1;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        // Case-3
        t_a=0; t_b=1; t_c=0;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        // Case-4
        t_a=0; t_b=1; t_c=1;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        // Case-5
        t_a=1; t_b=0; t_c=0;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        // Case-6
        t_a=1; t_b=0; t_c=1;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        // Case-7
        t_a=1; t_b=1; t_c=0;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        // Case-8
        t_a=1; t_b=1; t_c=1;
        #10;
        $display("%b %b %b | %b",t_a,t_b,t_c,t_y);
        $finish;
    end 
endmodule
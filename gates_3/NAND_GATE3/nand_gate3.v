module nand_gate3(A,B,C,Y);
    input A,B,C;
    output Y;
    assign Y= ~(A & B & C);
endmodule
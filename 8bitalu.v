`timescale 1ns / 1ps

module bit8alu(
           input [7:0] A,B,                  
           input [3:0] operation,
           output [7:0] ALU_Out,
           output cout 
    );
    reg [7:0] result;
    wire [8:0] tmp;
    parameter add=4'b0000 , sub = 4'b0001, mult=4'b0010,div=4'b0011,
              shiftleft=4'b0100, shiftright= 4'b0101, rotateleft= 4'b0110, rotateright= 4'b0111,
              logicaland=  4'b1000, logicalor=4'b1001, logicalxor=4'b1010, logicalnor=4'b1011,
              logicalnand=4'b1100, logicalxnor=4'b1101, comparator=  4'b1110, equalitycheck= 4'b1111;
    assign ALU_Out = result; 
    assign tmp = {1'b0,A} + {1'b0,B};
    assign cout = tmp[8]; 
    always @(*)
    begin
        case(operation)
        add: 
           result = A + B ; 
        sub: 
           result = A - B ;
        mult: 
           result = A * B;
        div: 
           result = A/B;
           
        shiftleft:
           result = A<<1;
           
        shiftright: 
           result = A>>1;
           
        rotateleft: 
           result = {A[6:0],A[7]};
           
        rotateright: 
           result = {A[0],A[7:1]};
           
        logicaland: 
           result = A & B;
           
        logicalor: 
           result = A | B;
           
        logicalxor: 
           result = A ^ B;
           
          logicalnor: 
           result = ~(A | B);
           
        logicalnand: 
           result = ~(A & B);
           
         logicalxnor: 
           result = ~(A ^ B);
           
        comparator: 
           result = (A>B)?8'd1:8'd0 ;
           
         equalitycheck:   
            result = (A==B)?8'd1:8'd0 ;
            
          default: result = A + B ; 
        endcase
    end

endmodule
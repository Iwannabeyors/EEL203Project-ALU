`timescale 1ns / 1ps
module tb_alu;

 reg[7:0] A,B;
 reg[3:0] operation;


 wire[7:0] ALU_Out;
 wire Cout;
 
 integer i;
 bit8alu test_unit(
            A,B,                 
            operation,
            ALU_Out, 
            Cout
     );
    initial begin
  
      A = 8'h1B;
      B = 4'h13;
      operation = 4'h0;
      
      for (i=0;i<=15;i=i+1)
      begin
        #10;
       operation = operation + 8'h01;
       
      end
      
      A = 8'h0F;
      B = 8'h0A;
      #20 $finish;
    end
endmodule

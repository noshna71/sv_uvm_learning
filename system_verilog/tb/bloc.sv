
interface dut_if#(type T =int,int size=16)(input logic clk,input logic reset);
  T [size-1:0]a=5,b=6;
  T [size-1:0]a1,b1;
  modport master (input clk,input reset,input a,input b,output a1,output b1);
  modport slave (input clk,input reset,input a1,input b1,output a,output b);
 
endinterface

module top;
 
 
  logic clk;
  logic reset;
  int aq[$]; //a
  int bq[$]; //b
  int aq1[$]; //a1
  int bq1[$]; //b1
 
  dut_if if1(.clk(clk),.reset(reset)); //interface instanitation
 
  m m2(.m1(if1)); //m1 module if instantion
  n n2(.n1(if1)); //m2 module if instantion
 
  //clock gen
 
  initial begin
   clk=0;
    reset=1;
    #5;
    reset=0;
//     repeat(3)
//       begin
//       if1.a=$urandom_range(0,10);
//       $display("generated value a=%d",if1.a);
//       if1.b=$urandom_range(10,20);
//       $display("generated value b=%d",if1.b);
//       end
    #40;
    $finish;
  end
   always #5 clk=~clk;
 
 //for module m
  always @(posedge clk) begin
    if(reset==0) begin
      aq1.push_back(if1.a1);
      bq1.push_back(if1.b1);
      $display("---------module(m)------------");
      $display("a1=%p",aq1);
      $display("b1=%p",bq1);
      $display("---------------------");
      aq.push_back(if1.a);
      bq.push_back(if1.b);
      $display("--------module(n)-------------");
      $display("a=%p",aq);
      $display("b=%p",bq);
      $display("============================");
      end
    end
 
//for module n
//   always @(posedge clk) begin
//     if(reset==0)begin
//       aq.push_back(if1.a);
//       bq.push_back(if1.b);
//       $display("--------module(n)-------------");
//       $display("a=%p",aq);
//       $display("b=%p",bq);
//       $display("============================");
//       end
//    end
endmodule                        
     ///////////////////////////////////////////////////////

module m(dut_if.master m1);
//   input T [2:0] a;
//   input T [2:0] b;
//   output T[3:0] a1;
//   output T[3:0] b1;
  always@(posedge m1.clk)
  begin
    if(m1.reset==0)
      begin
        #1;
       m1.a1=m1.a+m1.b;
       m1.b1=m1.a*m1.b;
       $display("m module sum values a1=%d,b1=%d",m1.a1,m1.b1);
    end
  end
endmodule

module n(dut_if.slave n1);
//           input T [SIZE-2:0] a1;
//           input T [SIZE-2:0] b1;
//           output T[SIZE-1:0] a;
//           output T[SIZE-1:0] b;
  always@(posedge n1.clk)
   begin
     if(n1.reset==0)
      begin
        #2;
       n1.a=n1.a1+n1.b1;
       n1.b=n1.a1*n1.b1;
        $display("n module sum values a=%d,b=%d",n1.a,n1.b);
    end
  end
endmodule

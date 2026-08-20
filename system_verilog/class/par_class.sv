
// class aa #(parameter N = 5);
//   bit [N-1:0] k;
// endclass

// module test;
//   aa a[];
//   aa b;

//   initial begin

//     aa #(.N(7)) aa_h[]; // aa_h and bb_h should be same type 7,7
//     aa #(.N(7)) bb_h;    
//     aa_h = new[10];
//     bb_h = new();
//     a = new[10];    // a a1,a2...a10
//     b = new();     // creating mem 1 time so same value repeated in a after assining a = b 10 times
//     b.randomize();
//     bb_h.randomize();

//     foreach(a[i])begin

//       a[i] = new();
//    //   b = new();      // now creating mem more times in the foreach loop so differnt values are generated
//       $display("b = %0d",b);
//       a[i] = b;
//       $display("a = %0d",a);
//       aa_h[i] = new();
//       bb_h = new();
//       aa_h[i]= bb_h;
//       $display("aa_h = %0d",aa_h);

//     end
//   end
// endmodule


// class aa #(parameter type T = logic, parameter size = 9);
//   rand T [size-1 : 0] a,b,c;
// endclass

// module test;
//   aa a_h;

//   initial begin

//     aa #(.T(bit),.size(2)) a_h;  // size value * size default value
//     aa #(bit,1) a;  // in class like is data type and size will not override
//     aa #(reg,8) b;
//     a_h = new();
//     a_h.randomize();
//     $display("a  = %b  b = %b",a_h.a,a_h.b);
//    //  a = b;  // it will not because that types are not same 39 and 40 even if it is not override also
//     $display("a  = %b  b = %b",a_h.a,a_h.b); 
//   end
// endmodule


/////////////////////////////////////

// class Packet;
//   int addr;
// endclass

// class Driver;
//   string name;
// endclass

// class Monitor;
//   int count;
// endclass

// class environment #(type PKT1 = Packet,
//                     type DRV = Driver,
//                     type MON = Monitor);

//   PKT1 pkt;
//   DRV drv;
//   MON mon;

//   function new();
//     pkt = new();
//     drv = new();
//     mon = new();
//   endfunction

// endclass

// module top;

//   environment env;

//   initial begin

//     env = new();

//     env.pkt.addr = 10;
//     env.drv.name = "DRV1";
//     env.mon.count = 25;

//     $display("%0d", env.pkt.addr);
//     $display("%s", env.drv.name);
//     $display("%0d", env.mon.count);

//   end

// endmodule

/////////////// 1-3 para cls
// class aa;
  
// endclass

// class bb;
  
// endclass

// class cc;
  
// endclass

// class main #(parameter type aa1 = aa, parameter bit [1:0]n = 2,
//              parameter type bb1 = bb, parameter bit [4:0]m = 3,
//              parameter type cc1 = cc, parameter bit [5:0]o = 7);
//   aa1 a[];
//   bb1 b[];
//   cc1 c[];
  
//   function new();
    
//     a = new[n];
//     b = new[m];
//     c = new[o];
    
//     foreach(a[i])begin
//       a[i] = new();
//     end
    
//     foreach(b[i])begin
//       b[i] = new();
//     end
    
//     foreach(c[i]) begin
//       c[i] = new();
//     end
    
//   endfunction
  
// endclass

// module test;
//   main m1;
//   initial begin
//     m1 = new();
//     $display(" ****aa= %0d  bb = %0d  cc = %0d",m1.a,m1.b,m1.c);
//   end
  
// endmodule
  

/// bit slicing using operators
module test;

  bit [31:0] a;

  initial begin

    a = 32'b11110000111100001111000011110000;
   
    $display("+:\n");

    $display("%b", a[0 +:4]);  
    $display("%b", a[4 +:4]);  
    $display("%b", a[8 +:4]);  
    $display("%b", a[12+:4]);
    $display("%b", a[16+:4]);
    $display("%b", a[20+:4]);
    $display("%b", a[24+:4]);
    $display("%b", a[28+:4]);
   
   
    $display("\n-:\n");
   
    $display("%b", a[31 -:4]);  
    $display("%b", a[27 -:4]);  
    $display("%b", a[23 -:4]);  
    $display("%b", a[19-:4]);
    $display("%b", a[15-:4]);
    $display("%b", a[11-:4]);
    $display("%b", a[7-:4]);
    $display("%b", a[3-:4]);
   
   
  end

endmodule

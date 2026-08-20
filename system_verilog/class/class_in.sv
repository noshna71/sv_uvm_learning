// class aa;
  
//   int data;
//   int ca;
  
//   function new(int a1,int c1);
//     data = a1;
//     ca = c1;
//   endfunction
// endclass

// module test;
//   aa a;
//   initial begin
//    // a.data;
//     a = new(5,3);
//     $display("  data = %d  ca =  %d ",a.data,a.ca);
//   end
// endmodule

///////////////////

class base_dri;
  int data;
  byte b;
  
  task rst_sig();
    $display("   parent rst _ sig  ");
  endtask
  
  function int run();
    $display("   parent *****  run  *****  ");
  endfunction
  
 virtual task drive();
    $display("   parent *****  drive  *****  ");
  endtask
    
endclass

class my_dri extends base_dri;
  int data;
  byte b;
  
  task rst_sig();
    $display("   child  ***** rst _ sig  ");
  endtask
  
  function int run();
    $display("   child *****  run  *****  ");
  endfunction
  
  task drive();
    $display("   child *****  drive  *****  ");
    super.drive();
  endtask
  
endclass

module test;
  my_dri m1;
  base_dri b1;
  
  initial begin
    m1 = new();
   // $cast(m1,b1);
    b1 = m1;
    b1.drive();
  end
  
endmodule

//   function reset();
//     $display("  aa **  reset ");
//   endfunction
  
//   function run();
//     $display("  aa **  run ");
//   endfunction
  
// endclass

// class bb extends aa;
  
//   function reset();
//     $display("  bb **  reset ");

//   endfunction
  
//   function run();
//     $display("  bb **  run ");
//   endfunction
  
// endclass

// class cc extends bb;
  
//   function reset();
//     $display("  cc **  reset ");

//   endfunction
  
//   function run();
//     $display("  cc **  run ");

//   endfunction
  
// endclass

// module test;
  
//   aa aa_h;
//   bb bb_h;
//   cc cc_h;
  
//   initial begin
//     cc_h = new();
    
//   end
  
// endmodule

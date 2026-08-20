// module test;
//   initial begin
//     fork 
//       for(int i = 0;i < 3; i++)   i 0,1,2
//         $display("i = %d",i);
//     join_none
//   end
// endmodule
//////////////////////////////////

// module test;
//   initial 
//     for(int i = 0;i < 3; i++) begin
//     fork 
//         $display("i = %d",i);
//     join_none
//   end
// endmodule
///////////////////////////////////

// module test;
//   initial 
//     for(int i = 0;i < 3; i++) begin
//     fork 
//       automatic int j = i;
//       $display("j = %d",j);
//       $display("i = %d",i); // j 2,1,0
// // j 2,1,0
//     join_none
//   end
// endmodule
//////////////////////////////////

// if we call function as void we cannot use return to return the value use int instead

// module test;
//   function void display(int a); // void but int we are calling as a return type
// //return a;
//   $display("a = %0d", a);

// endfunction
 
//   initial begin
//     display(989);
//   end
// endmodule

/////////////////////////////////////

//  module test;
//   int a,b;
//     task display();
//       repeat(5) begin
//         #1   $display("[%0t] b = %0d",$time,b);  //calling inside a function with delay gives an error
//       end
//       #50 $display("[%0t] here b is repeating 5 times",$time);
//     endtask
 
//   function void display1();
//     fork begin                /// here using fork join none we can call task inside a function even if delay is there
//     display();
//      // $display("...............");
//     end
//     join_none  //fork...join_none does not wait for the child process.So the function immediately reaches endfunctionand returns in zero time.The child process is now independent.
//   endfunction
 
// //   According to the IEEE 1800 SystemVerilog LRM, functions are not allowed to contain fork...join, fork...join_any, or fork...join_none. A compliant simulator should report this as illegal.

// // However, some simulators are more permissive and allow fork...join_none inside a function because the function itself does not consume time. They effectively treat it as spawning a background process and returning immediately.
 
//   initial begin
//     display1();
//   end
// endmodule


///////////////////caling functin nside a task ///////////

// module test;

//   function int add(int a, b);
//     return a + b;
//   endfunction

//   task run();
//     int result;
//     result = add(5, 2);
//     #4  $display("[%0t] Result = %0d",$time, result);
//   endtask

//   initial begin
//     run(); 
//   end

// endmodule


/////// fnction with all data types as return////

module test;
  
  function int add(input int a, b);
    return a + b;
 endfunction
  
  function integer count();
    return 100;
 endfunction
  
  function byte get_data();
    return 8'hAA;
 endfunction
  
  function shortint get_num();
    return 1000;
 endfunction
  
  function longint get_addr();
    return 64'h1234_ABCD_EF01_5678;
 endfunction
  
  function bit parity(bit [7:0] data);
    return ^data;
 endfunction 
  
  function logic ready();
    return 1'b1;
 endfunction
  
  function bit [7:0] get_byte();
    return 8'hA5;
 endfunction
  
  function logic [31:0] read_data();
    return 32'hDEADBEEF;
 endfunction
  
  function real average(real a,b);
    return (a+b)/2;
 endfunction
  
  function shortreal temp();
    return 36.5;
 endfunction
  
  function string get_name();
    return "Noshna";
 endfunction
  
  typedef enum {IDLE,BUSY,DONE} state_t;

 function state_t next_state();
    return BUSY;
 endfunction
  
  typedef struct {
   int addr;
   int data;
} packet_t;
  
  function packet_t get_pkt();
   packet_t pkt;
   pkt.addr = 10;
   pkt.data = 20;
   return pkt;
endfunction
  
  typedef union {
   int i;
   byte b[4];
} my_union;
  
  function my_union get_data1();
	my_union u;
	u.i = 100;
	return u;
  endfunction
  
  class packet;
   int data;
  endclass
  
  function packet create_pkt();
   packet p;
   p = new();
   p.data = 100;
   return p;
  endfunction
  
  initial begin
  packet p;
    p = create_pkt();
    $display("  %d ",p);
  end
  
  typedef int i_dataa[];
  function i_dataa dataa();
    i_dataa temp;
    temp = new[4];
    temp[0] = 1;
    temp[1] = 2;
    temp[2] = 3;
    temp[3] = 4;
   return temp; 
  endfunction  
  
  initial begin 
    int aa[];
    aa = dataa();
    $display("  %p ",aa);
  end

  typedef int aa_t[string];
function aa_t create();
    aa_t aaa;
    aaa["A"]=10;
    aaa["B"]=20;
    return aaa;
endfunction
  
/* function virtual my_if get_vif();
   return vif;
endfunction */
  
 event ev;
function event get_event();
    return ev;
endfunction 
  
 function chandle get_handle();
    chandle h;
    return h;
endfunction 
  
  function void display();
    $display("Hello");
endfunction
  
  initial begin
    
    $display("  %d ",add(3,9));
    $display("  %d ",count());
    $display("  %d ",get_data());
    $display("  %d ",get_num());
    $display("  %h ",get_addr());
    $display("  %d ",parity(10101010));    
    $display("  %d ",ready());
    $display("  %h ",get_byte());
    $display("  %h ",read_data());
     $display("  %f ",average(5,6));
    $display("  %f ",temp());
    $display("  %s ",get_name());
    $display("  %d ",next_state());    
    $display("  %d ",get_pkt());
    $display("  %d ",get_data1());
    
    $display("  %p ",create());
   // $display("  %d ",get_vif());
    $display("  %d ",get_event());
    $display("  %d ",get_handle());
    display();  
  end
endmodule














// //Calling function within the same class and of class type////

// class Packet;

//   int data;

//   function Packet create();
//     Packet p = new();
//     p.data = 100;
//     return p;
//   endfunction

//   function void display();
//     Packet p1;

//     p1 = create();      // Calling function within the same class
//     $display("Data = %0d", p1.data);
//   endfunction

// endclass

// module test;
//   Packet p;

//   initial begin
//     p = new();
//     p.display();
//   end
// endmodule








// module test;
//   int a,b;
//     task display();
//       repeat(5) begin
//         #1   $display("[%0t] b = %0d",$time,b);  //calling inside a function with delay gives an error
//       end
//       #50 $display("[%0t] here b is repeating 5 times",$time);
//     endtask
 
//   function void display1();
//     fork                 /// here using fork join none we can call task inside a function even if delay is there
//     display();
//     join_none  //fork...join_none does not wait for the child process.So the function immediately reaches endfunctionand returns in zero time.The child process is now independent.
//   endfunction
 
// //   According to the IEEE 1800 SystemVerilog LRM, functions are not allowed to contain fork...join, fork...join_any, or fork...join_none. A compliant simulator should report this as illegal.

// // However, some simulators are more permissive and allow fork...join_none inside a function because the function itself does not consume time. They effectively treat it as spawning a background process and returning immediately.
 
 
 
//   initial begin
//     display1();
//   end
// endmodule


///////////////////caling functin nside a task ///////////

//module test;

//   function int add(int a, b);
//     return a + b;
//   endfunction

//   task run();
//     int result;
//     result = add(5, 2);
//     #4  $display("[%0t] Result = %0d",$time, result);
//   endtask

//   initial begin
//     run();
//   end

// endmodule




///Calling function within the same class and of class type////

class Packet;

  int data;

  function Packet create();
    Packet p = new();
    p.data = 100;
    return p;
  endfunction

  function void display();
    Packet p1;

    p1 = create();      // Calling function within the same class
    $display("Data = %0d", p1.data);
  endfunction

endclass

module test;
  Packet p;

  initial begin
    p = new();
    p.display();
  end
endmodule

///////// static function and automatic within module and class /////
/*
| `static function`                                | `function static`                                |
| ------------------------------------------------ | ------------------------------------------------ |
| Makes the **method** static.                     | Makes the **function's local variables** static. |
| Belongs to the **class**, not to an object.      | Belongs to an **object** (instance method).      |
| Can be called without creating an object.        | Requires an object to call it.                   |
| Cannot access non-static class members directly. | Can access all class members.                    |
| Syntax: `static function int add();`             | Syntax: `function static int add();`             |
*/


////In module, there is no static function because module subroutines are already static by default (unless declared automatic).

//Effect on a global (module) variable

// module test;

//   int i = 0;

//   function int count();
//     i++;
//     return i;
//   endfunction

//   initial begin
//     $display("%0d", count());
//     $display("%0d", count());
//     $display("%0d", count());
//   end

// endmodule

//Effect on local variables

// module test;
// int j = 0;
//   function int count();
//     j++;
//     return j;
//   endfunction

//   initial begin
//     $display("%0d", count());
//     $display("%0d", count());
//     $display("%0d", count());
//   end

// endmodule

// function static for global variables
// module test;
// int j=0;
//   function static int count();
    
//     j++;
//     return j;
//   endfunction

//   initial begin
//     $display("%0d", count());
//     $display("%0d", count());
//     $display("%0d", count());
//   end

// endmodule

//function static for local variables
// module test;
// int j=0;
//   static function int count();
//    //  int j=0;
//     j++;
//     return j;
//   endfunction

//   initial begin
//     $display("%0d", count());
//     $display("%0d", count());
//     $display("%0d", count());
//   end

// endmodule


//Automatic function for glbal variables

// module test;
// int j = 0;
//   function automatic int count();
   
//     j++;
//     return j;
//   endfunction

//   initial begin
//     $display("%0d", count());
//     $display("%0d", count());
//     $display("%0d", count());
//   end
// endmodule

//automatic function for local variables
// module test;

//   function automatic int count();
//     int j = 0;
//     j++;
//     return j;
//   endfunction

//   initial begin
//     $display("%0d", count());
//     $display("%0d", count());
//     $display("%0d", count());
//   end
// endmodule

////////// Inside a class automatic for local variables //////////////

// class A;
 
//  function int count();   /// by default here function is automatic
//    int i;
//     i +=2;
//     return i;
//   endfunction
 
// endclass

// module test;
//   A a;
 
//   initial begin
//     a = new();
//     $display("%0d", a.count());
//     $display("%0d", a.count());
//     $display("%0d", a.count());
//   end

// endmodule


////////// Inside a class automatic for local variables //////////////

// class A;
 
//   function static int count(); //static applies to the local variable i inside the function
//     int i;
//     i++;
//     return i;
//   endfunction
 
// endclass

// module test;
//   A a;
 
//   initial begin
//     a = new();
//     $display("%0d", a.count());
//     $display("%0d", a.count());
//     $display("%0d", a.count());
//   end

// endmodule


// class A;
//  static int i;
//   static function int count(); //static applies to the function itself, NOT the local variables.don't need to create an object (new()) to call this function
//    // int i;
//     i++;
//     return i;
//   endfunction
 
// endclass

// module test;
//  A aa;
//   initial begin
//     aa = new();
//     $display("%0d", aa.count());
//     $display("%0d", aa.count());
//     $display("%0d", aa.count());
//   end

// endmodule

////////////////////calling function inside a function///////////////////////////////////////////

// module test;

//   function int add(int x, int y);
//     return x + y;
//   endfunction

//   int a = 10;
//   int b = 20;
//   int c = 30;
//   int d = 40;

//   initial begin
//     $display("Result = %0d", add(add(a, b), add(c, d)));
//   end

// endmodule

////////////////////////////////////////////////////////////////

// class Packet;

//   int data;

//   function Packet create();
//     Packet p = new();
//     p.data = 100;
//     return p;
//   endfunction

//   function void display();
//     Packet p1;

//     p1 = create();      // Calling function within the same class
//     $display("Data = %0d", p1.data);
//   endfunction

// endclass

// module test;
//   Packet p;

//   initial begin
//     p = new();
//     p.display();
//   end
// endmodule

// class parent;
//    bit [31:0] data;
//  int id;
 
//    protected function void display();
//     $display("Parent clas====>>> Value of data = %0d, id = %0d", data, id);
//   endfunction
// endclass

// class child_A extends parent;
// function void display();
// //    data = 200;
// //     id   = 2;
//     $display("Child (protected) ===>>> data=%0d, id=%0d", data, id);
//   endfunction
// endclass


// module class_example;
//  parent p;
//   child_A c;
 
//   initial begin
//     p=new();
//     c=new();
   
//     p.display();
//     c.display();
   
//   //  c.data=100;
//   end
// endmodule


// class Parent;
 
//   local int a;

//   protected function void display();
//     $display("\nInside Parent display() method calling");
//   endfunction

// endclass


// class Child extends Parent;

//   function void test();
//     $display("Inside Child test() method calling\n");
//     display();      // Accessing Parent's protected method
//   endfunction

// endclass


// module tb;

//   Child c;
//   Parent p;

//   initial begin

//     c = new();
//     p = new();

//     c.test();
   
//   //  p.a=10;

//     // c.display();   // ERROR: protected method

//   end

// endmodule


// accessing the local variable

class Parent;

  local int a;
  protected int b;

  // Setter for local variable
 
  function void set_value(int value);
    a = value;
  endfunction

  // Getter for local variable
  function int get_value();
    return a;
  endfunction

  function void display();
    $display("Parent Display : a = %0d, b = %0d", a, b);
  endfunction

endclass


class Child extends Parent;

  // Accessing protected variable directly
  function void child_class();
    b = 100;
  endfunction

  function void child_display();
    // Cannot access 'a' directly, so use getter
    $display("Child Display : a = %0d, b = %0d", get_value(), b);
  endfunction

endclass


module test;

  Child c;

  initial begin

    c = new();

    c.set_value(50);     // Sets local variable 'a'
    c.child_class();     // Sets protected variable 'b'

    c.display();         // Parent method
    c.child_display();   // Child method

  end

endmodule

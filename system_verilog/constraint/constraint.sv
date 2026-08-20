
// class unique_generator;
//   rand int a[10];

//   constraint c1 {
//     foreach (a[i]) {
//       a[i] inside {[1:10]};

//       foreach (a[j]) {
//         if (i != j) {
//           a[i] != a[j];
//         }
//       }
//     }
//   }
// endclass
         
//          module test;

//   unique_generator u;

//   initial begin
//     u = new();

//     assert(u.randomize());

//     foreach (u.a[i]) begin
//       $display("a[%0d] = %0d", i, u.a[i]);
//     end

//   end

// endmodule
//////////////////////////////////////////////

// class unique_value;
 
//   rand bit [3:0] value;
 
//   bit [3:0] queue[$];

//   constraint unique_c {
//     !(value inside {queue});
//   }

//   function void post_randomize();
//     queue.push_back(value);
   
//     if (queue.size() == 16) begin
     
//       queue.delete();
//     end
//   endfunction
// endclass

// module tb;
//   unique_value gen;

//   initial begin
//     gen = new();
 
//     repeat (10) begin
//       if (gen.randomize()) begin
//         $display("Generated Value: %0d", gen.value);
//       end
//     end
//   end
// endmodule


///// Difference between rand and randc  /////////////////////

// class packet;
//   rand int rand_value;
//   randc int randc_value;
 
//   constraint c1 {
//     rand_value inside {[1:5]};
//   }
 
//   constraint c2 {
//     randc_value inside {[1:5]};
//   }
 
// endclass


// module test;

//   packet p = new();

//   initial begin
//     repeat (10) begin
//       assert(p.randomize());
//       $display("rand_value = %0d\trandc_value = %0d", p.rand_value, p.randc_value);
     
     
//     end
//   end

// endmodule

///pre and post randomization ////////

// class A;

//   rand int a;
//   rand int b;

//   real aaa;
//   real bbb;

//   constraint c1 {
//     a inside {[1:100]};
//     b inside {[1:100]};
//   }

//   function void pre_randomize();
//     $display("Before randomization");
//   endfunction

//   function void post_randomize();
//     $display("After randomization");

//     aaa = a / 4.0;
//     bbb = b / 4.0;   ///SV randomize doesnot produce random real values so make changes in postrandomization
//     $display(" a = %d b = %d",a,b);
//   endfunction

// endclass


// module test;

//   A aa;


//   initial begin

//     aa = new();

//     repeat(10) begin

//       assert(aa.randomize());

//       $display("aaa = %2f  bbb = %2f", aa.aaa, aa.bbb);

//     end

//   end

// endmodule



// //////constraints/////
// class packet;

//   rand int addr;
//   rand int data;
//   rand bit write;
//   rand bit enable;

//   rand int array[5];

//   // RANGE CONSTRAINT
 
//   constraint c {
//     addr inside {[0:100]};
//     data inside {[1:255]};
//   }
// // INSIDE CONSTRAINT
 
// //   constraint c_inside {
// //     addr inside {10, 20, 30, 40, 50};
// //   }

//   /// DIST CONSTRAINT
//   constraint c_dist {
//     data dist {
//       10 := 20,
//       20 := 30,
//       30 := 20,
//       145 := 25,
//       160 :=5
//     };
//   }

//   // CONDITIONAL CONSTRAINT
 
//   constraint c_if {
//     if (write)
//       data inside {[100:200]};
//     else
//       data inside {[1:50]};
//   }

//   // IMPLICATION CONSTRAINT
 
//   constraint c_implication {
//     enable -> addr inside {[45:50]};
//   }
//   constraint ena {
//     enable dist {1 := 90, 0 := 10};}

//   // ARRAY CONSTRAINT
 
//   constraint c_array {
//     foreach (array[i])
//       array[i] inside {[0:100]};
//   }

//   // ARRAY RELATIONSHIP
 
//   constraint c_array_relation {
//     foreach (array[i])
//       if (i > 0)
//         array[i] > array[i-1];
//   }

//   // UNIQUE VALUES
 
//   constraint c_unique {
//     unique {array};
//   }

//   //  SOLVE BEFORE
 
//   constraint c_solve {
//     solve write before data;
//   }

// endclass


// module test;

//   packet p;

//   initial begin

//     p = new();

//     repeat (5) begin

//       if (p.randomize()) begin

//         $display("addr  = %0d", p.addr);
//         $display("data  = %0d", p.data);
//         $display("write = %0d", p.write);
//         $display("enable = %0d", p.enable);

//         foreach (p.array[i])
//           $display("array[%0d] = %0d", i, p.array[i]);

//       end
//       else begin
//         $display("Randomization FAIlED");
//       end

//    end

//   end

// endmodule


/////////////

// class power;
//   randc int a;
//   rand bit  [19:0]b;
//   rand bit [7:0]c;
//   constraint c_ac {a inside {[1:2000]} ;}
//   constraint c_a { $onehot(a)
//   ;}
//   constraint c_b { foreach(b[i])
//     if (b[i] == 1 && i <19)
//       b[i+1] == 0 
//   ;}
//   constraint c_c { foreach(c[j]) {
//     if(j%2 == 0)
//       c[j] == 1;
//       else
//         c[j] == 0;
//   }
//     }
                  
     
// endclass

// module tb;
//   initial begin
//     power p_h = new();
//     repeat(20) begin
//       p_h.randomize();
//       $display("  %d  ",p_h.a);
//       $display ("  %0b  ",p_h.b);
//       $display(" %0b  ",p_h.c);
//     end
//   end
// endmodule

// class pay;
//   rand bit [7:0] playload[];
//    int que[$];
//   constraint playl{ playload.size() == 5;
//                    foreach(playload[i]) 
//                      playload[i] inside {[1:100]}//que.size() == 15
//                    ;}           
                  
//                   function void post_randomize();
                    
//                     foreach(playload[i]) begin
//                       $display("  %d ",playload[i]);
//                       que.push_back(playload[i]);
                      
//                       if(que.size() > 0) begin
//                         playload[i] = que.pop_front() *2;
//                         $display(" %d ",playload[i]);
//                       end                
//                     end
//                   endfunction
// endclass

// module tb();
//   pay p_h;
//   initial begin
//     p_h = new();
//     repeat(3) begin
//       p_h.randomize();
//     end
//   end
// endmodule

/////////////////////////////////////////////////////////////
// class dist_c;
//   rand bit [9:0] a;
//  // constraint c_a { a dist { [1:100] :/ 9 , [101:200] :/ 1 }  // waightage for avarage values
//   //  ;}
//   constraint c_ab{ a dist { [1:100] := 9 , [101:200] := 1 }  // waightage for each values
//     ;}
// endclass

// module tb();
//   dist_c h;
//   initial begin
//      h = new();
//     repeat(20) begin
//       h.randomize();
//       $display(" %d ",h.a);
//     end
//   end
// endmodule

///////////////////////////////////////

// class random_values;
//   randc int a;
//   real floting_values;
//   constraint c_a { a inside {[100:110]}
//     ;}
  
//   function void post_randomize();
//      begin
//        floting_values = (a/10.0);
//        $display("  %2f  ",floting_values);
//     end
//   endfunction
// endclass

// module tb();
//   random_values r_h;
//   initial begin
//     r_h = new();
//     repeat(10) begin
//       r_h.randomize();
//       $display("     ");
//     end
//   end
// endmodule


// class uniq_arr;
//   rand bit [9:0] array[];
//   constraint c_size { array.size() == 15;
//                      foreach(array[i])
//                        array[i] inside {[20:67]}
//     ;}
//   constraint c_uni { unique{array}
//   ;}
//   constraint c_even { foreach(array[i]) {
//    							 if(i%2 == 0) 
//                                array[i] % 2 == 0; }
//                     }
  
  
//     constraint c_sum { array.sum() < 550
//       ;}
//     
// endclass

// module tb();
//   uniq_arr u_h;
//   initial begin
//     u_h = new();
//     repeat(10) begin
//     u_h.randomize();
//       $display("array %p   sum = %d",u_h.array,u_h.array.sum());
//     end
//   end
// endmodule


// class uniq_arr;
//   rand bit [19:0] array[];
//   constraint c_size { array.size() == 15;}
//   constraint cc {
//                      foreach(array[i])
//                        array[i] inside {[1:200]}
//     ;}
//   constraint c_uni { unique{array}
//  ;}
//     constraint c_diff { foreach(array[i])
     
//       array[i] == ((i < 2) ? (2*i + 1) : (i*i + 1))
//       ;}
// endclass

// module tb();
//   uniq_arr u_h;
//   initial begin
//     u_h = new();
//     repeat(10) begin
//     u_h.randomize();
//       $display("array %p   sum = %d",u_h.array,u_h.array.sum());
//     end
//   end
// endmodule
////////////////////////////////////////


//fibonacci seeries
// class fib;
//   rand int fib[10];

//   constraint c1 {
//     foreach (fib[i]) {
//       if (i == 0)
//         fib[i] == 0;
//       else if (i == 1)
//         fib[i] == 1;
//       else
//         fib[i] == fib[i-1] + fib[i-2];
//     }
//   }
// endclass

// module test;
//   fib f;

//   initial begin
//     f = new();

//     f.randomize();
//       foreach (f.fib[i])
//         $display("fib[%0d] = %0d", i, f.fib[i]);
//     end

// endmodule



/// 2, 4, 12, 14, 42, 44, 132, 134...

// class con;
//   rand int a[];

//   constraint c1 {
//     a.size() == 20;
//   }

//   constraint c2 {
//     a[0] == 2;

//     foreach (a[i])
//       if (i > 0)
//         if (i % 2 == 0)
//           a[i] == a[i-1] * 3;
//         else
//           a[i] == a[i-1] + 2;
//   }
// endclass


// module test;
//   con c;

//   initial begin
//     c = new();

//     if (c.randomize())
//       foreach (c.a[i])
//         $display("a[%0d] = %0d", i, c.a[i]);
//     else
//       $display("Randomization failed");
//   end
// endmodule


////1, 2, 5, 10, 17, 26, 37, 50, 65, 82
// class A;
//   rand int a[10];

//   constraint c1 {
//     foreach (a[i])
//       a[i] == (i * i) + 1;
//   }
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize())
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);
//     else
//       $display("Randomization failed");
//   end
// endmodule

///1, 2, 3, 4, 5, 4, 3, 2, 1

// class A;
//   rand int a[10];

//   constraint c1 {
//     foreach (a[i])
//       if(i<5)
//         a[i]==i+1;
   
//     else
//       a[i] == 9-i;
//   }
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize())
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);
//     else
//       $display("Randomization failed");
//   end
// endmodule

///1221122112211.....

// class A;
//   rand int a[10];

//   constraint c1 {
//     foreach (a[i])
//       if(i%4 ==0 || i%4 ==3)
//         a[i] == 1;
   
//     else a[i] == 2;
//   }
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize())
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);
//     else
//       $display("Randomization failed");
//   end
// endmodule


/// 2D ynamic array
// class A;
//   rand int a[][];

//   constraint c1 {
//     a.size() == 10;

//     foreach (a[i])
//       a[i].size() == 10;
//   }

//   constraint c2 {
//     foreach (a[i])
//       foreach (a[i][j])
//         a[i][j] == j + 1;
//   }
// endclass


// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize())
//       foreach (aa.a[i])
//         foreach (aa.a[i][j])
//           $display("a[%0d][%0d] = %0d", i, j, aa.a[i][j]);
//     else
//       $display("Randomization failed");
//   end
// endmodule


/////Armstrong number////

// class A;
//   rand int a;
//   rand int d1, d2, d3;

//   constraint c1 {
//     a == d1*100 + d2*10 + d3;

//     d1 inside {[1:9]};
//     d2 inside {[0:9]};
//     d3 inside {[0:9]};

//     a == d1**3 + d2**3 + d3**3;
//   }
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();
   
//     repeat(10) begin
   
//     aa.randomize();

//       $display("a = %0d", aa.a); end
//   end
// endmodule


////solve before constraint.///

// class A;
//   rand int a, b;
//   rand int sum1, sum2;

//   constraint c1 {
//     a inside {[10:20]};
//     b inside {[10:20]};

//     sum1 == a + b;
//     sum2 == sum1 + sum1;

//     solve sum1 before sum2;
//   }
// endclass


// module test;
//   A aa;

//   initial begin
//     aa = new();

//     repeat(10) begin
//       if (aa.randomize())
//         $display("a=%0d b=%0d sum1=%0d sum2=%0d",
//                  aa.a, aa.b, aa.sum1, aa.sum2);
//       else
//         $display("Randomization failed");
//     end
//   end
// endmodule


//Write a constraint of size 10 first five should be increment order and next five  should be decrement order and all the elements should be divisible by 5?

// class A;
//   rand int a[10];

//   constraint c1 {
//     foreach (a[i]) {
//       a[i] inside {[1:100]};
//       a[i] % 5 == 0;

//       if (i > 0)
//         if (i < 5)
//           a[i] > a[i-1];
//         else
//           a[i] < a[i-1];
//     }
//   }
// endclass


// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize())
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);
//     else
//       $display("Randomization failed");
//   end
// endmodule


////Write a constraint every 3rd index in an array should be divisible by 2  ex 2, 5, 8 index the number should be divisible by 2.

// class A;
//   rand int a[10];

//   constraint c1 {
//     foreach (a[i]) {
//       a[i] inside {[10:100]};

//       if (i % 3 == 2)
//         a[i] % 2 == 0;
//     }
//   }
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize())
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);
//     else
//       $display("Randomization failed");
//   end
// endmodule

//// 0,2,1,3,4,6,5,7,8
// class A;
//   rand int a[20];

//   constraint c1 {
//     foreach (a[i])
//       if (i % 4 == 0)
//         a[i] == i;
//       else if (i % 4 == 1)
//         a[i] == i + 1;
//       else if (i % 4 == 2)
//         a[i] == i - 1;
//       else
//         a[i] == i;
//   }
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize())
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);
//     else
//       $display("Randomization failed");
//   end
// endmodule


//// Write a code random generate 10 real numbers between 1.356 to 2.683.

// class A;
//   rand real a[20];
//   real b[20];

//   constraint c1 {
//     foreach (a[i])
//       a[i] inside {[1356:2683]};
//   }

//   function void post_randomize();
//     foreach (a[i])
//       b[i] = a[i] / 1000.0;
//   endfunction
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize()) begin
//       foreach (aa.a[i])
//         $display("a[%0d] = %0.3f, b[%0d] = %0.3f",
//                  i, aa.a[i], i, aa.b[i]);
//     end
//     else
//       $display("Randomization failed");
//   end
// endmodule


//What is the constraint to generate the pattern 0 1 0 2 0 3 0 4 0 5 0 6 0 7 0 8 0 9 0 1 0 2 0 3 0 4 0 5

class A;
  rand int a[30];

  constraint c1 {
    foreach (a[i]) {
      a[i] inside {[0:9]};
   
  if(i<18)
      if(i%2==0)
        a[i]==0;
    else
      a[i] == (i+1)/2;
  else
    a[i] == a[i-18];
  }
     
  }
endclass

module test;
  A aa;

  initial begin
    aa = new();

    if (aa.randomize()) begin
      foreach (aa.a[i])
        $display("a[%0d] = %0d",
                 i, aa.a[i]);
    end
    else
      $display("Randomization failed");
  end
endmodule


/// Write a constraint to generate a random value for var1[7:0] with in 50 and var2[7:0] with the non epeated value in every randomization?

// class A;
//   rand int a[20];
//   int b[20];                         // without temp  b[$]   b = a.unique();

//   constraint c1 {
//     foreach (a[i])
//       a[i] inside {[0:100]};
//   }

//   function void post_randomize();
//     int temp[$];

//     temp = a.unique();

//     foreach (temp[i])
//       b[i] = temp[i];
//   endfunction
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize()) begin
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);

//       foreach (aa.b[i])
//         $display("b[%0d] = %0d", i, aa.b[i]);
//     end
//     else
//       $display("Randomization failed");
//   end
// endmodule


////// What is the constraint to generate the pattern 9 7 5 3 1 8 6 4 2 0
  
// class A;
//   rand int a[10];

//   constraint c1 {
//     foreach (a[i])
//       if (i < 5)
//         a[i] == 9 - (i * 2);
//       else
//         a[i] == 8 - ((i-5) * 2);
//   }
// endclass

// module test;
//   A aa;

//   initial begin
//     aa = new();

//     if (aa.randomize()) begin
//       foreach (aa.a[i])
//         $display("a[%0d] = %0d", i, aa.a[i]);
//     end else
//       $display("Randomization failed");
//   end
// endmodule



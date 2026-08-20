// module test;
//   int a;
//   initial begin
//     a=7;
//     force a=1;
//     force a = 2;
//     $display("%0d",a);
//     release a;
//      $display("%0d",a);
//   end
//     endmodule

// module test;
//   bit [3:0] a;
 
//   initial begin
//     for(a=0;a<16;a++)
//       $display("%0d",a);
//   end
// endmodule

// module test;
//   bit [3:0][2:0] a [100];
 
 
 
//   int i,j,k;
//   int temp;
 
//   initial begin
//     foreach(a[i])begin
//       a[i] = $urandom_range(1,100);
 
//   //  $display("a[%0d][%0d][%0d] = %0p",i,j,k,a[i][j][k]);
//       $display("a[%0d]",i,a[i]);
//     end
//      $display("\n");
//     for(i=0;i<50;i++)
//       begin
//         temp=a[i];
//         a[i] = a[99-i];
//         a[99-i]=temp;
// // $display("a[%0d][%0d][%0d] = %0p",i,j,k,a[i][j][k]);
//         $display("a[%0d]=%0d,\ta[%0d]=%0d",i,a[i],99-i,a[99-i]);
//    //     $display("a[%0d]=%0d",i,a[i]);
//     end
   
//   end
// endmodule



// module test;
//   int a[],i;
 
 
//   initial begin
//     a=new[5];
//     foreach(a[i]) begin
//       a[i]=$urandom_range(1,100);
//       $display("a[%0d]=%0d",i,a[i]);
     
//       a=new[10](a);
     
//     end
//   end
// endmodule


// module test;
//   int a[][][],i,j,k;
 
 
//   initial begin
//     a=new[5];
//     foreach(a[i]) begin
//       a[i]=new[4];
 
//       foreach(a[i,j])begin
//         a[i][j]=new[2];
//         foreach(a[i,j,k]) begin
         
//           a[i][j][k]=$urandom_range(1,100);
//           $display("a[%0d][%0d][%0d]=%0d",i,j,k,a[i][j][k]);
   
//     end
//       end
//               end
//   end
// endmodule

// module test;
//   typedef class B; //forwod declaration by doing like this compiler will assume class B is exist and it willwait ntil class B is available
   
//     class A;
//       B b1;    //So here error will not arise
//     endclass
   
//     class B;
//       A a;
//     endclass
//          endmodule
   
/////////////////////////////////////////////////////////////////////////////

// module top;

//   typedef struct  packed {            // *size
//     int a;
//     integer aba;
//     byte bb;
//     bit [3:0] GFC;
//     bit [7:0] VPI;
// bit [11:0] VCI;
// bit CLP;
// bit [3:0] PT ;
// bit [7:0] HEC;
// bit [7:0] Payload;
// bit [2:0] filler;
//   } my_struct;

//   initial begin
//     my_struct s;
   

//    s.VPI = 100;
//    s.Payload = 12;
//     $display("VPI = %0d",s.VPI);
//      $display("VPI = %0d",s.Payload);
//   end
// endmodule

// //////////////////////////////////////////

// module union_example;

//   typedef union  {
//     logic [31:0] word;
//     logic [31:0] data;
//     logic [31:0] data1;
//     byte vv;
//     bit kk;
//   } my_union;

//   my_union u;

//   initial begin

//     // Write through 'word'
//     u.word = 32'h11111111;
//     u.data = 32'h12345678;
   

//     $display("After writing word:");
//     $display("u.word = %h", u.word);
//     $display("u.data = %h", u.data);
//     $display("u.data1 = %h", u.data1);

//     $display("--------------------------------");

//     // Write through 'data'
//      u.data1 = 32'h11111111;

//     $display("After writing data:");
//     $display("u.word = %h", u.word);
//     $display("u.data = %h", u.data);
//     $display("%b", u.data1);
   
//     u.vv = 8'b10101010;
   
//     $display("%b",u.data1);
//     u.kk = 1'b1;
//     $display("%b",u.data1);

//   end

// endmodule


///////////////////////////////////////////////

// module union_struct_example;

//   typedef struct packed {

//     logic [15:0] addr;
//     logic [15:0] data;

//      union packed {
//       logic [31:0] word;
//        logic [31:0] word2;
//     } pkt;

//   } my_struct_t;

//   my_struct_t u;

//   initial begin

//     // Assign to struct members
//     u.addr = 16'hABCD;
//     u.data = 16'h1234;

//     // Assign to union member
//     u.pkt.word = 32'h56789ABC;

//     $display("addr = %b", u.addr);
//     $display("data = %b", u.data);
//     $display("word = %b", u.pkt.word);
//     $display("word = %b", u.pkt.word2);

//   end

// endmodule

///////////////////////////////////////////////////////

// module union_struct_example;

//   typedef union  {

//     logic [15:0] addr;
//     logic [15:0] data;
//      bit kk;
   
//      struct packed {
//        logic [31:0] word;
//        bit [7:0] sa;
//        byte sb;
//     } pkt;
   
//     union packed {
//       logic [31:0] un_word;
//       bit [31:0] un_sa;
     
//     } my_union;
//   } my_struct_t;

//   my_struct_t u;

//   initial begin

//     // Assign to struct members
//     u.addr = 16'hA;
//     u.data = 16'h1;
//     $display("addr = %b", u.addr);
//     $display("data = %b\n", u.data);

//     // Assign to union member
//     u.pkt.word = 32'h7;

   
//     $display("word = %b", u.pkt.word);
//     $display("addr = %b", u.addr);
//     u.kk = 1'b1;
//     $display("word = %b", u.pkt.word);
//     $display("addr = %b", u.kk);

//   end

// endmodule

// module union_struct_example;

//   typedef union  {

//     logic [4:0] ua;   //6 bit
//     bit [5:0] ub;
   
//     struct {
//       byte sa; //40 bit
//       int sb;
//     } str1;
   
//     union {
//       logic [5:0] uua;
//       byte uub;           //32 bit
//       int uuc;
     
//       union {
//         int uuua;    //32 bit        
//         byte uuub;
       
//         struct {
//           bit [5:0]ssa;
//           logic [2:0]ssb;  //18 bit
         
//           union {
//             int uuuua;
//             byte uuuub;  //32 bt
//           } uuuu;
//         } str2;
//       }uuu;
//     } uu;
//   }u;
   
 

//   initial begin

//     u uk;
//     uk.uu.uuu.str2.uuuu.uuuua = 54;
   
//     $display("addr = %b", uk.uu.uuu.str2.uuuu.uuuua);

//   end

// endmodule

module tb;
  /// int a[5] ///
//   int a;
//   initial begin
//   a=$urandom_range(32,72);
//   $display("a[5] = %d",a[5]);
//   $display("a = %b",a);
//   end
  
  ////// bit and  logic assigning///
//   bit[4:0]a= 5'b11110;
//   logic[7:0]b= 8'b010110xz;
//   reg[8:0]c =  9'b110011001;
//   initial begin
//   c=b;
//     $display("c = %b",c);
//   a=b; // xz = 00 difault bit 
//   b=a; // extra bits 0's
//   c=a; 
//     $display("a = %0b  /n b = %b   /n  c = %b ",a,b,c);  
//   end
  
	//////// multi dimentional array ///
//   bit [3:0][2:0] a [5][3];
//   int i,j,k,l;
//   initial begin
//     //a = $urandon_range(1,5);
//     foreach(a[i,j,k,l]) begin
//       a[i][j][k][l] = $urandom;
//       $display("a[%0d][%0d][%0d][%0d]= %p",i,j,k,l,a[i][j][k][l]);
//     end
//       $display("\n a[%0d][%0d][%0d][%0d]= %0p",4,2,2,2,a[i][j][k][l]);
//   end
//////////////////////// force and $diposite///////////
	int a = 10;
  initial begin
  $deposit(a,7);
  $display("a = %0d",a);
   #6;
    a= 5;
    $display("a = %0d",a);
    force a = 9;
    $display("a = %0d",a);
    #7
    a= 6;
    $display("a = %0d",a);
    release a;
    a = 0;
    $display("a = %0d",a);
  end
endmodule

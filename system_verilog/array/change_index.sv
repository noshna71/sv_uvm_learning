module tb;
  int a = 235,b = 1;
 
  initial begin 
  
    $display("a = %b b = %b",a,b);
    b = b<<5;
    $display("b = %b",b);
    b = ~b;
    $display("b = %b",b);
    a = a&b;
    $display("a = %b b = %b ",a,b);
    b = ~b;
    a = a|b;
    $display("a = %b b = %b ",a,b);  
  end
  
  
endmodule

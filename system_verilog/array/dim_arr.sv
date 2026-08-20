//-------------------------2D array-----------------------------------------

//module sv;
  
  //---------------------------1.[][]-----------------------------------
//   int a[][];
//   initial begin
//     a=new[5];
//     foreach(a[i]) begin
//       a[i]=new[3];
//     end
//     foreach(a[i,j]) begin
//       a[i][j]=$urandom_range(1,100);
//     end
//     $display("a=%p",a);
//     a[1][1]=9;
//     $display("after=%p",a);
//     $display("%d",a[1][1]);
    
    
//   end

    
//------------------------------2.[][$]------------------------------------

// module sv;
//     int a[][$];
//   initial begin
//     a=new[5];
//     foreach(a[i]) begin
//      // foreach(a[j]) begin
//        for(int j=0;j<4;j++) begin
//       a[i].push_front($urandom_range(10,90));
//          $display("a[%0d][%0d]=%0d",i,j,a[i][j]);
//     end
//   end    
//      $display("a=%p",a);
//     $display("%d",a[2][3]);
//     a[2][3]=22;
//     $display("a=%p",a);
//     a[2].push_back(33);
//      $display("a=%p",a);
//   end
// endmodule

  //---------------------------------3.[][string]-----------------------------
  
//   int a[][string];
//   initial begin
//     a=new[5];
//     foreach(a[i]) begin
//       for(int j=0;j<3;j++) begin
//         a[i][$urandom_range(70,80)]=$urandom_range(10,30);
//       end
//     end
//     $display("%p",a);
//     a[3]["J"]=45;
//     $display("%p",a);
//   end
  
  //----------------------------4.[$][]---------------------------------------
  
//   int a[$][];
//   initial begin
//     for(int i=0;i<5;i++) begin
//       a[i]=new[2];
//     end
//       foreach(a[i,j]) begin
        
//         a[i][j]=$urandom_range(5,20);
//         $display("a[%0d][%0d]=%0d",i,j,a[i][j]);
//       end
    
//     $display("a=%p",a);
//     $display("a[4][0]=%0d",a[4][0]);
//     a.pop_back();
//     $display("a=%p",a);
    
//   end
    
  //---------------------------5.[$][$]----------------------------------
  
//   int a[$][$];
//   initial begin
//     for(int i=0;i<5;i++) begin
//       for(int j=0;j<3;j++) begin
//         a[i].push_front($urandom_range(1,50));
//       end
//     end
//     $display("a=%p",a);
//     a.pop_back();
//     $display("a=%p",a);
//   end
  
  //---------------------------6.[$][string]-----------------------------------
  
//   int a[$][string];
//   initial begin
//     for(int i=0;i<4;i++) begin
//       for(int j=0;j<3;j++) begin
//         a[i][$urandom_range(65,70)]=$urandom_range(10,30);
//       end
//     end
//     $display("%p",a);
//     a.pop_front();
//     $display("%p",a);
//     a[0]["c"]=33;
//     $display("%p",a);
    
//   end
  
  //-------------------------7.[string][]-----------------------------------
  
//   int a[string][];
//   initial begin
//     for(int i=0;i<4;i++) begin
//       a[$urandom_range(65,80)]=new[3];
//     end
//     foreach(a[i,j]) begin
//       a[i][j]=$urandom_range(1,30);
//     end
//     $display("a=%p",a);
//     a["M"][1]=45;
//     $display("a=%p",a);
//   end

  //-----------------------------[string][string]-------------------------
  
//   int a[string][string];
//   initial begin
//     for(int i=0;i<4;i++) begin
     
//       a[$urandom_range(65,80)][$urandom_range(65,90)]=$urandom_range(1,40);
//     end
    
//     $display("a=%p",a);
//   end
      
//--------------------------[string][$]--------------------------------
  
//   int a[string][$];
//   string char;
//   initial begin
//     for(int i=0;i<3;i++) begin
//       char=$urandom_range(65,80);
//       //a[$urandom_range(65,80)];
//       for(int j=0;j<5;j++) begin
//         a[char].push_front($urandom_range(1,40));
//         $display("a[%0s][%0d]=%0d",char,j,a[char][j]);
      
//     end
//     end
//     $display("a=%p",a);
//     $display("a[G][4]=%0d",a["G"][4]);
//   end
  
  
  //endmodule


//----------------------------3D array---------------------------------------------
//-----------------------1.[][][]------------------------------------------------

//module sv;
//   int a[][][];
//   initial begin
//     a=new[3];
//     foreach(a[i]) begin
//       a[i]=new[2];
//     end
//     foreach(a[i,j]) begin
//       a[i][j]=new[2];
//     end
//     foreach(a[i,j,k]) begin
//       a[i][j][k]=$urandom_range(1,100);
//     end
//     $display("%p",a);
//   end
// endmodule
  
  //-------------------------2.[$][$][]-------------------------------------------
  
// module sv;
//   int a[$][$][];
//   initial begin
//     for(int i=0;i<3;i++) begin
//       for(int j=0;j<3;j++) begin
//         a[i][j]=new[2];
//       end
//     end
//       foreach(a[i,j,k]) begin
//         a[i][j][k]=$urandom_range(1,50);
//         $display("a[%0d][%0d][%0d]=%0d",i,j,k,a[i][j][k]);
//     end
//     $display("%p",a);
//     $display("%0d",a[2][0][0]);
//   end
//endmodule

//-------------------------3.[][][$]---------------------------------------------------

// module sv;
//   int a[][][$];
//   initial begin
//     a=new[3];
//     for(int i=0;i<3;i++) begin
//       a[i]=new[3];
//     end
//     foreach(a[i,j])begin
//       for(int k=0;k<3;k++)begin
//         a[i][j].push_back($urandom_range(1,100));
//         $display("a[%0d][%0d][%0d]=%0d",i,j,k,a[i][j][k]);
//     end
//     end
//     $display("%p",a);
//   end
// endmodule

//-------------------------4.[][][string]----------------------------------------------

// module sv;
//   int a[][][string];
//   string str;
  
//   initial begin
//     a=new[3];
//     foreach(a[i]) begin
//       a[i]=new[3];
    
//     foreach(a[i][j]) begin
//       for(int k=0;k<2;k++) begin
//         str = $urandom_range(65,80);
//         a[i][j][str]=$urandom_range(1,100);
//         $display("a[%0d][%0d][%0s] : %0d",i,j,str,a[i][j][str]);
//       end
//     end
//     end
//     $display("%p",a);
//   end
// endmodule

//---------------------------5.[][$][string]------------------------------------------

module sv;
  bit [31:0] a[][$][string];
  string str;
  
  initial begin
    a=new[4];
    foreach(a[i]) begin
      for(int j=0;j<3;j++) begin
        for(int k=0;k<2;k++) begin
        str=$urandom_range(65,80);
          a[i][j][str].push_front($urandom_range(1,100));
        end
      end
    end
    $display("%p",a);
  end
endmodule
        

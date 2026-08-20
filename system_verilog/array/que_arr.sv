module tb;
  class aa;
    rand byte unsigned a[];
    constraint c_a {a.size == 10;a.sum() == 500; }
 //   constraint c1{a inside{[1:100]};}
   // constraint cc { a inside{[1:100]}
   //               ;}
//     constraint c_b { a.sum == 500
//                   ;}
//                   //a.sum == 500;}
   
  endclass  
  initial begin
    aa a_h = new();
    a_h.randomize() with {
    a.sum == 500;
};
    //a_h.randomize(
    $display(" a = %d  /n sum = %d ",a_h.a,a_h.a.sum); 
  end
                 
endmodule
// //simple queue

// module top;

//   int a[$];

//   initial begin
//     for (int i = 0; i < 10; i++)
//       a.push_back($urandom_range(1,100));

//     foreach(a[i])
//       $display("a[%0d] = %0d", i, a[i]);
//   end

// endmodule


///////////// queue inside a queue////////////////

// module array;
//   int queue1 [3:0][$];    
//   int queue2[$];          

//   int i, j;

//   initial begin
   
//     foreach(queue1[i])
//       repeat(5)
//         queue1[i].push_back($urandom % 20);

//     for(j=0;j<10;j++) begin
//     queue2.push_back($urandom % 20);
//     end
   
//     foreach(queue1[i,j])
//       $display("queue1[%0d][%0d] = %0d", i, j, queue1[i][j]);
 
//   $display("\n for QUEUE 2");

//     foreach(queue2[i])
//       $display("queue2[%0d] = %0d", i, queue2[i]);
   
//   end
// endmodule


///////////////// queue methods /////////////////////////////

// module queue;
//   int queue[$];
//   initial begin
   
//     for(int i=0;i<6;i++)
//       begin
//         queue.push_back($urandom%10);
//       end
//     queue.push_back(1);
//     queue.push_back(2);
//     queue.push_back(3);
//     queue.push_back(4);
//     queue.push_back(5);
//     queue.push_back(6);
   
 //    $display("queue=%p",queue);
   
//     queue.delete(0);/////////////////here first index value will get removed
//     $display("queue after deleting 0 location element=%p",queue);
   
//     queue.insert(0,9);/////////////in first index insert value 9
//     $display("queue after inserting first element=%p",queue);
   
//     queue.pop_front();
//     $display("queue after poping pront element=%p",queue);
   
//     queue.pop_back();
//     $display("queue after poping last element=%p",queue);
   
//     queue.push_front(8);
//     $display("queue after inserting 8 using push_front method=%p",queue);
   
//     queue={queue,9};////without using push back method inserting value at the end using
//     $display("queue after inserting 9 without using push_front method=%p",queue);
     
//     $display("minimum value in queue=%0p\n",queue.min());
   
//     $display("maximum value in queue=%0p\n",queue.max());
   
//     $display("unique value in queue=%0p\n",queue.unique());
   
//     $display("Values greater than 3 in queue=%0p\n",queue.find with(item>3));////values greter than 3 will be displayed
   
//     $display("Index values greater than 3 in queue=%0p\n",queue.find_index with(item>5));///Indexes whose value is greater than 5 will bw printed
   
//     $display("The first value index mentioned in the condition of queue=%0p\n",queue.find_first_index with(item==5));
   
//     $display("The first value mentioned as in the condition of queue=%0p\n",queue.find_first with(item>5));
   
//     $display("The last value mentioned as in the condition of queue=%0p\n",queue.find_last with(item>5));
   
//     $display("The last index mentioned as in the condition of queue=%0p\n",queue.find_last_index with(item>5));
   
   
//     ////////////////////////////////array ordering methods////////////////////////////////
//     queue.reverse();
//     $display("After Reversing the elements of queue=%0p\n",queue);
//     queue.sort();
//     $display("After using the method sort() the elements of queue=%0p\n",queue);//ascending order
//     queue.rsort();
//     $display("After using the method rsort() of queue=%0p\n",queue);//descending order
//     queue.shuffle();
//     $display("After shuffling the elements of queue=%0p\n",queue);
   
   
//     $display("$left  = %0d", $left(queue));  //leftmost index
//     $display("$right = %0d", $right(queue)); // rightmost index
   
//   end
// endmodule
   
   
   
/////// Associative Array /////////

//     module array;
//   int a[string];
//   string key;  

//   initial begin
//     a["AAA"]=100;
//     a["BBB"]=200;
//     a["CCC"]=300;
//     a["DDD"]=400;
   
//     $display("\nassociative array a=%p\n",a);
   
//     //////////////// To find size also we can use num//////////////////
//     $display("size of associative array  %0d \n",a.size());
//     $display("size of associative array  %0d \n",a.num());
   
//     ///////////////// delete method///////////////////////////////////
//     a.delete("AAA");
//     $display("after deleting the index of associative array a=%p\n",a);

//     /////////////////// exists method//////////////////////////////////
//     if(a.exists("BBB"))
//       $display("BBB exists in array\n");

//     ///////////////////FIRST method///////////////////////////////////////
//     if (a.first(key)) begin
//       $display("First index = %s\n", key);
//       $display("Value at first index = %0d\n", a[key]);
//     end

//     /////////////////////LAST method//////////////////////////////////////////
//     if (a.last(key)) begin
//       $display("Last index = %s\n", key);
//       $display("Value at last index = %0d\n", a[key]);
//     end

//     /////////////////////NEXT method////////////////////////////////////
//     key = "BBB";
//     if (a.next(key))
//       $display("Next index after BBB = %s value=%0d\n", key, a[key]);
//     else
//       $display("No next index after BBB\n");
//     ////////////////////////prev method//////////////////////////////////////
//      key = "BBB";
//     if (a.prev(key))
//       $display("Previous index after BBB = %s value=%0d\n", key, a[key]);
//     else
//       $display("No previous index after BBB\n");
//   end
// endmodule


// module asso;
//   int a[*]; // * will take all the integral type of index
//   int mm[string];
 
//   initial begin
   
//     a[100] = 10;
   
//     mm["AAA"] =20;
   
//     $display("a[%0d]= %0d",100,a[100]);
   
//     if(mm["BBB"])
   
//       $display("a[BBB]= %0d",a[BBB]);
//   end
 
//   endmodule


// module top;
 
//   int a[][];
//   int b[][$];
//   int c[][string];
//   int d[$][$];
//   int e [$][];
//   int f[$][string];
//   int g[int][int];
//   int h[int][];
//   int x[int][$];
//   int i,j,k;
 
//   initial begin
//     a=new[3];
//     b=new[2];
//     c=new[1];
   
//     foreach(a[i]) begin
//       a[i]=new[2];
//       foreach (a[i,j]) begin
//         a[i][j] = $urandom_range(1,100);
//  //     $display("a[%0d][%0d] =%0d",i,j,a[i][j]);
//       end
//     end
   
//     foreach(b[i]) begin
//       repeat(5)
//         b[i].push_back($urandom_range(1,100));
// //      $display("b[%0d][%0d]= %0d",i,j,b[i][j]);
//   end
   
//     c[100]["ABC"] = 100;
   
//     if(c[100]["ABC"])
   
//     $display("c[10][ABC]=%0d",  c[10]["ABC"]);
     
//   end
// endmodule

     

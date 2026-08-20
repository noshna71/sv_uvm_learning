// module test;
//   int a,b,c,d,e;
  
//   initial begin
//     repeat(5) begin
//     fork 
      
//         #10;
//       $display("0 ## delay  time = %t",$time);
//         #5
//       $display("5 ## delay time = %t",$time);
//         #9
//       $display("9 ## delay time = %t",$time);
      
//     join
//       $display("  **    time = %t",$time);
//     end
  
//   end
// endmodule


// module test;
//   int a,b,c,d,e;
  
//   initial begin
//    // repeat(5) begin
//     fork 
      
//         #10
//       $display("0 ## delay **1** time = %t",$time); //10
//         #5
//       $display("5 ## delay **2** time = %t",$time); //5
//         #9
//       $display("9 ## delay **3** time = %t",$time);  //9
      
//     join_any
//     $display("  **4**    time = %t",$time);  // 5
//     #7 $display("  **5**    time = %t",$time);  //12
      
//   //  end
  
//   end
// endmodule


// module test;

//   int a,b,c,d,e;
  
//   initial begin
//    // repeat(2) begin
//     fork 
      
//         #10
//       $display("0 ## delay  time = %t",$time); //10  		//10     //  
//         #5
//       $display("5 ## delay time = %t",$time); // 5			//5 //
//         #9
//       $display("9 ## delay time = %t",$time); //9			//9  //
      
//     join_any
//     $display("  **    time = %t",$time);  //5			//5  //
//     #60  $display(" 60  ## delay time = %t",$time); // inside the begin and end delay is added  //65		//65
//   //  end
//     $display("\n next iteration time = %t",$time);//65   //65
    
//   end
  
//   task ta();
//     fork begin
//       #10 $display("inside task    fork join time = %t",$time);//10   //10 //
//     end
//       join
//   endtask
  
//   initial begin
//     ta();
//   end
  
//   task ta1();
//     fork begin
//       #7 $display("inside task  **TA1**   fork join time = %t",$time);//7    // 7   //
//       #9 $display("inside task  **TA2**   fork join time = %t",$time);//16    //9  // **

//     end
//       join
//     #7 $display("inside task  **TA3**   fork join time = %t",$time); //7		//18		//////23

//       fork begin
//         #6 $display("inside task  **TA4**   fork join_any time = %t",$time);//13   	//24  ////29
//         #1 $display("inside task  **TA5**  fork join_any time = %t",$time);//14		//25  ///30
//         end
//       join_any
//     #2 $display("outside task   **TA6**   fork join_any time = %t",$time);//9   //26   //32
//     #2 $display("outside task   **TA7**   fork join_any time = %t",$time);//11   //29  //34
//     fork begin
//       #11 $display("inside task  **TA8**   fork join_none time = %t  ",$time);//22   	//40  //  45
//       #10 $display("inside task   **TA9**   fork join_none time = %t  ",$time);//32	//39    //55
//     end
//       join_none
//     #1 $display("outside task   **TA10**   fork join_none time = %t",$time);//12		//30   	//35
//     #13 $display("outside task  **TA11**   fork join_none time = %t",$time);//25		//43    //48
//     #15 $display("outside task  **TA12**  fork join_none time = %t",$time);//40		//58  //63


//   endtask
//   initial begin
//     ta1();
//     $display(" ta 1 ************    time = %t",$time);//40		//63
//   end
// endmodule

////

// module test;
//   int a,b,c,d,e;
  
//   initial begin
//    // repeat(5) begin
//     fork 
      
//       #10;                                  // none any join 
//       $display("0 ## delay 1 time = %t",$time); //0  //0  //0
//         #5
//       $display("5 ## delay 2 time = %t",$time);  //5  //5  //5
//         #9
//       $display("9 ## delay 3  time = %t",$time); // 9  //9  //9
      
//     join
//     $display("  **   4   time = %t",$time);  //0  //0    //10
//        #5
//     $display("5 ## delay  5 time = %t",$time);  //5 //5   //15
//         #9
//     $display("9 ## delay   6  time = %t",$time); // 14  //14  //24
//    // end
  
//   end
// endmodule

// module test;
//   initial begin
//     fork :f1
//       #35 $display("  ** 1 ** time = %0t ",$time);  //35
//     	fork :f2
//           #10 $display("  ** 2 ** time = %0t ",$time); //10
//         join :f2
//       	fork :f3
//           #5 $display("  ** 3 ** time = %0t ",$time);  //5
//           #20 $display("  ** 4 ** time = %0t ",$time);  //20
//         join :f3
//       	fork :f4
//           #50 $display("  ** 5 ** time = %0t ",$time);  //50
//           fork :f5
//             #10 $display("  ** 6 ** time = %0t ",$time);  //10
//             #15 $display("  ** 7 ** time = %0t ",$time);   //15
//           join :f5
//         join :f4
//       fork :f6
//         #25 $display("  ** 8 ** time = %0t ",$time);   //25
//       join :f6
//       fork :f7
//         #50 $display("  ** 9 ** time = %0t ",$time);   //50
//         fork :f8
//           #20 $display("  ** 10 ** time = %0t ",$time);   //20
//           #10 $display("  ** 11 ** time = %0t ",$time);   //10
//           fork :f9
//             #30 $display("  ** 12 ** time = %0t ",$time);   //30  
//             fork :f10
//               #35 $display("  ** 13 ** time = %0t ",$time);  //35
//             join :f10
//           join :f9
//         join :f8
//       join :f7
    
//     join :f1
    
    
    
    
//   end
// //  initial begin 
//   //  disable f1;
//   //    end
    

// endmodule

// module test;
//   initial begin
//     fork :f1
//       #35 $display("  ** 1 ** time = %0t ",$time);  //35
//     	fork :f2
//           #10 $display("  ** 2 ** time = %0t ",$time); //10
//         join_any :f2
//       	fork :f3
//           #5 $display("  ** 3 ** time = %0t ",$time);  //5
//           #20 $display("  ** 4 ** time = %0t ",$time);  //20
//         join_any :f3
//       	fork :f4
//           #50 $display("  ** 5 ** time = %0t ",$time);  //5
//           fork :f5
//             #10 $display("  ** 6 ** time = %0t ",$time);  //10
//             #15 $display("  ** 7 ** time = %0t ",$time);   //15
//           join_any :f5
//         join_any :f4
//       fork :f6
//         #25 $display("  ** 8 ** time = %0t ",$time);   //25
//       join_any :f6
//       fork :f7
//         #50 $display("  ** 9 ** time = %0t ",$time);   //50
//         fork :f8
//           #20 $display("  ** 10 ** time = %0t ",$time);   //20
//           #10 $display("  ** 11 ** time = %0t ",$time);   //10
//           fork :f9
//             #30 $display("  ** 12 ** time = %0t ",$time);   //30  
//             fork :f10
//               #35 $display("  ** 13 ** time = %0t ",$time);  //35
//             join_any :f10
//           join_any :f9
//         join_any :f8
//       join_any :f7
    
//     join_any :f1
    
    
    
    
//   end
// //  initial begin 
//   //  disable f1;
//   //    end
    

// endmodule

// module test;
//   initial begin
//     fork :f1
//       #35 $display("  ** 1 ** time = %0t ",$time);  //35
//     	fork :f2
//           #10 $display("  ** 2 ** time = %0t ",$time); //10
//         join_none :f2
//       	fork :f3
//           #5 $display("  ** 3 ** time = %0t ",$time);  //5
//           #20 $display("  ** 4 ** time = %0t ",$time);  //20
//         join_none :f3
//       	fork :f4
//           #50 $display("  ** 5 ** time = %0t ",$time);  //5
//           fork :f5
//             #10 $display("  ** 6 ** time = %0t ",$time);  //10
//             #15 $display("  ** 7 ** time = %0t ",$time);   //15
//           join_none :f5
//         join_none :f4
//       fork :f6
//         #25 $display("  ** 8 ** time = %0t ",$time);   //25
//       join_none :f6
//       fork :f7
//         #50 $display("  ** 9 ** time = %0t ",$time);   //50
//         fork :f8
//           #20 $display("  ** 10 ** time = %0t ",$time);   //20
//           #10 $display("  ** 11 ** time = %0t ",$time);   //10
//           fork :f9
//             #30 $display("  ** 12 ** time = %0t ",$time);   //30  
//             fork :f10
//               #35 $display("  ** 13 ** time = %0t ",$time);  //35
//             join_none :f10
//           join_none :f9
//         join_none :f8
//       join_none :f7
    
//     join_none :f1
    
    
    
    
//   end
// //  initial begin 
//   //  disable f1;
//   //    end
   

// endmodule

// module test;
//   initial begin
//     fork :f1
//       #35 $display("  ** 1 ** time = %0t ",$time);  //35
//     	fork :f2
//           #10 $display("  ** 2 ** time = %0t ",$time); //10
//         join_any :f2
//       	fork :f3
//           #5 $display("  ** 3 ** time = %0t ",$time);  //5
//           #20 $display("  ** 4 ** time = %0t ",$time);  //20
//         join_none :f3
//       	fork :f4
//           #50 $display("  ** 5 ** time = %0t ",$time);  //5
//           fork :f5
//             #10 $display("  ** 6 ** time = %0t ",$time);  //10
//             #15 $display("  ** 7 ** time = %0t ",$time);   //15
//           join :f5
//         join_none :f4
//       fork :f6
//         #25 $display("  ** 8 ** time = %0t ",$time);   //25
//       join_none :f6
//       fork :f7
//         #50 $display("  ** 9 ** time = %0t ",$time);   //50
//         fork :f8
//           #20 $display("  ** 10 ** time = %0t ",$time);   //20
//           #10 $display("  ** 11 ** time = %0t ",$time);   //10
//           fork :f9
//             #30 $display("  ** 12 ** time = %0t ",$time);   //30  
//             fork :f10
//               #35 $display("  ** 13 ** time = %0t ",$time);  //35
//             join_none :f10
//           join :f9
//         join_none :f8
//       join_none :f7
    
//     join_any :f1
    
//     #1 $display("******     ^^^^^^^      ***********   %0t",$time);
    
    
//   end
// //  initial begin 
//   //  disable f1;
//   //    end
   

// endmodule

/////////////////////////////////////////////////////////////////////////////



/*module tb;
  
  task task_a;
    $display("Time:%0t task_a started",$time);
    #10
    $display("Time:%0t task_a end",$time);
  endtask
  
   task task_b;
     $display("Time:%0t task_b started",$time);
    #15
     $display("Time:%0t task_b end",$time);
  endtask
  
   task task_c;
     $display("Time:%0t task_c ",$time);
  endtask
  
  
  initial begin 
    fork
    task_a;
    task_b;
    task_c;
    join  
end
  
endmodule */


/////////////////////for loop - fork///////////////////////
/*
module for_fork;
//int a;
  
  initial begin
    // fork // this is normal loop behavior only.
    for(int i=0;i<3;i++)begin
      $display("time : %0t  before fork i=%0d",$time,i);                            
        //#4;//working 
      fork
       //  a++;
        // #5; // no changes
     //   $display("a=%0d",a);
      //  automatic int k=i;
      //  $display("time : %0t inside fork(automatic) k=%0d",$time,k);
        $display("time : %0t inside fork i=%0d",$time,i);
                                          //#10; // no changes
      join_none
    end
                                 //join_none 
  end
endmodule
*/


// module exp;
  
//   initial begin
  
//   fork
// //------------------------tread 1 --------------------------------    
//     fork
//       #5 $display("$TIME : %0t tread 1",$time);  //5 
//     join_any
//  //--------------------tread 2 ---------------------------
//     fork
//      // #5 $display("$TIME : %0d tread2",$time);  //5
//       for(int i=0;i<3;i++)begin
//        // #1;
//         $display("$TIME : %0d inside for loop i=%0d",$time,i);  //0
//       end
//     join_any
// //------------------tread 3---------------------    
//     fork
//       #6;
//       $display("$TIME : %0d tread 3",$time);  //0
//     join_any
    
// //-------------------tread 4-----------------------    
//     $display("$TIME : %0t inside outer join",$time);  //0
    
//   join

//     $display("$TIME : %0t after join",$time); //5

//   end
  
// endmodule

// //////////////////////////exp///////////


// module exp;
//   initial begin
//  //   #35;
//     //---------------F1 ---------------
//     fork //F1
//       #10 $display("Time : %0t F1 T1",$time);   //10
      
//       fork //f2
//         #20 $display("Time : %0t F2 T1",$time);   //20
//         #30 $display("Time : %0t F2 T2",$time);  //30
//         #40 $display("Time : %0t F2 T3",$time);   //40
//         #5 $display("Time : %0t F2 T4",$time);    //5
//       join //f2 end
      
      
//       #5 $display("Time : %0t F1 T2(0)",$time);  //5
//       #20 $display("Time : %0t F1 T2(1)",$time);  //20
      
    
//       fork //f3
//         #50 $display("Time : %0t F3 T1",$time);  //50
        
//         fork //f4
//           #10 $display("Time : %0t F4 T1",$time);  //10
//           #15 $display("Time : %0t F4 T2",$time);   //15
//         join //f4 end
     
//       join //f3 end

//       #25 $display("Time : %0t F1 T4",$time);  //25

//       fork //f5
//         #50 $display("Time : %0t  f5 t1",$time);  //50
//         #20 $display("Time : %0t  f5 t2",$time);   //20
//         #10 $display("Time : %0t  f5 t3",$time);   //10

//         fork //f6 
//           #30 $display("Time : %0t F6 T1",$time);   //30
//           #35 $display("Time : %0t F6 T2",$time);   //35

//         join
        
//       join//f5end
      
//     join //F1 end
//   end
  
// endmodule
////////////////////////////////////////////////////

///////////////// Process///////////////////////

// // Method Purpose
// // process::self() -  Returns the handle of the currently executing process.
// // status()       -  Returns the current process state (RUNNING, WAITING,                           SUSPENDED, FINISHED, KILLED).
// // suspend()   -Temporarily pauses the process.
// // resume()       -Restarts a suspended process.
// // kill()       -Immediately terminates the process.

// module test;

//   process p;

//   task automatic counter();
//     int i = 1;

//     p = process::self();

//     forever begin
//       $display("[%0t] Counter = %0d", $time, i);
//       i++;
//       #5;
//     end
//   endtask

//   initial begin

//     fork
//       counter();
//     join_none

//     #1;

//     $display("[%0t] Status = %s", $time,p.status().name());

//     #14;

//     $display("\nSuspending Process at %0t", $time);
//     p.suspend();

//     $display("Status = %s", p.status().name());

//     #20;

//     $display("\nResuming Process at %0t", $time);
//     p.resume();

//     $display("Status = %s", p.status().name());

//     #20;

//     $display("\nKilling Process at %0t", $time);
//     p.kill();

//     $display("Status = %s", p.status().name());

//     #10;
//     $finish;

//   end
 
// //   State Meaning
// // RUNNING The process is currently executing.
// // WAITING The process is waiting for a delay (#), an event (@), or a wait statement.
// // SUSPENDED The process has been paused using suspend().
// // FINISHED The process has completed normally.
// // KILLED The process was terminated using kill().

// endmodule

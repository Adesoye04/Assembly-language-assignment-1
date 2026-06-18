//---
//Name: doWhile.s
//Author: Adesoye Oyeyiola
//Student ID: 230164785
//Date: 28 01 2026
//---
.text

.global _start

_start:
         mov x9, 0              // Initialize loop counter x9 to 0
         mov x10, 5             // Set loop limit value to 5

doLoop:
           cmp x9, x10          // Compare loop counter (x9) with limit (x10)
           add x9, x9, 1        // Increment loop counter by 1

           mov x0, #1           // File descriptor 1 (stdout)
           ldr x1, =msg         // Load address of message string
           mov x2, #8           // Number of bytes to write
           mov x8, #64          // syscall number for write (sys_write)
           svc #0              // Print the message

           b.ge loopEnd         // If x9 >= x10, branch to loopEnd
           b doLoop             // Otherwise, repeat the loop

loopEnd:
         mov x0, #0             // Exit status code 0
         mov x8, #93            // syscall number for exit (sys_exit)
         svc #0                // Terminate the program

.data
     msg:
         .ascii "goated.\n"     // Message printed each loop iteration


//---
//Name: ifElse.s
//Author: Adesoye Oyeyiola
//Student ID: 230164785
//Date: 28 01 2026
//---

.text

.global _start

_start:
          mov x9, #1              // Store comparison value (1) in x9
          mov x10, #12            // Store an unused value (12) in x10

ifStatement:
              mov x0, #2          // Set value to be tested (x0 = 2)
              cmp x0, x9          // Compare x0 with x9 (2 vs 1)
              b.ne elseStatement  // If x0 != x9, branch to elseStatement

              ldr x1, =msg1       // Load address of msg1 ("goated.\n")
              mov x2, #8          // Number of bytes to write
              mov x8, #64         // syscall number for write (sys_write)
              svc #0              // Print msg1
              b endIf             // Skip elseStatement after executing if

elseStatement:
              mov x0, #1          // File descriptor 1 (stdout)
              ldr x1, =msg2       // Load address of msg2 ("probably")
              mov x2, #8          // Number of bytes to write
              mov x8, #64         // syscall number for write
              svc #0              // Print msg2

endIf:
              mov x0, #0          // Exit status 0
              mov x8, #93         // syscall number for exit (sys_exit)
              svc #0              // Terminate the program

.data
    msg1:
    .ascii "goated.\n"            // Message printed if condition is true

   msg2:
   .ascii "probably"              // Message printed if condition is false

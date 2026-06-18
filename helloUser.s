//---
//Name: helloUser.s
//Author: Adesoye Oyeyiola
//Student ID: 230164785
//Date: 28 01 2026
//---
.text

.global _start

_start:
       mov x0, #1              // File descriptor 1 (stdout)
       ldr x1, =msg1           // Load address of "Enter name: " into x1
       mov x2, #12             // Number of bytes to write
       mov x8, #64             // syscall number for write (sys_write)
       svc #0                 // Make system call to print prompt

       mov x0, #0              // File descriptor 0 (stdin)
       mov x8, #63             // syscall number for read (sys_read)
       ldr x1, =buffer         // Load address of input buffer
       mov x2, #12             // Maximum number of bytes to read
       svc #0                 // Read user input into buffer

       mov x19, x0             // Save number of bytes actually read (return value)

       mov x0, #1              // File descriptor 1 (stdout)
       ldr x1, =msg2           // Load address of "Hello "
       mov x2, #6              // Number of bytes to write
       mov x8, #64             // syscall number for write
       svc #0                 // Print "Hello "

       mov x0, #1              // File descriptor 1 (stdout)
       ldr x1, =buffer         // Load address of user input
       mov x2, x19             // Number of bytes to write (what user typed)
       mov x8, #64             // syscall number for write
       svc #0                 // Print the user's input

       mov x0, #0              // Exit status 0
       mov x8, #93             // syscall number for exit (sys_exit)
       svc #0                 // Terminate program

.data
       msg1:
           .ascii "Enter name: "   // Prompt shown to user
       buffer:
           .fill 16, 1, 0          // Allocate 16 bytes for input buffer
       msg2:
           .ascii "Hello "         // Greeting prefix

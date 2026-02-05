# nano zombie_prevention.c
creats a c file using nano text editor
# gcc zombie_prevention.c -o zombie_prevention.out
This command compiles the C program into an executable file.
# ./zombie_prevention.out
Output:
Child process created with PID: 185689
Child process created with PID: 185690
Parent cleaned child with PID: 185689
Child process created with PID: 185691
Parent cleaned child with PID: 185691
Parent cleaned child with PID: 185690

This program demonstrates how zombie processes are prevented using the wait() system call.



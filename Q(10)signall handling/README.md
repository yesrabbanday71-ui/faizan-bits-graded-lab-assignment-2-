# nano signal_handling.c
This command creates the C source file for signal handling.
# gcc signal_handling.c -o signal_handling.out
This command compiles the C program.
# ./signal_handling.out
Output:
Received SIGTERM
Received SIGINT, exiting gracefully

The parent process runs indefinitely and handles SIGTERM and SIGINT differently. The program exits gracefully after receiving SIGINT.


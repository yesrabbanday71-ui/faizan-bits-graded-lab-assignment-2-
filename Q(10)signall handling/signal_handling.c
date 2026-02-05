#include <stdio.h>
#include <unistd.h>
#include <signal.h>
#include <stdlib.h>

void handle_sigterm(int sig) {
    printf("Received SIGTERM\n");
}

void handle_sigint(int sig) {
    printf("Received SIGINT, exiting gracefully\n");
    exit(0);
}

int main() {
    signal(SIGTERM, handle_sigterm);
    signal(SIGINT, handle_sigint);

    if (fork() == 0) {
        sleep(5);
        kill(getppid(), SIGTERM);
        exit(0);
    }

    if (fork() == 0) {
        sleep(10);
        kill(getppid(), SIGINT);
        exit(0);
    }

    while (1) pause();
}

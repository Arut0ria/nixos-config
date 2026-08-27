#include <stdlib.h>
#include <sys/ioctl.h>
#include <unistd.h>

int main(void) {
  struct winsize w;

  if (ioctl(STDOUT_FILENO, TIOCGWINSZ, &w) == -1)
    return EXIT_FAILURE;
  return w.ws_xpixel > 0 ? EXIT_SUCCESS : EXIT_FAILURE;
};

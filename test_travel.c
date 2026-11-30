#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int run_case(const char *label, const char *cmd, int expect_success) {
    int status = system(cmd);
    int exited_normally = WIFEXITED(status);
    int exit_code = exited_normally ? WEXITSTATUS(status) : -1;
    // check if result matches what is expected from test case

    int passed = expect_success ? (exited_normally && exit_code == 0)
                                : (!exited_normally || exit_code != 0);


    printf("[%s] %s -> cmd: `%s` (exit=%d)\n",
           passed ? "PASS" : "FAIL", label, cmd, exit_code);
    return passed ? 0 : 1; // return 0 if passed and 1 if failed
}

int main(void) {
    int failures = 0;

    /* Valid cases: speed between 1% - 99% */
    failures += run_case("Valid destination 1 at 50% c", "./travel 1 50 > /dev/null", 1);
    failures += run_case("Valid destination 7 at 80% c", "./travel 7 80 > /dev/null", 1);
    failures += run_case("Lower bound speed 1% c", "./travel 1 1 > /dev/null", 1);
    failures += run_case("Upper bound speed 99% c", "./travel 7 99 > /dev/null", 1);

    /* Invalid cases: 100% is impossible, <1% invalid, bad destination invalid */
    failures += run_case("Reject 100% speed", "./travel 1 100 > /dev/null 2>&1", 0);
    failures += run_case("Reject 150% speed", "./travel 1 150 > /dev/null 2>&1", 0);
    failures += run_case("Reject -10% speed", "./travel 1 -10 > /dev/null 2>&1", 0);
    failures += run_case("Reject 0% speed", "./travel 1 0 > /dev/null 2>&1", 0);
    failures += run_case("Reject invalid destination 99", "./travel 99 50 > /dev/null 2>&1", 0);

    //report how many test failed, exit with error code 1
    if (failures > 0) {
        fprintf(stderr, "\n%d test(s) failed.\n", failures);
        return 1;
    }

    printf("\nAll C travel tests passed!\n");
    return 0; // everything passed
}

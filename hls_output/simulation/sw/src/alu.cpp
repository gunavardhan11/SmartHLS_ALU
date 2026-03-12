#include "cosim_wrap.h"
// SmartHLS ALU Implementation
// Performs pipelined addition and multiplication on input vectors

#include <stdio.h>
#include <stdlib.h>

#define N 100

// ALU operation codes
#define ALU_ADD 0
#define ALU_MUL 1

// ALU result structure containing both addition and multiplication results
struct ALUResult {
    int sum;
    int product;
};

// Pipelined ALU function - accepts one value pair every cycle
// Performs both addition and multiplication operations
void ALU(int a[N], int b[N], ALUResult result[N]) {
auto ALU_original = [&]() -> void{
    #pragma HLS function top
    #pragma HLS loop pipeline II(1)
    for (int i = 0; i < N; i++) {
        result[i].sum = a[i] + b[i];
        result[i].product = a[i] * b[i];
    }
};
#ifdef ALU_COSIM_WRAPPER
	ALU_COSIM_WRAPPER()
#endif
}


int main() {
    int a[N], b[N];
    ALUResult result[N];
    ALUResult expected[N];

    // Initialize input arrays with random values
    srand(42);
    for (int i = 0; i < N; i++) {
        // Use smaller values to avoid overflow in multiplication
        a[i] = rand() % 100;
        b[i] = rand() % 100;
        // Compute expected results
        expected[i].sum = a[i] + b[i];
        expected[i].product = a[i] * b[i];
    }

    printf("Running ALU operations on %d element vectors...\n", N);

    // Call the ALU function
    ALU(a, b, result);

    // Verify results
    int errors = 0;
    for (int i = 0; i < N; i++) {
        if (result[i].sum != expected[i].sum) {
            if (errors < 5) {
                printf("ADD mismatch at index %d: %d + %d = %d, expected %d\n",
                       i, a[i], b[i], result[i].sum, expected[i].sum);
            }
            errors++;
        }
        if (result[i].product != expected[i].product) {
            if (errors < 5) {
                printf("MUL mismatch at index %d: %d * %d = %d, expected %d\n",
                       i, a[i], b[i], result[i].product, expected[i].product);
            }
            errors++;
        }
    }

    // Print sample results
    printf("\nSample results (first 5 elements):\n");
    for (int i = 0; i < 5; i++) {
        printf("  a[%d]=%d, b[%d]=%d -> sum=%d, product=%d\n",
               i, a[i], i, b[i], result[i].sum, result[i].product);
    }

    // Report final status
    printf("\n");
    if (errors == 0) {
        printf("PASS\n");
    } else {
        printf("FAIL: %d errors detected\n", errors);
    }

    return (errors == 0) ? 0 : 1;
}

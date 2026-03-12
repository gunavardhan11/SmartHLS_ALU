# SmartHLS ALU Project Summary

## Project Overview
- **Project Name:** ALU
- **Location:** tests/ALU/work/

## Implementation Details

### Function Specification
- **Function Name:** `ALU`
- **Input:** Two integer arrays `a[N]` and `b[N]` where N = 100
- **Output:** ALUResult array containing sum and product for each element pair
- **Operations:** Addition and Multiplication
- **Pipeline:** II(1) - accepts one value every cycle

### Key Features
- Uses `#pragma HLS function top` to designate top-level hardware module
- Uses `#pragma HLS loop pipeline II(1)` to achieve single-cycle throughput
- Performs both ADD and MUL operations in parallel per cycle
- Random value initialization using `srand(42)` for reproducibility

### Data Structures
```cpp
struct ALUResult {
    int sum;      // a[i] + b[i]
    int product;  // a[i] * b[i]
};
```

## Results

### Co-simulation
- **Status:** PASS
- **Pipeline II:** 1 (met user specification)
- **Pipeline Length:** 4 stages
- **Execution Latency:** 106 cycles for 100 elements
- **Simulation Time:** 107 cycles

### Sample Output
```
a[0]=75, b[0]=0 -> sum=75, product=0
a[1]=69, b[1]=56 -> sum=125, product=3864
a[2]=83, b[2]=79 -> sum=162, product=6557
a[3]=16, b[3]=44 -> sum=60, product=704
a[4]=9, b[4]=69 -> sum=78, product=621
```

### RTL Synthesis
- **Status:** Completed successfully
- **Target FPGA:** Microchip PolarFire MPF300
- **Clock Constraint:** 10.00 ns (100.00 MHz)
- **DFF Count:** 70

## Performance Summary

| Metric | Value |
|--------|-------|
| Throughput | 1 operation pair/cycle |
| Latency | 106 cycles for 100 elements |
| Operations/cycle | 2 (ADD + MUL) |
| Pipeline Stages | 4 |

## Files Generated
- `alu.cpp` - Source implementation
- `hls_output/` - Generated RTL and synthesis files
- `shls-cosim-output.log` - Co-simulation log
- `shls-rtl-synth-output.log` - RTL synthesis log

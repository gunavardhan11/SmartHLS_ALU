#ifndef LEGUP_WRAP_H
#define LEGUP_WRAP_H

#if 0
#ifndef USE_AP
#define USE_AP
#endif
#endif

#define ALU_COSIM_WRAPPER()                                                    \
  static int num_calls = 0;                                                    \
  if (hls::verify()) {                                                         \
    hls::Scanner<64> result_io0("ALU_result.out.hw.dat", num_calls, 1);        \
    for (int i40 = 0; i40 <= 99; i40 += 1) {                                   \
      result_io0.scan<32>(result[i40].sum);                                    \
      result_io0.scan<32>(result[i40].product);                                \
    }                                                                          \
    result_io0.close();                                                        \
    if (1)                                                                     \
      hls::logVerify("ALU", num_calls);                                        \
  } else {                                                                     \
    if (1)                                                                     \
      hls::logCollect("ALU", num_calls);                                       \
    hls::Printer<32> a_io("ALU_a.in.sw.dat", num_calls, 1);                    \
    for (int i0 = 0; i0 <= 99; i0 += 1) {                                      \
      a_io.print<32>(a[i0]);                                                   \
    }                                                                          \
    a_io.close();                                                              \
    hls::Printer<32> b_io("ALU_b.in.sw.dat", num_calls, 1);                    \
    for (int i10 = 0; i10 <= 99; i10 += 1) {                                   \
      b_io.print<32>(b[i10]);                                                  \
    }                                                                          \
    b_io.close();                                                              \
    hls::Printer<64> result_io("ALU_result.in.sw.dat", num_calls, 1);          \
    for (int i30 = 0; i30 <= 99; i30 += 1) {                                   \
      result_io.print<32>(result[i30].sum);                                    \
      result_io.print<32>(result[i30].product);                                \
    }                                                                          \
    result_io.close();                                                         \
    ALU_original();                                                            \
  }                                                                            \
  hls::updateCalls("ALU", num_calls);

#include "hls/cosim.hpp"
#endif

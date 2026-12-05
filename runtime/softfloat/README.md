# Berkeley SoftFloat 3e

This directory contains the x87 subset of [Berkeley SoftFloat](https://github.com/ucb-bar/berkeley-softfloat-3/tree/7ba7965422693f5f45b41378481f25916673d3b1), by John R. Hauser. Sources come from `source/` and `source/8086/`, and the original headers come from `source/include/` and `source/8086/specialize.h`.

ASMX builds these routines using `platform.h` and `sources.inc`. It suppresses writes to `softfloat_exceptionFlags` because the translated subset cannot read or trap on x87 exceptions. The underlying rounding and value computations are retained. See [COPYING.txt](COPYING.txt) for the license and redistribution conditions.

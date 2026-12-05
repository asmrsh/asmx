#include "softfloat/platform.h"
#include "softfloat/softfloat.h"

/* The lifted subset uses the default rounding mode and does not expose exception flags. */
uint_fast8_t softfloat_detectTininess = softfloat_tininess_afterRounding;
uint_fast8_t softfloat_roundingMode = softfloat_round_near_even;
uint_fast8_t extF80_roundingPrecision = 80;

void softfloat_raiseFlags(uint_fast8_t flags) { (void)flags; }

uint64_t asmx_x87_eval(uint32_t, uint64_t, uint32_t, uint64_t, uint32_t, uint32_t *) __asm__("asmx.x87.eval");
uint64_t asmx_x87_eval(uint32_t op, uint64_t a, uint32_t ah, uint64_t b, uint32_t bh, uint32_t *high)
{
    extFloat80_t left = { .signExp = ah, .signif = a };
    extFloat80_t right = { .signExp = bh, .signif = b };
    extFloat80_t result;

    switch (op) {
    case 0: result = f32_to_extF80((float32_t){ .v = a }); break;
    case 1: result = f64_to_extF80((float64_t){ .v = a }); break;
    case 2: return extF80_to_f32(left).v;
    case 3: return extF80_to_f64(left).v;
    case 4: result = extF80_add(left, right); break;
    case 5: result = extF80_sub(left, right); break;
    case 6: result = extF80_mul(left, right); break;
    case 7: result = extF80_div(left, right); break;
    case 8:
        if (extF80_isSignalingNaN(left) || extF80_isSignalingNaN(right)
            || ((ah & 0x7fff) == 0x7fff && (a << 1))
            || ((bh & 0x7fff) == 0x7fff && (b << 1)))
            return 7;
        if (extF80_eq(left, right))
            return 2;
        return extF80_lt_quiet(left, right) ? 1 : 0;
    case 9: result = extF80_sqrt(left); break;
    case 10: result = i64_to_extF80((int64_t)a); break;
    case 11: return (uint32_t)extF80_to_i32_r_minMag(left, false);
    case 12: return (uint64_t)extF80_to_i64_r_minMag(left, false);
    default: __builtin_unreachable();
    }
    *high = result.signExp;
    return result.signif;
}

#include "softfloat/sources.inc"

#!/usr/bin/env python3
"""Exact rational envelope replay for the effective lower winding cutoff."""
from fractions import Fraction as Q

def exneg_upper(x):
    assert x >= 0
    a = b = Q(1)
    for i in range(1, 97):
        a *= x / i
        b += a
    return 1 / b

def envelope(r, d, moment):
    l = z = total = Q(0)
    for m in range(1, 5):
        u = Q(m) - Q(1, 2) + d
        l += -3 * (Q(m) - Q(1, 2) - d) + Q(3, 500)
        z += -3 * u / (1 + u / 16) + Q(3, 100)
        total += m**moment * (exneg_upper(-l - r*m) + exneg_upper(-z - r*m))
    # Remaining left/right geometric tails; far j > n/2 included.
    return (total + Q(1, 10**6)) / Q(9999, 10000)

# Shifted exponent at m=4 is at most -16 on both sides; next ratios <= exp(-7)
# on the continued-log-ratio range. Check bounds for both the zeroth and first moments.
for d in [-Q(7,20),Q(7,20)]:
    ul = [ -3*(Q(m)-Q(1,2)-d)+Q(3,500)+Q(3,25) for m in range(1,5) ]
    ur = [ -3*(Q(m)-Q(1,2)+d)/(1+(Q(m)-Q(1,2)+d)/16)+Q(3,100)+Q(3,25)
           for m in range(1,5) ]
    for seq in (ul,ur):
        assert sum(seq) <= -16 and seq[3] <= -7
b, q = exneg_upper(Q(16)), exneg_upper(Q(7))
assert 2*b*(4*q/(1-q)+q/(1-q)**2) < Q(1, 10**6)-Q(1, 10**7)
assert exneg_upper(Q(18*1121)) * 1121**2 < Q(1, 10**7)
for radius, moment, bound in [(Q(3,25),0,Q(87,100)),
                             (Q(1,500),0,Q(77,100)),
                             (Q(1,500),1,Q(4,5))]:
    for d in [-Q(7,20),Q(7,20)]:
        val = envelope(radius,d,moment)
        assert val < bound
        print("radius", radius, "moment", moment, "offset", d,
              "upper millionths", (val*10**6).__ceil__())
# v > 569/10, and (n+1)/v^2 <= 2/5 for all n>=1121 (see proof).
# |arg R|/pi <= (7/2)/v and |I-j0| <= 27/20.
assert (Q(7,2)+Q(27,20)+Q(2,5)*Q(22,7)**2/3)/Q(569,10) < Q(11,100)
print("PASS: lower winding and phase floor for every n >= 1121")

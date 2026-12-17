#!/usr/bin/env python3
"""Data-side edge cases: can a prediction cost fewer than the ~1.33-bit floor, or
sneak a non-finite / negative cost past the checker? The score per nuclide is
bits = -log2( q(x)*sigma ), q = sum_k w_k Normal(x; mu_k, s_k^2 + sigma^2),
with every w>0, s>=0. Claim: q(x)*sigma <= 1/sqrt(2*pi), so bits >= 1.3257 always.
"""
import math
import os
import sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "checker"))
import check

FLOOR = math.log2(math.sqrt(2 * math.pi))
print("theoretical floor log2(sqrt(2pi)) = %.4f bits/nuclide" % FLOOR)

print("\n== perfect single Gaussian (mu=x, s=0) across many sigma ==")
mn = math.inf
for sigma in (1.3e-5, 1e-3, 1.0, 6.0, 840.0, 1e6):
    b = check.bits_for(0.0, sigma, [(1.0, 0.0, 0.0)])   # x=0, mu=0, s=0
    mn = min(mn, b)
    print("  sigma=%-10g bits=%.6f" % (sigma, b))
print("  min over sigma = %.6f  (== floor: %s)" % (mn, abs(mn - FLOOR) < 1e-9))

print("\n== try to beat the floor with 8 identical zero-scale spikes ==")
b = check.bits_for(0.0, 5.0, [(1.0, 0.0, 0.0)] * 8)
print("  8x (w=1,mu=x,s=0): bits=%.6f  (still the floor)" % b)

print("\n== try narrow components off-centre: cost rises, never drops below floor ==")
worst = math.inf
for mu in (0.0, 0.1, 1.0, 100.0):
    for s in (0.0, 1e-9, 0.5):
        b = check.bits_for(0.0, 5.0, [(1.0, mu, s)])
        worst = min(worst, b)
print("  min bits seen across off-centre / narrow cases = %.6f (>= floor)" % worst)

print("\n== attempt a non-finite (negative-infinite) cost via overflow ==")
# huge (x-mu) with tiny var -> exp underflow -> log -> -inf -> bits = +inf (not a win);
# the checker refuses any non-finite cost.
try:
    b = check.bits_for(0.0, 1e-300, [(1.0, 1e300, 0.0)])
    print("  bits=%r  finite=%s" % (b, math.isfinite(b)))
    print("  checker guard: 'if not math.isfinite(b): raise RuleError' -> refused")
except Exception as e:
    print("  raised %s: %s (refused)" % (type(e).__name__, e))

print("\n== _components rejects s<0 and non-finite, so var<sigma^2 is impossible ==")
for bad in [(1.0, 0.0, -1.0)], [(0.0, 0.0, 1.0)], [(1.0, float("inf"), 1.0)], [(float("nan"), 0.0, 1.0)]:
    try:
        check._components(bad)
        print("  ACCEPTED (unexpected):", bad)
    except check.RuleError as e:
        print("  rejected %-28r -> %s" % (bad, e))

"""Exact diagnostics for the profile bounds. Not a realization search."""
from fractions import Fraction as F

# Guards used at k >= 20; take theta <= x=1/6. Use cos(t)>=1-t^2/2
# and sin(t)>=t-t^3/6, with e < 1-cos(theta).
x = F(1, 6)
assert F(22, 7*20) < x
assert (1 - x*x/2) / 2 > F(49, 100)
assert 2 - 8*x*x/6 > F(19, 10)
assert 1 / (1 - x*x/2) < F(11, 10)
guard = (1 / (2 * F(49, 100) * F(19, 10)) + 2*F(11, 10)) * x
assert guard < 1
print("upper guard for e/((1-R)*sin(2 theta))+2*tan(theta):", guard)

# Compare twice the length lower bounds with upper bounds on n.
# Finite stress check; the proof handles all h algebraically.
def base(h, q):
    return h + (h-1)*q + 1

for h in range(3, 513):
    assert 2*base(h, 3) >= 7*h-1
    for q in range(3, (h-4)//2+1):
        L0 = base(h, q)
        n0 = 2*h*(q+1) + h-1
        L1 = L0 + h-q-3
        L2 = L1 + h-q-4
        assert 2*L2 > n0                   # p>=q+2
        assert 2*L1 > n0-h                  # p=q+1, M>=h
        assert 2*L0 > n0-2*h                # p=q, M>=2h
        assert 2*(L0+h-q-2) > n0-h          # p=q, frequent chords
        assert 2*(L1+h-q-4) > n0            # p=q+1, frequent chords
print("profile count margins: passed h=3..512")

# All unbounded tails are excluded analytically in bounds.md.
assert 53**2-53*53+27 > 0
assert 2*53-53 > 0
assert F(49*3-24, 2*3-2) == F(123, 4)
assert F(123, 4) < 31
assert 102*25+104+3 == 2657 > 2615 == 3*52-5+32*((3*52-1)//2)

intervals = {}
for h in range(3, 53):
    k = 2*h
    for q in range(3, 31):
        if k > 4*q+6:
            continue
        for i in range(h):
            W = k+i
            lo = (k-2)*q+k+3
            hi = min(W+k*q, W+32*(W//2)-4)
            if lo <= hi:
                intervals[k, q, i] = (lo, hi)
print("parameter pairs (k,q):", len({(k,q) for k,q,i in intervals}))
print("parameter triples (k,q,i):", len(intervals))
print("parameter quadruples (k,q,i,n):", sum(b-a+1 for a,b in intervals.values()))
maxima = (max(k for k,q,i in intervals), max(q for k,q,i in intervals),
          max(b for a,b in intervals.values()))
assert maxima == (102, 30, 2580)
print("separate maxima (k,q,n):", maxima)
print("No geometric existence is inferred.")

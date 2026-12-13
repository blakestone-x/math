"""Independent local worst-case check after the geometric exclusions in §§4–5.
The four variables of a two-special corner are the two receiving flags
and two possible single marks.  A selected junction gets one payer, not two.
"""
from fractions import Fraction as F
from itertools import product

# 1. Endpoint guard for r(sqrt(3)-r)>p/sqrt(3),
# r in [D-1,1]. Multiply by sqrt(3) and divide at the small
# endpoint by D-1, using sqrt(3)<7/4.
D = F(1084,1000)
assert 3 - F(7,4)*(D-1) > D+1
assert 3 - F(7,4) > D**2-1
assert F(3,5)**2 > F(1,3)
# At a marked junction the two denominators multiply to
# >= (1+sqrt(3)/2)*sqrt(3)*d^2 > d^2.
assert (1 + F(3,4))*F(3,2) > 1

# 2. Ordinary budget after subtracting single count S.
# Populated opposite arcs: cost <= S minus lost singles plus adjacency.
def residual(marked, lost, adjacency, receipt):
    return 2 + lost - marked - adjacency - receipt

ordinary = 0
for m,ad,rec in product(range(3),range(2),range(2)):
    # zero marks or one without a receipt: generic S+1
    # receipt + one mark: an adjacency kills both flanks of the opposite single
    # two marks and adjacency: both must be singles so both lose;
    # two and no adjacency: at least one loses.
    lost = int(m==1 and ad and rec) if m<2 else 1+ad
    assert residual(m,lost,ad,rec)>=0
    ordinary += 1
print("ordinary mark/adjacency/receipt budgets", ordinary)

# 3. X0 alone selected; indexed end t=0 is T,U and t=1 is Q,V.
# D_bits[t]=1 if TV=d (t=0) or UQ=d (t=1).
# Across two specials, permit every mark/receipt combination
# except global no-receipt when b=2 & X0 marked.
counts = {}
for bits,sp,rec,sm,payer in product(product(range(2),repeat=2),
                                     product(range(2),repeat=2),
                                     product(range(2),repeat=2),
                                     product(range(2),repeat=2),(-1,0,1)):
    b = sum(bits)
    need = b + sum(sp)-2
    if need <= 0 or (payer>=0 and b==2 and any(rec)):
        continue
    for t in range(2):
        if not sp[t] and sm[t]:
            break
    else:
        raw = 0
        for t in range(2):
            if not sp[t]:
                continue # ordinary >=0 at unused end
            lost = sm[t] * (bits[t] or payer>=0)
            available = residual(sm[t]+(payer==t),lost,0,rec[t])
            assert available >= 0
            raw += available
        assert raw>=need
        key = (b,sum(sp),int(payer>=0))
        counts[key] = counts.get(key,0)+1
print("one-junction checks (b,specials,marked)", sorted(counts.items()))

# 4. Neither selected, charge one special with b=2.
for m,ad,rec in product(range(3),range(2),range(2)):
    if ad and rec:
        continue # §3
    # If one arc empty the active/single-mark calculation is instead
    # ordinary <= S, one mark, no receipt.
    assert residual(m,m,ad,rec)>=1
assert residual(1,0,0,0)==1
# Both selected with one special: no mark or adjacency.
assert residual(0,0,0,1)==1
print("remaining spare tests passed")

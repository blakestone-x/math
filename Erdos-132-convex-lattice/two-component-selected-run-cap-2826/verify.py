"""Exact rational controls for 2826; no numerical root counting."""
from fractions import Fraction as Q

assert Q(173,100)**2<3
lower=1+Q(173,1300)+Q(1,169)
assert lower>Q(16,15)**2
assert 1-Q(33,98)**2/2>Q(15,16)
assert Q(31623,10000)**2>10
assert Q(1732,1000)**2<3
assert Q(7,6)+Q(31623,10000)<Q(5,2)*Q(1732,1000)
print("heptagon jump-angle margin and original one-pin support-normal margin checked")
for t in range(2,14):
    n=t-2
    minimum=n
    for mask in range(1<<n):
        if any((mask>>k)&15==15 for k in range(n-3)):
            continue
        minimum=min(minimum,n-mask.bit_count())
    assert minimum==n//4
print("retained run cap implies floor((order-2)/4) unselected pivots: 12 exact rows")

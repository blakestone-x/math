"""Rational scalar-margin checks and diagnostics, not a configuration search."""
from fractions import Fraction as F
from itertools import product

# Uniform reductions: K>=2, B=1000 K^2, beta_j<=1/B, W<=K/2,
# delta_j=B beta_j/16 <=1/16.  Use the full formulas in the text.
pi_upper = F(22,7)
assert 3 > (pi_upper/2)**2
assert F(1,8)-F(1,10)==F(1,40)  # n >=20 K^2 +5 suffices
assert F(999,2)*F(17,20)>100 and F(17,20)**2<F(3,4)
assert 4*pi_upper/10**6 < F(1,100)
assert F(1,2)*F(101,100)+F(1,4000*16*2)<F(51,100)
assert 1-F(9,16**2)>F(81,100)
assert F(51,100)**2+F(3,32)**2<1
assert 1-F(1,2000)**2>F(1,4)    # derivative factor less than 2
assert F(2)+F(2*16,1000)<3
assert F(50)*F(101,100)+1<100
assert 1-F(1,6*4000**2)>F(99,100)
assert 200*F(99,100)>150 and F(101,300)+F(1,100)<F(1,2)
assert 2*16<1000*2                # 2K beta_j < delta_j
assert F(4,4000)+F(2*16,1000)<F(1,3)
assert 1000//4+2<=300
assert 2*pi_upper/40<F(1,3)
# E+p(E+p)<=2 K^2 E by E>=K^2, p<=K^2/2.
assert F(1,4)+F(1,2)*F(3,2)<2
assert 41*2*300==24600 and F(24600,10**7)<F(3,1000)
assert 4*(1+F(1,200))<9 and 3*pi_upper/2<5
assert F(1,4)-F(1,1000)>F(1,5)
assert F(1000,5)>4*F(5,4)
assert F(300,10**7)<F(3,1000)
assert 1-F(6,1000)>F(12,1000)
assert F(1,100)-F(801,10**6)>F(1,10**13)
print("uniform rational margins PASS")

for K in [2,3,4,5,10,20,50,97,128]:
    B=1000*K*K
    b=F(1,B**K)
    l=b/10**6
    lK=l*(b/(10**7*K**6))**(K-1)
    n0=1000*K/(b*lK)
    assert n0>=20*K*K+5 and n0/(10*K)>=100*K/(b*b)
    assert n0*lK>=K*K
    assert (b/100-801*l)/K>lK
print("9 sample K chains PASS")

# Period-8 angular positions, cut immediately after integer slots.
# Test all placements of four sites allowing ties and avoiding
# half-turn arrows. Evaluate crossings and changes independently.
count=0
for pos in product(range(8),repeat=4):
    arcs=[(p,q) for p,q in product(pos,repeat=2) if 0<(q-p)%8<4]
    flow=[sum((s-p)%8<(q-p)%8 for p,q in arcs) for s in range(8)]
    for s in range(8):
        diff=sum((p==s)-(q==s) for p,q in arcs)
        assert flow[s]-flow[s-1]==diff
        count+=1
print(count,"cyclic cut transitions PASS")

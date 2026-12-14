"""Exact scalar and combinatorial guards for the connected transfer."""
from fractions import Fraction as Q


def cos6(x):
    return 1-x*x/2+x**4/24-x**6/720


D=Q('1.143');w=Q('.162');root3=Q('1.732')
tau=Q(711,2000);psi=Q(1011,2000)
assert cos6(tau)>(D+1)/(2*D)
assert cos6(psi)>1/D
assert 6*tau+2*psi>Q(22,7)
assert root3**2<3
assert w*w+root3*w>D*D-1
assert (D+3*w)**2<3 and D<Q(7,6) and w<Q(1,5) and 2*w<1
print('original connected scale and all-site supported normal guards: pass')

assert 2*(1-(w/2)**2)>1
assert D-1<Q(1,5)
assert Q(4,5)**2/4>Q(2,3)*(D-1)
assert 2-D-Q(4,5)>Q(2,3)*Q(1,5)**4
print('remote two-step strict comparison, both true span ranges: pass')

for r in range(8,33):
    for p in range(1,r-1):
        for gap in (1,2):
            rem=[j for j in range(r) if abs(j-p)>gap]
            assert any(i+1==j for i,j in zip(rem,rem[1:]))
    assert (r-2)//2>=3
for n in (21,22):
    assert 7+10*(n+1)>n*(n-1)//2
print('remote indices, blocked pivots and original order-21/22 palette guards: pass')

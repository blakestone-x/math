"""Independent symbolic comparison and discrete ledgers for 1887."""
import sympy as s
from math import comb
c,u=s.symbols("c u")
P=4*c*c-2*c-1
Q=8*c**3-6*c+1
H=lambda v:v**2+2*c*v-Q
assert s.expand(H(P)-8*c*(c-1)*(2*c**2-1))==0
for h,B in [(3,2*c-1),(5,8*c**3-8*c**2-2*c+3)]:
    z2=1+u*u+2*u*s.chebyshevt(h,c)
    assert s.rem(z2-(2+2*c)*u*u-4*c*(c+1)*(B*u-P),H(u),u)==0
    F=s.cancel(B**2*H(P/B))
    print("threshold",h,s.factor(F))
    if h==3:
        assert s.expand(F+16*c*(c-1)**2*(2*c*c-1))==0
    else:
        assert min(s.Poly(B.subs(c,c+s.Rational(9,10)),c).all_coeffs())>0
        J=s.cancel(F/(8*(1-c)*(2*c*c-1)))
        assert min(s.Poly(J.subs(c,c+s.Rational(9,10)),c).all_coeffs())>0
for k in range(5,24,2):
    r=(k-1)//2
    for mask in range(1,1<<k) if k<16 else []:
        counts=sum((mask>>i&1) and (mask>>((i+r)%k)&1) for i in range(k))
        assert counts<=mask.bit_count()
        if 2*mask.bit_count()>k:assert counts
ledgers=0
for k in range(5,102,2):
    for j in range(1,k+1):
        for t in range(j):
            for b in (0,1,k,2*k):
                n=k+j+t+b
                assert k+b+2*t<=n
                if b==0:
                    if k==5:
                        assert (2*j if t==0 else max(k,2*t))<=n
                    elif j+t<=k:assert 2*(j+t)<=n
                    else:assert 2*j>k and j+2*t<=n
                ledgers+=1
print("independent odd-cycle subsets",sum(2**k-1 for k in range(5,16,2)))
print("rank ledgers",ledgers)

"""Independent exact scalar reconstruction and 19-site census."""
import sympy as s
from itertools import combinations
c,r=s.symbols('c r')
C=4*c**3-3*c
f=lambda x,y:1+y**2+2*x*y
B=f(C,r)
A=2+2*C
D=2+2*c
for g in (B-r**2*D-(1-r)**2*(1+r),B-f(c,2*r-1)-(1-r)**2*(2*c+r-1),A-B-r*(D-A)):
    assert s.rem(g,f(c,r)-A,r)==0
print("three identities mod f_c(r)-A²")
from fractions import Fraction as F
for H,lo,hi,rl,rh,ql,qh in [(7,9009,9011,600,603,298,302),(9,9396,9398,757,760,545,552)]:
    lo,hi=F(lo,10000),F(hi,10000)
    rl,rh,ql,qh=[F(t,1000) for t in (rl,rh,ql,qh)]
    cubic=lambda x:8*x**3-4*x*x-4*x+1 if H==7 else 8*x**3-6*x-1
    assert cubic(lo)<0<cubic(hi)
    C0,C1=[4*x**3-3*x for x in (lo,hi)]
    assert f(hi,rl)<2+2*C0 and f(lo,rh)>2+2*C1
    assert f(hi,ql)<f(C0,rl) and f(lo,qh)>f(C1,rh), (H,float(f(hi,ql)),float(f(C0,rl)),float(f(lo,qh)),float(f(C1,rh)))
    assert (rl-qh)>0 and rh-ql<1-rh
    assert 4*rl**2*(1-hi**2)>(1-rl)**2
    if H==7:
        assert 4*qh**2*(1-lo**2)<(rl-qh)**2
        assert (rh-ql)**2<16*ql**2*(1-hi**2)*lo**2
    else:
        assert 4*ql**2*(1-hi**2)>(1-rl)**2
    print(H,"radial/nearest-neighbor bounds exact")
for t in combinations([0,2,3,4,6],3):
    actual=[(r,i) for r,indices in enumerate((set(range(9))-{0,6},range(9),t)) for i in indices]
    D=A=B=E=minimal=0
    for (r,x),(s,y) in combinations(actual,2):
        k=min((x-y)%9,(y-x)%9)
        D+=(r,s,k)==(0,0,1)
        A+=(r,s,k) in ((0,0,3),(0,1,1))
        B+=(r,s,k) in ((0,1,3),(0,2,1))
        E+=(r,s,k)==(1,1,1)
        minimal+=(r,s,k)==(1,2,0)
    assert (D,A,B,E,minimal)==(5,20,20,9,3)
print("H=9: ten n=19 choices verified")
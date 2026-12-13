# Independent spectral check in r = cos(theta/2); SymPy 1.14
from sympy import Rational as Q, symbols, chebyshevt as T, Poly
r=symbols('r')
ru,rl,rh=[1-Q(a,20000) for a in (183,144,148)]
inv=2*T(2,r)-1
g=2*T(3,r)-1
A=lambda j:2-2*(-1)**j*T(2*j,r)
B=lambda j:1+g**2+2*(-1)**j*g*T(2*j,r)
C=lambda j:g**2*(2+2*T(2*j,r))
for j,b in ((3,ru),(4,rl)):
    c=T(2*j,b)
    p=2*inv.subs(r,b)**2-1
    assert 0<c<1 and 0<p<1 and c*c+p*p<1
    assert T(8,b)>0 and 2*inv.subs(r,b)**2>1
count=0
def order(v,lo=ru,hi=1):
    global count
    for a,b in zip(v,v[1:]):
        poly=Poly(b-a,r,domain='QQ')
        assert poly.eval(lo)>0
        if hi==1:
            while poly.eval(1)==0: poly=poly.exquo(Poly(1-r,r,domain='QQ'))
        assert poly.count_roots(lo,hi)==0
        count+=1
order([B(1),A(2),B(3),A(4),B(5),A(6),A(5),B(4),B(2)])
order([B(5),A(7),A(5)])
order([A(6),A(7)],rl,1)
order([A(7),A(6)],ru,rh)
order([A(6),C(3),A(5),B(4),C(1),B(2)],rh,rl)
assert Poly(A(6)-A(7),r).count_roots(ru,1)==1
print("Chebyshev/Sturm strict gaps:",count,"; one equality A6=A7; angle guards pass")

"""Exact diagnostic for the conditional eight-rank theorem, Python 3+SymPy."""
import sympy as S

c,r,q,y,z=S.symbols('c r q y z')
F=lambda x:1+x*x+2*x*c
C=4*c**3-3*c
x=2*c*c-1
D=2+2*c; L=2+2*C
B=1+r*r+2*C*r
K=2+2*(16*c**5-20*c**3+5*c)
H=r*r+q*q+2*c*r*q
P=2*(c-C)
lam=1-r
G=(4*c*c-2*c-1-r)*(r*r+c)+2*c*c*lam*r
A=16*c**5-16*c**3+5*c-1
B1=-12*c**3+2*c*c+7*c-1
checks=0
def zero(t):
    global checks
    a=S.cancel(t).as_numer_denom()[0]
    a=S.rem(a,F(q)-B,q)
    a=S.rem(a,F(r)-L,r)
    assert S.expand(a)==0, a
    checks+=1
zero(F(x)-L-4*c*(1-c)**2*(1+c))
zero(F(r*r)-B-r*lam**2*(1+r))
zero(B-K-P*(2*x-r))
zero(B-D*r*r-lam**2*(1+r))
zero(r*r*L-H-(r*r-q)*(r*r+q+2*c*r))
zero(4*c*(x-r)-lam*(2*c-1-r))
zero(2*c*(H-K)-(1+r)*lam**2*(4*c*c-2*c-1-r+4*c*c*lam*r/(r*r+q+2*c)))
zero(G-A-B1*r)
zero(A+B1*x-2*c*(1-c*c)*(4*c*c-2*c-1))
zero(1-r*r+2*(C-c*r)*y-(1-r*r)*(1-y))
zero(2*(x-r)*(x+r+2*c)-(1-c)*lam*(1+r+2*c))
zero(1-r*r+r*(2*x*x-1-r)-lam*(1-2*r*r)-2*r*(x*x-r*r))
zero(B-F(2*r-1)-lam**2*(2*c-lam))
print('algebraic identities',checks)

Q=S.Rational
u=Q(939,1000)
T=S.Poly(S.cancel((K-x*x*(1+3*x*x))/(2*(1-c))).subs(c,z+u),z)
floors=(Q(1,5),26,240,680,850,550,180,23)
assert T.degree()==7 and all(T.nth(k)>a for k,a in enumerate(floors))
print('positive cap coefficient floors',[S.floor(T.nth(k)) for k in range(8)])
assert C.subs(c,u)<Q(1,2)
assert (L-F(Q(3,4))).subs(c,u)>0 and x.subs(c,u)>Q(76,100)
assert (B1.subs(c,Q(9,10))<0 and S.diff(B1,c).subs(c,Q(9,10))<0)
assert (1-u)/2*(1+Q(24,100)/(Q(76,100)+Q(75,100)+2*u)) < Q(33,1000)
assert 1-2*Q(3,4)**2+Q(132,1000)*Q(3,4)<0

lo,hi=Q(9009,10000),Q(901,1000)
r0,r1=Q(60,100),Q(602,1000)
q0,q1=Q(29,100),Q(31,100)
R=8*c**3-4*c*c-4*c+1
assert R.subs(c,lo)<0<R.subs(c,hi)
assert Q(62,100)<x.subs(c,lo)<x.subs(c,hi)<Q(625,1000)
assert Q(22,100)<C.subs(c,lo)<C.subs(c,hi)<Q(223,1000)
assert F(r0).subs(c,hi)<L.subs(c,lo) and L.subs(c,hi)<F(r1).subs(c,lo)
assert F(q0).subs(c,hi)<B.subs({r:r0,c:lo})
assert F(q1).subs(c,lo)>B.subs({r:r1,c:hi})
assert r1**2+q1**2+2*r1*q1*Q(625,1000)<Q(7,10)
assert Q(866,1000)**2<Q(3,4)
assert r1*r1*L.subs(c,hi)<1
assert 1-r1*r1-2*(Q(223,1000)+r1)*q1>0
assert 1-r0*r0-2*(lo+r0)*Q(264,1000)<0
print('seven and nine endpoint guards pass')

# Enumerate all middle-index subsets through h=17. Check both compulsory
# chord offsets. For h=7,9,11 also test every qualifying double set.
mc=bc=0
for h in range(7,18,2):
    m=h//2
    V=(1<<h)-1
    shift=lambda v,b: ((v<<b)|(v>>(h-b)))&V
    for J in range(1<<h):
        j=J.bit_count()
        if j<=h//2: continue
        mc+=1
        assert J&shift(J,m) and J&shift(J,m-1)
        if h<=11:
            for Qset in range(1<<h):
                k=Qset.bit_count()
                if not h-j<k<j: continue
                assert J&Qset and J&shift(Qset,m)
                bc+=1
print('middle subsets',mc,'simultaneous double-subset tests',bc)

"""Author-independent exact checks: symbolic ring elimination and cyclic lifts."""
import sympy as S
from math import gcd
x,l=S.symbols("x l")
D=1/(2*x-1)
R2=D**2/(2*(1+x))
p=D**2-1
m2=R2*(1-l)**2
poly=l*l+2*x*l+1-1/R2
def check(y):
    e=S.cancel(y).as_numer_denom()[0]
    assert S.rem(e,poly,l)==0
def A(h):return 2*R2*(1+S.chebyshevt(2*h+1,x))
def B(h):return l*l*A(h)
def T(h):return R2*(1+l*l+2*l*S.chebyshevt(2*h+1,x))
check(A(0)-D**2)
check(A(1)-1)
check(T(0)-1)
check(T(1)-1+l*p)
check(A(2)-1+2*(2*x*x-1)*p)
check(T(1)-1+p-2*m2-m2*(2*x-1+l))
check(1-p+2*m2-B(0)-2*m2*(1-x))
print("Exact mixed-contact polynomial reductions: PASS")
# compute critical first jets in t=1-cos(omega)=omega**2/2+O(omega**4)
t=S.symbols("t")
lv=-x+S.sqrt(x*x-1+1/R2)
for numerator in [A(2),B(1)]:
    q=S.cancel(((1-numerator)/p).subs(l,lv))
    print(S.series(q.subs(x,1-t),t,0,2))
# Cyclic local geometry by integral indexing: directed rank walks must
# alternate around the two antipodal arms.
sites=0
for n in range(19,180,2):
    d=n//2
    assert gcd(n,d)==1
    for i in range(n):
        arm=[(i+j*d)%n for j in range(-8,9)]
        assert len(set(arm))==len(arm)
        for h in range(4):
            p0=i+d-h
            q0=i+d+1+h
            assert set([p0%n,q0%n])==set([arm[8+2*h+1],arm[8-2*h-1]])
        sites+=1
print("Oriented pin checks",sites)
# Distinct approximate ranks; no rounded trigonometry.
levels={}
for h in range(1024):
    for tag,shift in (("A",-1),("B",1),("T",0)):
        levels.setdefault(h*(h+1)//2+shift,[]).append((tag,h))
ties={k:v for k,v in levels.items() if len(v)>1}
assert ties=={0:[("T",0),("A",1)],1:[("B",0),("T",1)],2:[("B",1),("A",2)]}
print("Integer-level aliases",ties)

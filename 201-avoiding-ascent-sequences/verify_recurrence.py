"""Exact certificate for the all-length scalar recurrence.

Run with Python 3 and SymPy. All reductions are over Q(z), not modulo
a prime or to finite z order, except the explicit five initial values.
The manuscript identifies the curve-derived G with the counting series.
"""
import sympy as s
from sympy.polys.fields import field
from sympy import QQ
R,z=field("z",QQ); t=1-z
w=s.Symbol("w")
def ringpoly(expr): return s.Poly(expr,w,domain=R.to_domain())
Z=z.as_expr();T=1-Z
P=ringpoly(w**3-(2+Z-2*Z**2)*w**2+T**2*(1+Z**2)*w-T**4*Z)
D=(1-Z+Z**2)*(1+229*Z+270*Z**2-1695*Z**3+1430*Z**4-235*Z**5+Z**6)
Q=Z**12+510*Z**11-14631*Z**10+80090*Z**9-218058*Z**8+316290*Z**7-253239*Z**6+131562*Z**5-70998*Z**4+37950*Z**3-8955*Z**2-522*Z+1
A=2+26*Z-115*Z**2+166*Z**3-111*Z**4+42*Z**5-10*Z**6
B=6-36*Z+72*Z**2+12*Z**3-54*Z**4+12*Z**5
C=-9+30*Z-45*Z**2+12*Z**3
M=ringpoly(A+B*w+C*w*w)
assert (M**3-3*D*T**4*M-2*Q*T**6).rem(P).is_zero
print('paper cubic transform exact',flush=True)
G=ringpoly(M.as_expr()/(24*T**3*Z**3)-(Z**4+26*Z**3-45*Z**2+18*Z+1)/(12*T*Z**3))
def dz(F): return s.Poly.from_dict({k:v.diff(z) for k,v in F.rep.to_dict().items()}, gens=w,domain=R.to_domain())
Wprime=(-dz(P)*P.diff().invert(P)).rem(P)
def theta(F): return (Z*(dz(F)+F.diff()*Wprime)).rem(P)
assert s.Poly(P.as_expr().subs(Z,0),w).eval(0)==0 and s.Poly(P.as_expr().subs(Z,0),w).diff().eval(0)==1
one=[1,1,2,5,15]
W=0
for i in range(1,8):
    W-=Z**i*s.Poly(P.as_expr().subs(w,W),Z).nth(i)
E=G.as_expr()
# Coefficients below z^5, including all possible negative powers.
assert s.series(E.subs(w,W)-sum(v*Z**i for i,v in enumerate(one)),Z,0,5).removeO()==0
print('right sign and initial terms exact',flush=True)
cs=[(2,1,0),(6,45,60),(-34,-263,-480),(44,421,984),(-20,-235,-684),(2,31,120)]
ans=ringpoly(0)
for j,(a,b,c) in enumerate(cs):
    F=G-ringpoly(sum(one[i]*Z**i for i in range(j)))
    H=theta(F)-j*F
    I=theta(H)-j*H
    ans+=Z**(5-j)*(a*I+b*H+c*F)
assert ans.is_zero
print('exact all-index scalar recurrence')
c=4*Z**2/T
U=(c*ringpoly(1-w/Z).invert(P)).rem(P)
v=s.Symbol('v')
curve=v**3-2*c*v*v+c*c*v+((T*T-Z)*v+c*Z)**2/T**2
J=U
for A0 in [0,c,c/Z]:
    inv=(U-A0).invert(P)
    J+=(2*s.diff(curve,v).subs(v,A0)*inv+4*curve.subs(v,A0)*inv**2).rem(P)
J=J.rem(P)
a2=-2*c+(T*T-Z)**2/T**2
bm=(-ringpoly(a2)-J)/2
G2=ringpoly(1+T/Z-(1+T)/Z**2)+bm/(c*Z)
assert G2==G, (G2-G).as_expr()
print('exact equality with the curve-derived counting formula')

# Check the rational identities used in the local pole-cancellation proof.
x,y=s.symbols("x y")
f=-T*x*x/Z+x/Z**2+(T*T+T-1)/(Z**2*T*(x-1))-1/(Z*T*(x-1)**2)
assert s.cancel(Z*f.subs(x,0)+T/Z)==0
assert s.cancel(Z*s.diff(f,x).subs(x,0)+Z/T)==0
assert s.cancel(Z*f.subs(x,1/T)+T/Z)==0
S=(T+(Z+T*T)*y-Z*Z*y*y)/(T*(T+Z*y))
D=(y-1)*Z/T
assert s.cancel((-T/Z)*S+1/Z**2-(T*T+T-1)/(Z**2*T*D)+(S-2)/(Z*T*D**2)-y)==0
Up=c/(1-T*x)
Jx=s.cancel(Up+sum(2*s.diff(curve,v).subs(v,q)/(Up-q)+4*curve.subs(v,q)/(Up-q)**2 for q in [0,c,c/Z]))
N=s.cancel(Jx*x*x*(x-1)**2*(1-T*x))
assert s.cancel(N.subs(Z,0)-4*(x-1)**4)==0
J1=s.cancel((x-1)**2*Jx)
assert s.cancel(J1.subs(x,1)-4*Z**2/T**2)==0
assert s.cancel(s.diff(J1,x).subs(x,1)+4*Z*(Z**2-3*Z+1)/T**2)==0
assert s.cancel(s.diff(J1,x,2).subs(x,1))==0
assert s.cancel(s.cancel(x*x*Jx).subs(x,0)-4)==0
print('rational separation and pole data exact')

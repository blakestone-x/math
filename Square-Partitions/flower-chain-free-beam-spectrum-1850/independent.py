"""Fresh stationarity solution by edge ODE endpoint forces, rational signs.

Requires Python 3 and SymPy (checked with 1.14.0). The unknowns are the
reflection-even load response and its multiplier; none of their values
is used to assemble the equations. The unconstrained residual is tested
in each physical coordinate, not just the symmetry sector.
"""
from sympy import Rational as R, symbols, Matrix, linsolve, cancel
from fractions import Fraction as F
from math import factorial
lam, gamma=symbols('lambda gamma')
b0,q0,a1,b1,q1,p,ax,bx,qx=symbols('b0 q0 a1 b1 q1 p ax bx qx')
unknown=(b0,q0,a1,b1,q1,p,ax,bx,qx,gamma)
T=R(1,2)
z=[(T,-T),(T,T),(0,1),(-T,T),(-T,-T),(0,-1)]
def diff(x,y): return tuple(i-j for i,j in zip(x,y))
def data(k,out):
    a,b,q= ((0,0,p) if out else (0,b0,q0)) if k%3==0 else (
        (ax,bx,qx) if out else (a1,b1,q1))
    if k in (2,3,4):a=-a;q=-q
    if k in (4,5):a=-a
    return a,b,q
Y=[data(k,outer) for outer in (0,1) for k in range(6)]
def normal(y,n):
    a,b,q=y; g,h=n
    return 3*g*a+h*b, -h*a+g*b
# Derivative variables are independent under both reflections.
var=list(symbols('v:34')); it=iter(var)
dy=[(0 if i in (6,9) else next(it),next(it),next(it)) for i in range(12)]
assert next(it,None) is None
mass=Matrix.zeros(2)
def forces(v,w,n,m,h=None):
    U,W=normal(Y[v],n); V,Z=normal(Y[w],m)
    u,s=normal(dy[v],n); b,t=normal(dy[w],m)
    area=Y[w][2]-Y[v][2]
    delta=dy[w][2]-dy[v][2]
    if h is not None:
        # u''=-f on [0,h] with u(0)=U,u(h)=V, integral=area.
        f=12*(area-h*(U+V)/2)/h**3
        start=(V-U)/h+f*h/2; end=start-f*h
        mass[:,:]=mass+h*Matrix([n[0],n[1]])*Matrix([[n[0],n[1]]])
        return end*b-start*u+f*delta
    # u''+u=-f on [0,2pi/3]; endpoint tractions in sqrt(3) units.
    f=3*(area-U-V)/(6-2*lam)
    start=U+2*V+3*f; end=-V-2*U-3*f
    return end*b-start*u+3*f*delta+3*T*(u*W+U*s-b*Z-V*t)
bil=0
for k,n in enumerate(z):
    edge_n=diff(z[(k+1)%6],n)
    bil+=forces((k-1)%6,k,n,n,R(1,3))
    bil+=forces(k+6,k,edge_n,edge_n,(R(1,6) if k%3==0 else R(2,3)))
for k in (2,5):bil+=forces(k+5,k+6,z[k-1],z[(k+1)%6])
assert mass==Matrix([[1,0],[0,2]]) # horizontal component still in scaled coordinates
def trace(v,hi,mid,lo):
    A=(v[hi][2]-v[lo][2])/3
    W=R(-4,9)*(v[hi][2]+v[lo][2]-2*v[mid][2])
    d=v[hi][1]-v[lo][1]
    c=v[hi][1]+v[lo][1]-2*v[mid][1]
    return A,W,d,c
load=dload=0
for sg,hi,mid,lo in ((1,7,6,11),(-1,8,9,10)):
    A,W,d,c=trace(Y,hi,mid,lo)
    AA,WW,dd,cc=trace(dy,hi,mid,lo)
    load+=sg*W;dload+=sg*WW
    for i,s in ((hi,sg),(lo,-sg)):
        bil+=3*T*s*(Y[i][1]*dy[i][0]+Y[i][0]*dy[i][1])
    bil-=3*T*sg*(2*(A*dd+AA*d)-W*cc-WW*c)
eq=[cancel((3-lam)*(bil-gamma*dload).diff(v)) for v in var]+[load-1]
assert len(eq)==35
solutions=linsolve(eq,unknown)
assert len(solutions)==1
vals=tuple(cancel(x) for x in next(iter(solutions)))
for g in eq:assert cancel(g.subs(dict(zip(unknown,vals))))==0
D=227+64*lam
scaled=tuple(cancel(144*D*x) for x in vals[:-1])
assert scaled==(-6444-1728*lam,192-496*lam,-10412-3424*lam,
                12840+6240*lam,-2070-1040*lam,777-336*lam,
                -6948+2304*lam,25824+14208*lam,-17610-5520*lam)
assert cancel(D*vals[-1])==1510+620*lam
print('Exact endpoint-force solve: 34 unsymmetrized equations + unit load; Gamma =',vals[-1])
print('144 D times reflection-sector values:',scaled)
print('Straight translation masses in sqrt(3) units: horizontal 3, vertical 2, cross 0')

# Independent decimal enclosure via sin(pi) and cos(tau)cosh(tau)-1.
# Sum up to odd/even exponent 79/78 at x<5.  Next term times
# two bounds the remaining absolute tail by geometric domination.
def series(x,odd=False,hyper=False):
    assert 0<x<5
    o=int(odd)
    def term(i):return x**(2*i+o)/factorial(2*i+o)
    s=sum(term(i)*(1 if hyper else (-1)**i) for i in range(40))
    return s-2*term(40),s+2*term(40)
pl=F('3.14159265358979323846'); ph=pl+F(1,10**20)
assert series(pl,True)[0]>0>series(ph,True)[1]
rl=F('1.73205080756887729352'); rh=rl+F(1,10**20)
assert rl**2<3<rh**2
tl=F('4.73004074486270402602'); th=tl+F(1,10**20)
assert 3*ph/2<tl<th<2*pl
for x in (tl,th):
    cl,ch=series(x)
    hl,hh=series(x,False,True)
    assert cl>0 and hl>0
    if x==tl:assert ch*hh<1
    else:assert cl*hl>1
ll,lh=pl/rh,ph/rl
low=tl**4*(1510+620*ll)/(227+64*lh)/(9*rh*(10+2*rh+4*ph/3))
high=th**4*(1510+620*lh)/(227+64*ll)/(9*rl*(10+2*rl+4*pl/3))
k=10**15
a,b=low*k//1,1+high*k//1
assert F('13.96845')<F(a,k)<F(b,k)<F('13.96846')
print('First limit coefficient enclosed in',a,b,'times 10^-15')

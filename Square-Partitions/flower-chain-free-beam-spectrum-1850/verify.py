"""Unconstrained 34-coordinate certificate for the free-end bending modulus.
All tests use integer and Fraction arithmetic. Polynomial interpolation after
clearing (3-lambda)(227+64*lambda) is justified in theorem.md.
"""
from fractions import Fraction as F
from collections import Counter

def add(u,v): return tuple(x+y for x,y in zip(u,v))
def diff(u,v): return tuple(x-y for x,y in zip(u,v))
def scale(s,u): return tuple(s*x for x in u)
def dot(u,v): return 3*u[0]*v[0]+u[1]*v[1]
def cross(u,v): return u[0]*v[1]-u[1]*v[0]
z=[tuple(F(v,2) for v in t) for t in [(1,-1),(1,1),(0,2),(-1,1),(-1,-1),(0,-2)]]

def check(cuts,lam):
    def I(j):return j%6
    def X(j):return 6+j%6
    positions={}
    for j in range(6):
        w=add(z[j],z[(j+1)%6])
        positions[I(j)]=scale(F(1,3),w)
        positions[X(j)]=scale(F(1,2),w) if j in cuts else w
    # Each bridge midpoint needs just b,q.
    fixed={(X(j),0) for j in cuts}
    basis=sorted({(i,k) for i in positions for k in range(3)}-fixed)
    N=len(basis)
    assert N==36-len(cuts)
    def var(v,k):
        t=(v,k)
        return {basis.index(t):F(1)} if t in basis else {}
    def lin(*pairs):
        v=Counter()
        for c,f in pairs:
            for i,x in f.items(): v[i]+=c*x
        return v
    def values(v,g):
        x=var(v,0); y=var(v,1)
        return lin((3*g[0],x),(g[1],y)),lin((g[0],y),(-g[1],x))
    raw=[[F(0) for j in basis] for i in basis]
    inc={v:[] for v in positions}
    def addterm(f,g,c):
        for i,x in f.items():
            for j,y in g.items(): raw[i][j]+=x*y*c
    def sq(f,c): addterm(f,f,c)
    def primitive(v,w):
        return lin((1,var(w,2)),(-1,var(v,2)))
    line_mass=[F(0)]*3
    def straight(v,w):
        r=diff(positions[w],positions[v])
        d=next(d for d in (F(1,6),F(1,3),F(2,3)) if dot(r,r)==3*d*d)
        n=(r[1]/(3*d),-r[0]/d)
        assert dot(n,n)==1 and cross(n,r)==d
        inc[v].append(n); inc[w].append(scale(-1,n))
        # Cartesian x^2, y^2 mass in sqrt(3) units; xy mass in 3 units.
        line_mass[0]+=d*3*n[0]**2
        line_mass[1]+=d*n[1]**2
        line_mass[2]+=d*n[0]*n[1]
        u,_=values(v,n); q,_=values(w,n)
        sq(lin((1,u),(-1,q)),1/d)
        sq(lin((1,primitive(v,w)),(-d/2,u),(-d/2,q)),12/d**3)
    ss=[]
    def outer(v,w,ctr):
        g=diff(positions[v],ctr); h=diff(positions[w],ctr)
        assert dot(g,g)==dot(h,h)==1
        inc[v].append(g); inc[w].append(scale(-1,h))
        u,t=values(v,g); q,r=values(w,h)
        addterm(u,t,3); addterm(q,r,-3)
        assert dot(g,h)==F(-1,2) and cross(g,h)==F(1,2)
        sq(lin((1,u),(-1,q)),F(1,2))
        sq(lin((1,u),(1,q)),F(-3,2))
        ss.append(lin((1,primitive(v,w)),(-1,u),(-1,q)))
        sq(ss[-1],3/(2-2*lam/3))

    for j in range(6):
        straight(I(j),I(j-1))
        straight(I(j),X(j))
        if j not in cuts and (j-1)%6 not in cuts:
            outer(X(j-1),X(j),z[j])
    tr=[]
    for k in cuts:
        s=1 if k==0 else -1
        hi=X(k+s); lo=X(k-s); mid=X(k)
        assert positions[hi]==(F(s,2),F(3,2))
        assert positions[lo]==(F(s,2),F(-3,2))
        assert positions[mid]==(F(s,2),0)
        # End at top/right cut; start at top/left cut. Include the
        # actual unit limiting normal and separate tangential traces.
        for j,vertical in ((hi,1),(lo,-1)):
            n=(F(0),F(vertical))
            u,t=values(j,n)
            terminal_sign=s*vertical
            addterm(u,t,-3*terminal_sign)
            inc[j].append(scale(-terminal_sign,n))
        # Reconstruct the rigid mixed flux using the two q differences.
        up=primitive(mid,hi); down=primitive(mid,lo)
        alpha=lin((F(1,3),up),(-F(1,3),down))
        omega=lin((-F(4,9),up),(-F(4,9),down))
        dv=lin((1,var(hi,1)),(-1,var(lo,1)))
        cv=lin((1,var(hi,1)),(1,var(lo,1)),(-2,var(mid,1)))
        tr.append((alpha,omega,var(mid,1),var(mid,2),dv,cv))
        addterm(alpha,dv,-6*s)
        addterm(omega,cv,3*s)
    for v,seq in inc.items():
        if v in {X(j) for j in cuts}:
            assert len(seq)==1 and seq[0][0]==0
        else:
            assert len(seq)==3 and all(sum(c)==0 for c in zip(*seq))
    M=[[(x+y)/2 for x,y in zip(row,col)] for row,col in zip(raw,zip(*raw))]
    assert line_mass==[3,2,0]
    assert len(ss)==2 and len(positions)-len(cuts)==10
    jump=lin((1,tr[0][1]),(-1,tr[1][1]))
    return M,basis,jump,tr


# Unit residual test: on [0,h], z -> 6*z*(h-z)/h**3 has
# integral 1 and derivative energy 12/h**3, computed by integration.
for h in [F(1,6),F(1,3),F(2,3)]:
    a=6/h**2; b=-6/h**3
    assert a*h*h/2+b*h**3/3==1
    assert a*a*h+2*a*b*h*h+4*b*b*h**3/3==12/h**3
print("straight interval: 3 exact unit-integral energies 12/h^3")

def certificate(l):
    H,basis,jump,tr=check((0,3),l)
    # Four orbits under x and y reflections. a flips under both;
    # b is even in both, q only flips with x.
    D=227+64*l
    gamma=(1510+620*l)/D
    rows=[
        (0,-6444-1728*l,192-496*l),
        (-10412-3424*l,12840+6240*l,-2070-1040*l),
        (0,0,777-336*l),
        (-6948+2304*l,25824+14208*l,-17610-5520*l)]
    def lookup(p,k):
        radial=int(p%3!=0)
        g=2*(p//6)+radial
        xsign=(1,1,-1,-1,-1,1)[p%6]
        ysign=(1,1,1,1,-1,-1)[p%6]
        return rows[g][k]*(xsign*ysign,1,xsign)[k]/(144*D)
    v=[lookup(i,k) for i,k in basis]
    def val(f):return sum(v[i]*x for i,x in f.items())
    for side,col in zip((1,-1),tr):
        alpha,omega,b,q,dv,cv=map(val,col)
        assert alpha==b==dv==0
        assert omega==F(side,2)
        assert q==side*(777-336*l)/(144*D)
        assert cv==2*(25824+14208*l)/(144*D)
    assert val(jump)==1
    for i,row in enumerate(H):
        assert sum(x*y for x,y in zip(row,v))==gamma*jump.get(i,0), (i,row)
    print('lambda',l,'checked',len(H),'stationarity identities; Gamma',gamma)
for l in [F(0),F(1),F(2)]:certificate(l)

print("mass: 10 vertices, 2 arcs, line xx=3*sqrt(3), yy=2*sqrt(3), xy=0")

# Rational enclosure via Machin, integer squares and cosine/cosh sign checks.
from math import factorial
def atan_part(m,j):return sum(F((-1)**i,(2*i+1)*m**(2*i+1)) for i in range(j))
pl=16*atan_part(5,12)-4*atan_part(239,7)
ph=16*atan_part(5,13)-4*atan_part(239,6)
sl=F(1732050807568877,10**15)
sh=sl+F(1,10**15)
assert sl**2<3<sh**2 and F(314,100)<pl<ph<F(315,100)
def sign(x):
    assert 3*ph/2<x<2*pl and x<5
    c=sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(31))
    h=sum(x**(2*j)/factorial(2*j) for j in range(31))
    e=2*x**62/factorial(62)
    assert 0<e<min(c,h)
    if (c-e)*(h-e)>1:return 1
    assert (c+e)*(h+e)<1
    return -1
tl=F(47300407448,10**10)
th=tl+F(1,10**10)
assert sign(tl)==-1 and sign(th)==1
def gamma(l):return (1510+620*l)/(227+64*l)
assert 620*227>64*1510
def mass(s,p):return 10+2*s+4*p/3
lo=tl**4*gamma(pl/sh)/(9*sh*mass(sh,ph))
hi=th**4*gamma(ph/sl)/(9*sl*mass(sl,pl))
assert F(1396845,10**5)<lo<hi<F(1396846,10**5)
print("4.7300407448 < tau_1 < 4.7300407449")
print("13.96845 < lim r^4 g^0_{r,1} < 13.96846")

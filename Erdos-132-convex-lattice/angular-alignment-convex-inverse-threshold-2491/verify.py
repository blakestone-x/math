"""Exact diagnostics; the proof is analytical. Python 3 with SymPy."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import gcd
import sympy as S

x,y,z,u,v,t,c=S.symbols('x y z u v t c')
f=(v*x*(y*(1-u+x**2)-x*(1-v+y**2)))/(u*y*(v*x-u*y))
w=u*y*z/(v*x)
eq=x*(1-v+y**2-v*w**2)-y*(1-u+x**2-u*z**2)
assert S.cancel(eq-u*y*(v*x-u*y)/(v*x)*(z**2-f))==0
assert S.cancel(eq.subs(y,v*x/u)+x*(v/u-1)*(1-v*x**2/u))==0
g=x**2*(x-y)/(v*x-u*y)
assert S.cancel(f.subs({x:c*x,y:c*y})/c**2-v/u*g-(f-v/u*g)/c**2)==0
poly=(2*v-(3*u+v)*t+2*u*t*t)/(u-v)
assert S.cancel(g.diff(x)/g.diff(y)-poly.subs(t,y/x))==0
assert S.cancel(poly.diff(t).subs(t,0)/poly.subs(t,0)+(3*u+v)/(2*v))==0
for pair in [(1,2),(2,1),(1,1+S.Rational(1,10**25)),(S.Rational(2,3),S.Rational(4,7))]:
    model=f.subs({u:pair[0],v:pair[1]})
    r=S.cancel(model.diff(x)/model.diff(y))
    assert S.cancel((r.diff(x)/r).diff(y))!=0
print('Radial normalization, zero denominator, scaling and four full derivative tests: pass')

# After inverse rotation take both pin vectors on one coordinate axis.
# These nontrivial projective coincidences test signs and singular strata.
groups=defaultdict(list)
for a,b in product(range(1,9),repeat=2):
    for p,q in product(range(-12,13),repeat=2):
        if p*q==0 or sorted((a,abs(p)))==sorted((b,abs(q))):
            continue
        coeff=(a*p,b*q,a*a-b*b+p*p-q*q)
        h=gcd(*coeff)*(1 if p>0 else -1)
        groups[tuple(j//h for j in coeff)].append((a,b,p,q))
C=Counter()
for group in groups.values():
    assert max(Counter((row[0],row[1]) for row in group).values())<=2
    for (a,b,p,q),(c,d,P,Qp) in product(group,repeat=2):
        C['total']+=1
        if b*c==d*a:
            C['same']+=1
            continue
        L=Q(c*P,a*p)
        assert L==Q(d*Qp,b*q)
        C['negative' if L<0 else 'positive']+=1
        sign=1 if L>0 else -1
        U,V=Q(b*b,a*a),Q(d*d,c*c)
        X,Y,Z,W=Q(abs(p),a),Q(sign*abs(P),c),Q(abs(q),b),Q(sign*abs(Qp),d)
        assert L==c*c*Y/(a*a*X) and W==U*Y*Z/(V*X)
        if V*X==U*Y:
            assert V*X*X==U and L==Q(d*d,b*b)
            C['singular']+=1
        else:
            assert Z*Z==V*X*(Y*(1-U+X*X)-X*(1-V+Y*Y))/(U*Y*(V*X-U*Y))
            C['v1']+=int(V==1)
            C['regular']+=1
assert all(C[k] for k in ('same','negative','positive','singular','regular','v1'))
print('Projective pairs total / same ratio / differing +,- / pole / regular / regular v=1:',
      *(C[k] for k in ('total','same','positive','negative','singular','regular','v1')))

# Convex cap on three interlaced shells.  The step rotation is rational.
def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def div(a,b):
    return mul(a,(b[0],-b[1]))
def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]
def distance(a,b):
    return dot(a,a)+dot(b,b)-2*dot(a,b)
def turn(a,b,c):
    return (b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0])

dirs=[(1,0)]
for _ in range(30):
    dirs.append(mul(dirs[-1],(Q(9999,10001),Q(200,10001))))
layers=[Q(1000000+i%3,1000000) for i in range(31)]
sites=[(r*p,r*q) for r,(p,q) in zip(layers,dirs)]
assert all(turn(*sites[i:i+3])>0 for i in range(29))
assert all(distance(sites[i],sites[j])<distance(sites[i],sites[j+1])
           for j in range(30) for i in range(j+1))
A=defaultdict(set)
for r,d0 in zip(layers,dirs):
    A[r].add(d0)
energy=peak=0
for i,j in product(A,repeat=2):
    freq=Counter(div(x,y) for x,y in product(A[i],A[j]))
    energy+=sum(n*n for n in freq.values())
    peak+=len(A[i])*len(A[j])*max(freq.values())
full=Counter()
for i in range(15):
    for j in range(16,31):
        full[(distance(sites[i],sites[j]),distance(sites[i+1],sites[j]))]+=1
E=sum(w*w for w in full.values())
assert E<=4*energy<=4*peak
print('Cap profile / angular energy / weighted peak:',E,energy,peak)

for tau in (Q(0),Q(1,10**7),Q(1,2000)):
    a=Q(205,224)+tau
    b=Q(3,4)+tau
    g=2*(1-b)/7
    l=3*a-2
    k=a+l-2*b
    assert Q(11,12)-Q(205,224)==Q(1,672)
    assert l==Q(167,224)+3*tau and k==Q(9,56)+2*tau
    assert a>Q(8,9) and 7*a>6 and k>g>0 and l<b
    assert k+l>b and 1+l>2*b
    assert Q(12,7)+2*b/7==2-g and 1+b<2-g
    low=1+2*l
    main=b+Q(7,4)-g/8
    assert low-main==Q(139,28)*tau
    assert low-max((4*b+4-g)/3,2*b,Q(2))>tau
    if tau:
        assert low>main+tau
    else:
        assert low==main==Q(279,112)
print('Exact exponent margins; zero endpoint slack at 205/224: pass')

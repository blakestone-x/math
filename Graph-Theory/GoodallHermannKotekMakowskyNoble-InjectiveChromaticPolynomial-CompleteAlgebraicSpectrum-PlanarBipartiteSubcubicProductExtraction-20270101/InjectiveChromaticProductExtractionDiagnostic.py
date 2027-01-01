"""Exact finite/symbolic injective two-transfer checks."""
from itertools import product, combinations
import sympy as S
def matrices(k):
    I=S.eye(k);J=S.ones(k,k);return I,J,J-I
def ad(*c):return int(len(c)==len(set(c)))
N=0
for k in range(3,7):
    I,J,M=matrices(k)
    for a,b in [(0,0),(0,1)]:
        d=sum(ad(a,c,p)*ad(b,c,p) for c,p in product(range(k),repeat=2))
        dt=sum(ad(a,c,p)*ad(b,c,q)*int(p!=q) for c,p,q in product(range(k),repeat=3))
        assert d==((k-1)*(k-2) if a==b else (k-2)*(k-3))
        assert dt==((k-1)*(k-2)*(k-3) if a==b else (k-2)*(k*k-5*k+7))
        N+=2
    Q=(k-1)**2;r=1-k
    for tri in [False,True]:
        a= (k-2)*(k-4) if tri else 2*(k-2)
        if not a:continue
        b=S.Rational((k-1)*(k-2)**2,k-4) if tri else S.Rational((k-1)*(k-2),2)
        B=a*(I+(b-1)/k*J)
        for i,j in product(range(3),repeat=2):
            u=r*Q**(i+j);v=Q**i*b**j
            assert M**(2*i+2*j+1)==-(I+S.Rational(u-1,k)*J)
            assert M**(2*i)*B**j==a**j*(I+(v-1)/k*J)
            N+=2
print("finite double/triangle and paired series transfer checks:",N)
def count_direct(n,E,k,edge=False):
    if edge:
        edges=list(combinations(range(len(E)),2))
        adj=[(i,j) for i,j in edges if set(E[i])&set(E[j])]
        n=len(E)
    else: adj=E
    return sum(all(c[a]!=c[b] for a,b in adj) for c in product(range(k),repeat=n))
def count_inj_inc(n,E,k):
    G=[];N=n+len(E)
    for i,(a,b) in enumerate(E):G.extend([(a,n+i),(b,n+i)])
    adj=[set() for _ in range(N)]
    for a,b in G:adj[a].add(b);adj[b].add(a)
    conj={tuple(sorted(pair)) for v in range(N) for pair in combinations(adj[v],2)}
    return sum(all(c[a]!=c[b] for a,b in conj) for c in product(range(k),repeat=N))
fixtures=[(2,[(0,1),(0,1)]),(4,[(0,1),(1,2),(1,2),(2,3)]),
          (5,[(0,1),(1,2),(1,3),(3,2),(2,4)]),(3,[(0,1),(1,2),(2,0)])]
for n,E in fixtures:
    assert count_inj_inc(n,E,3)==count_direct(n,E,3)*count_direct(n,E,3,True)
print("actual simple incidence graphs checked:",len(fixtures))
# Recover a genuinely arbitrary polynomial in u,v by the nested interpolation.
u,v=S.symbols('u v');r=-2;Q=4;b=S.Integer(1);m=4
f=sum((a+1)*(-1)**d*(d+2)*u**a*v**d for a,d in product(range(m+1),repeat=2))
ys=[]
for j in range(m+1):
    vals=S.Matrix([f.subs({u:r*Q**(i+j),v:Q**i*b**j}) for i in range(2*m+1)])
    A=S.Matrix([[Q**(i*h) for h in range(2*m+1)]for i in range(2*m+1)])
    ys.append(A.inv()*vals)
got=0
for h in range(2*m+1):
    inds=list(range(max(0,h-m),min(h,m)+1))
    B=S.Matrix([[(Q**a*b**(h-a))**j for a in inds]for j in range(len(inds))])
    z=B.inv()*S.Matrix([ys[j][h] for j in range(len(inds))])
    for a,val in zip(inds,z):got+=val/S.Integer(r)**a*u**a*v**(h-a)
assert S.expand(got-f)==0
print("two-dimensional exact coefficient recovery: 25 coefficients PASS")
z,x=S.symbols('z x')
q=(x-1)**2;b=(x-1)*(x-2)/2;bt=(x-1)*(x-2)**2/(x-4)
xx=2*(1-z)/(2-z)
assert S.factor((q/b).subs(x,xx)-z)==0
assert S.factor((q/bt).subs(x,xx)-z*(3-z)/2)==0
for h in [3,4,6]:
    p=S.Poly(S.cyclotomic_poly(h,z),z)
    def rem(f):return S.rem(S.Poly(S.expand(f),z),p).as_expr()
    x0=1-z;b0=(x0-1)*(x0-2)/2
    for j in range(1,5):
        ell=(-2*j-1)%h
        assert rem(z**(ell+2*j+1)-1)==0
        assert rem(z**ell*b0**j - z**((-1-2*j)%h)*b0**j)==0
print("both symbolic resonance identities and 12 exact cyclotomic freezes: PASS")
print("PASS (finite/symbolic diagnostic only)")


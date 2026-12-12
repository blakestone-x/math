"""Run with Python 3 + SymPy. Checks, not an asymptotic proof."""
from functools import lru_cache
from math import comb, factorial, prod
from fractions import Fraction as F
from itertools import combinations
import sympy as S

# First appearance ordering via canonical labels: a fresh symbol has multiplicity 1.
def T(m,k):
    @lru_cache(None)
    def rec(hist,last):
        used=sum((i+1)*x for i,x in enumerate(hist))
        if used==m*k: return 1
        ans=0
        for i in range(k):
            ways=(int(sum(hist)<m) if i==0 else hist[i-1]-int(i==last))
            if ways:
                h=list(hist)
                if i: h[i-1]-=1
                h[i]+=1
                ans+=ways*rec(tuple(h),0 if (used+1)%k==0 else i+1)
        return ans
    return rec((0,)*k,0)

a=[1,0,1,0,2,1,0,1,8,1,0,2,56,60,1,0,1,332,3201,544,1,0,2,2350,184740,307016,6040,1,0,1,16108,11375145,196389904,43200625,79008,1,0,2,114148,730983420,137409486772,368696849320,8403205056,1190672,1,0,1,817280]
b0=[1,8,56,332,2350,16108,114148,817280,5918424,43251920,318428920,2359455400,17577965926,131579085320,989014916960,7461197116280,56471149527616,428656384570808,3262347081071272,24887490475059512]
pairs=[(i,n+1-i) for n in range(1,11) for i in range(1,n+1)]
assert [T(i,j) for i,j in pairs[:len(a)]]==a
assert [T(3,k) for k in range(1,21)]==b0
print('Canonical count DP: A264945',len(a),'terms; A264946',len(b0),'terms')

m,z=S.symbols('m z')
a,b,c=(m-2)/m,1-6/m+6/m**2,(m-2)/m*(1-12/m+12/m**2)
f=1/(1+(m-1)*S.exp(-z))
for i,r in enumerate([a,b,c],2):
    assert S.cancel((f.diff(z,i)/f.diff(z)).subs(z,0)-r)==0
d=m-1
corr= -d**2/(m**2*a)+(a**3/8-a*b/4)*d*(d+2)/(m*a**2)+c*d**2/(8*m*a**2)-b**2*d*(m-2)/(12*m*a**3)
assert S.cancel(corr+d*(m**4+9*m**3-42*m**2+54*m-24)/(12*m**2*(m-2)**2))==0
assert corr.subs(m,3)==-S.Rational(14,9)
print('Derivative ratios and fixed-height coefficient:',S.factor(corr))
k=m
e=k-1
lam=e*(k-1)/k
H=(k-1)/k*(e*(e-1)/2-(k-2)/(k-1))/e
R=(k-2)*(k-3)/(k*(k-1))
path=lam*(H-1/k)+lam**2*(-2+4/k+R)/2
assert S.cancel(path+(k-1)*(k**3-k-2)/(2*k**3))==0
print('Path fixed-width coefficient:',S.factor(path))

# Independent check for any graph: enumerate canonical bad colorings of entire
# blocks, NOT edge subsets. Count assignments by the number of colors used.
# For t blocks, after multiplying by choose(m,t), numerator degrees kt and
# kt-1 determine exactly the two terms needed against denominator (mk)_(kt).
def falling(x,h): return prod(x-i for i in range(h))
def coeff(k,t,E):
    counts=[]
    totals=[0,0]
    target=(k-1)*t
    def go(seq):
        i=len(seq)
        if i==k*t:
            j=target-len(counts)
            assert j>=0
            if j<=1: totals[j]+=prod(falling(k,q) for q in counts)
            return
        if len(counts)+k*t-i < target-1: return
        for color in range(len(counts)+1):
            fresh=color==len(counts)
            if fresh: counts.append(0)
            if counts[color]<k:
                counts[color]+=1
                v=seq+[color]
                if len(v)%k or any(v[x-k]==v[y-k] for x,y in E): go(v)
                counts[color]-=1
            if fresh: counts.pop()
    go([])
    return F(totals[1],totals[0])-comb(target,2)-comb(t,2)+F(comb(k*t,2),k)
n=0
for k in range(2,5):
    edges=list(combinations(range(k),2))
    for mask in range(1,2**len(edges)):
        E={edge for i,edge in enumerate(edges) if (mask>>i)&1}
        e=len(E)
        w=sum(bool(set(p)&set(q)) for p,q in combinations(E,2))
        tri=sum(set(combinations(u,2))<=E for u in combinations(range(k),3))
        H=F(comb(e,2)*(k-1)-w-tri*(k-2),e*k)
        R=F((k-2)*(k-3),k*(k-1))
        for t in range(1,4):
            assert coeff(k,t,E)==F(t,k)-t*H+comb(t,2)*(-2+F(4,k)+R)
            n+=1
print('Exact 1/m terms via canonical bad-block colorings:',n,'checks, all nonempty labeled simple graphs on 2..4 sites, t=1..3')

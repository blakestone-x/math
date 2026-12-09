"""m=5, s=10 diameter matching -- at most three pair-factor types."""

from fractions import Fraction as Q
from itertools import combinations,product
from functools import lru_cache
from math import gcd
from collections import Counter

def norm(v):
    d=0
    for x in v:d=gcd(d,x)
    if not d:return tuple(v)
    if next(x for x in v if x)<0:d=-d
    return tuple(x//d for x in v)

def pvt(v):return next((i for i,a in enumerate(v[:-1]) if a),None)

def add(B,a):
    a=norm(a)
    for b in B:
        k=pvt(b)
        if a[k]:a=norm([b[k]*x-a[k]*y for x,y in zip(a,b)])
    k=pvt(a)
    if k is None:return None if a[-1] else B
    N=[norm([a[k]*x-b[k]*y for x,y in zip(b,a)]) if b[k] else b for b in B]
    return tuple(sorted([*N,a],key=pvt))

@lru_cache(maxsize=None)
def vertices(B,k):
    F=[(1,)+(0,)*k]
    for j in range(1,k):F.append(tuple(-int(i==j-1)+int(i==j) for i in range(k))+(0,))
    F.append((0,)*(k-1)+(2,1))
    ans=set()
    for C in combinations(F,k-len(B)):
        A=B
        for f in C:
            A=add(A,f)
            if A is None:break
        if A is None or len(A)!=k:continue
        v=tuple(Q(a[-1],a[j]) for j,a in enumerate(A))
        if 0<=v[0]<=v[-1]<=Q(1,2) and all(v[i]<=v[i+1] for i in range(k-1)):
            ans.add(v)
    return ans

@lru_cache(maxsize=None)
def feasible(B,k,open_final):
    V=vertices(B,k)
    if not V or not any(a[0]>0 for a in V):return False
    if any(not any(a[j]<a[j+1] for a in V) for j in range(k-1)):return False
    return not open_final or any(2*a[-1]<1 for a in V)

def run(k):
    enc=[(0,)+tuple(int(j==i) for j in range(k)) for i in range(k)]
    pos=enc+[(1,)+tuple(-i for i in x[1:]) for x in reversed(enc)]
    ans=set()
    for C in combinations(range(2*k),4):
        short=(k-1 in C and k in C)
        mask=sum(1<<m for m in {min(i,2*k-1-i) for i in C})
        states={((),mask)}
        for u,v in combinations(C,2):
            g=tuple(x-y for x,y in zip(pos[v],pos[u]))
            new=set()
            for B,M in states:
              for sign,l in product((1,-1),range(k)):
                a=tuple(g[j+1]-sign*int(j==l) for j in range(k))+((sign==-1)-g[0],)
                J=add(B,a)
                if J is not None and feasible(J,k,short):new.add((J,M|(1<<l)))
            states=new
        for B,M in states:
            if M!=(1<<k)-1:continue
            assert len(B)==k
            v=tuple(Q(a[-1],a[j]) for j,a in enumerate(B))
            pts=tuple(sum(x*y for x,y in zip(pos[j],(1,*v))) for j in C)
            S=[0,*pts]
            dset={min(b-a,1-(b-a)) for a,b in combinations(S,2)}
            assert len(S)==len(set(S))==5 and set(v)==dset
            ans.add((C,v))
    return ans

for k in (2,3):
    A=run(k); v=Counter(u for w,u in A)
    print("angular classes / feasible cells:",k,len(A))
    for w,n in sorted(v.items()):print(tuple(map(str,w)),n)
    if k==2:assert v=={(Q(1,5),Q(2,5)):1},v
    else:assert v=={(Q(1,6),Q(1,3),Q(1,2)):9,(Q(1,7),Q(2,7),Q(3,7)):15},v


import sympy as S
from itertools import combinations,product
from collections import Counter
X=S.symbols('x y z')
modes=[("P6",[0,1,2,3,4],6),("P7a",[0,1,2,3,4],7),
       ("P7b",[0,1,2,3,5],7),("P7c",[0,1,2,4,5],7)]
people=tuple(combinations(range(5),2))
def table(q,W):return {i:min(abs(W[i[0]]-W[i[1]]),q-abs(W[i[0]]-W[i[1]]))-1 for i in people}
patterns={name:table(q,W) for name,W,q in modes}
P5=table(5,list(range(5)))
ids=[ij for ij in people if P5[ij]==1]
for B in product((1,2),repeat=5):
    if len(set(B))!=2:continue
    patterns[('P5',B)]={**P5,**dict(zip(ids,B))}
def gram(T):
    def d(i,j):return X[T[tuple(sorted((i,j)))]] if i!=j else S.Integer(0)
    return S.Matrix([[d(0,i)+d(0,j)-d(i,j) for j in range(1,5)] for i in range(1,5)])
counts=Counter()
for name,T in patterns.items():
    G=gram(T)
    fs=[S.expand(G.extract(J,J).det()) for J in combinations(range(4),3)]
    for k,x in enumerate(X):
        B=S.groebner([f.subs(x,1) for f in fs],*[u for u in X if u!=x])
        # A pure power in each variable among leading monomials certifies
        # finite-dimensional quotient by the Groebner initial ideal.
        assert not B.contains(S.Integer(1)),(name,k)
        leading=[f.monoms()[0] for f in B.polys]
        assert any(i>0 and j==0 for i,j in leading),(name,k,B)
        assert any(j>0 and i==0 for i,j in leading),(name,k,B)
        counts['finite']+=1
assert len(patterns)==34 and counts['finite']==102
print("midpoint distance-color templates / finite normalized Gram charts:",len(patterns),counts['finite'])

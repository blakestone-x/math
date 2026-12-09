"Four pair-factor types: exact projection and midpoint shape refinement."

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
            ans.add((C,B))
    return ans



def affine(C,B):
    a=[(Q(r[-1],r[pvt(r)]),Q(-r[-2],r[pvt(r)])) for r in B]+[(Q(0),Q(1))]
    assert len(a)==4 and [pvt(r) for r in B]==[0,1,2]
    b=[(1-u,-v) for u,v in a[::-1]]
    return ((Q(0),Q(0)),)+tuple((a+b)[j] for j in C)
def plus(A,B):return (A[0]+B[0],A[1]+B[1])
def mult(k,A):return (k*A[0],k*A[1])
def normz(A):return (A[0]%1,A[1])
def AP(P):
    T=set(map(normz,P))
    for u,v in product(T,repeat=2):
        if u==v:continue
        t=plus(v,mult(-1,u))
        if T=={normz(plus(u,mult(k,t))) for k in range(5)}:return True
    return False
def C3(P):
    T=set(map(normz,P))
    for u in T:
        C={normz(plus(u,(Q(j,3),Q(0)))) for j in range(3)}
        if C<=T:
            a,b=T-C
            if normz(plus(a,mult(-1,b))) in ((Q(1,3),0),(Q(2,3),0)):return True
    return False


from hashlib import sha256
from json import dumps
A=run(4)
tab=Counter()
for c,B in A:
    if len(B)==4:
        v=tuple(Q(r[-1],r[j]) for j,r in enumerate(B))
        tab[("fixed",tuple(v))]+=1
    else:
        assert len(B)==3
        P=affine(c,B); a,b=AP(P),C3(P)
        assert a!=b,(c,B,P,a,b)
        tab[("five-AP" if a else "three-plus-two",)]+=1
assert tab=={("five-AP",):55,("three-plus-two",):10,
    ("fixed", (Q(1,8),Q(1,4),Q(3,8),Q(1,2))):41,
    ("fixed", (Q(1,9),Q(2,9),Q(1,3),Q(4,9))):45,
    ("fixed", (Q(1,10),Q(1,5),Q(3,10),Q(2,5))):5},tab
print("exact four-angle cells:",len(A))
print("four-angle cell digest:",sha256(dumps(sorted(A),separators=(",",":")).encode()).hexdigest())
print("rank-three distinct affine systems:",len({B for C,B in A if len(B)==3}))
print("five-AP / three-plus-two:",tab[("five-AP",)],tab[("three-plus-two",)])
print("rank-four cells with denominator 8 / 9 / 10:",41,45,5)
# Squared chords 2-u^j-u^-j have, after the common Phi_1 is removed,
# twice these exponent vectors on Phi_2, Phi_3, Phi_4. Thus all twelve
# oriented nontrivial ratios are distinct functions of u.
V=((0,0,0),(1,0,0),(0,1,0),(1,0,1))
ratios={tuple(x-y for x,y in zip(A,B)) for A in V for B in V if A!=B}
assert len(ratios)==12 and (0,0,0) not in ratios
print("distinct Laurent squared-chord ratio exponent profiles:",len(ratios))
def edgecolors(C,B,k):
    V=vertices(B,k)
    v=tuple(sum(t[j] for t in V)/len(V) for j in range(k))
    P=[*v,*[1-vv for vv in reversed(v)]]
    t=(Q(0),)+tuple(P[i] for i in C)
    assert len(set(t))==5
    return tuple(v.index(min(b-a,1-b+a)) for a,b in combinations(t,2))
@lru_cache(maxsize=None)
def parts(n,k):
    ans=[]
    def off(w,m=0):
        if len(w)==n:
            if m==k:ans.append(w)
            return
        for l in range(min(m+1,k)):off(w+(l,),max(m,l+1))
    off(())
    return ans
def splits(E,k):
    groups=[[i for i,j in enumerate(E) if j==l] for l in range(k)]
    for s in product(*(range(1,min(len(u),5-k)+1) for u in groups)):
        if sum(s)!=4:continue
        for P in product(*(parts(len(u),v) for u,v in zip(groups,s))):
            w=[-1]*10;a=0
            for g,j,sz in zip(groups,P,s):
                for p,t in zip(g,j):w[p]=a+t
                a+=sz
            yield tuple(w)
from itertools import permutations
pairs=tuple(combinations(range(5),2))
I={p:i for i,p in enumerate(pairs)}
P0=tuple(tuple(I[tuple(sorted((p[i],p[j])))] for i,j in pairs)
        for p in permutations(range(5)))
@lru_cache(maxsize=None)
def canon(w):
    def ren(v):
        a={}
        return tuple(a.setdefault(x,len(a)) for x in v)
    return min(ren(tuple(w[i] for i in p)) for p in P0)
Qm={}
origin={}
colored=Counter()
for k in (2,3,4):
    Ck=run(k)
    for C,B in Ck:
        w=edgecolors(C,B,k)
        d=k-len(B)
        colored[k,d]+=1
        for z in splits(w,k):
            u=canon(z)
            Qm[u]=max(Qm.get(u,-1),d)
            origin.setdefault((u,d),set()).add((k,C,B))
print("angular colored cells:",sorted(colored.items()))
print("canonical midpoint templates by angular dimension:",sorted(Counter(Qm.values()).items()))

import sympy as S
X=S.symbols("x y z w")
def gram(T):
    def d(i,j):return X[T[I[tuple(sorted((i,j)))]]] if i!=j else S.Integer(0)
    return S.Matrix([[d(0,i)+d(0,j)-d(i,j) for j in range(1,5)] for i in range(1,5)])
def dim(B):
    if B.contains(S.Integer(1)):return -1
    lead=[f.monoms()[0] for f in B.polys]
    for j in range(4):
      for C in combinations(range(3),j):
        if all(any(u[i] for i in C) for u in lead):return 3-j
    raise AssertionError(B)
Gcount=Counter(); J0=Counter();
for w,t in sorted(Qm.items()):
    G=gram(w)
    fs={S.expand(G.extract(A,B).det()) for A in combinations(range(4),3) for B in combinations(range(4),3)}
    ds=[]
    for i,a in enumerate(X):
        B=S.groebner([f.subs(a,1) for f in fs],*[u for u in X if u!=a],domain=S.QQ)
        d=dim(B);ds.append(d);Gcount[(t,d)]+=1

    J0[t,max(ds)]+=1
print("affine normalizations by angular and Gram dimension:",sorted(Gcount.items()))
print("midpoint templates by angular and max Gram dimension:",sorted(J0.items()))

assert colored=={(2,0):1,(3,0):24,(4,0):91,(4,1):65}
assert J0=={(0,0):23,(0,1):17,(1,1):2}
assert Gcount=={(0,0):100,(0,1):60,(1,1):8}

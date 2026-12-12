"""Eight-subset classification on Amit–Claude g7-v3 data. Python 3, SymPy 1.14."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import json

def load(name, digest):
    raw = Path(name+'.json').read_bytes().strip()+b'\n'
    assert sha256(raw).hexdigest() == digest
    return json.loads(raw)

from itertools import product
from math import floor,ceil
import sympy as sp

P=load("L9","178a911e9e6c6d8c8676cf7dadce14c7b32abdcf5a310baae656102b318160f4")["patterns"]
S=load("solutions9","0217a265a06c2a39d060db613671181ed2f93bf828277efe4052f43e511fb31a")["by_pattern"]
assert len(P)==len(S)==635
assert [i for i,r in enumerate(S) if r.get("flexible")]==[124,520]
V=range(9)
pairs=list(combinations(V,2))
@lru_cache(None)
def roots(f):
    t=sp.symbols('t')
    poly=sp.Poly(sum(sp.Rational(v)*t**i for i,v in enumerate(f)),t)
    return [(F(a),F(b)) for (a,b),k in poly.intervals(eps=sp.Rational(1,10**35))]
def plus(a,b):
    return (a[0]+b[0],a[1]+b[1])

def minus(a,b):
    return (a[0]-b[1],a[1]-b[0])

def times(a,b):
    cs = [x*y for x in a for y in b]
    return min(cs),max(cs)

def iv(c):
    return c,c

def bound(p,ab):
    r = iv(F(0))
    for c in reversed(p):
        r = plus(times(r,ab),iv(c))
    return r

def area_zero(x,y,z,f):
    # Test (x+y-z)^2 - 4xy modulo monic f.
    n = len(x)
    v = [a+b-c for a,b,c in zip(x,y,z)]
    r = [F(0)]*(2*n-1)
    for i in range(n):
        for j in range(n):
            r[i+j] += v[i]*v[j]-4*x[i]*y[j]
    for k in range(len(r)-1,n-1,-1):
        for j in range(n):
            r[k-n+j] -= r[k]*f[j]
    return not any(r[:n])


def poly_mul(p,q,f):
    n=len(f)-1
    r=[F(0)]*(2*n-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    for k in range(len(r)-1,n-1,-1):
        for j in range(n):
            r[k-n+j]-=r[k]*f[j]
    return r[:n]

def scale(k,p):return times(iv(k),p)
def haszero(p):return p[0]<=0<=p[1]

def extension_cap(D,d,c,W):
    # Two qualifying extensions share an old triple among any seven anchors.
    maxs=0
    for i,j,k in combinations(W[:7],3):
        surv=0
        A=D[i][j]; B=D[i][k]
        U=minus(plus(A,B),D[j][k])
        det=minus(scale(4,times(A,B)),times(U,U))
        assert det[0]>0
        old=[times(det,r) for r in d]
        top=max(old)
        existing={(c[i,x],c[j,x],c[k,x]) for x in V if x not in (i,j,k)}
        for I in product(range(6),repeat=3):
            if I in existing:continue
            R,Rj,Rk=[d[h] for h in I]
            p=minus(plus(A,R),Rj);q=minus(plus(B,R),Rk)
            M=minus(scale(2,times(B,p)),times(U,q))
            N=minus(scale(2,times(A,q)),times(U,p))
            if not haszero(minus(plus(times(M,p),times(N,q)),scale(2,times(R,det)))):continue
            new=[]
            for x in V:
                v=D[i][x]
                e=minus(plus(A,v),D[j][x])
                g=minus(plus(B,v),D[k][x])
                r=minus(times(plus(R,v),det),plus(times(M,e),times(N,g)))
                if any(haszero(minus(r,a)) for a in old):continue
                if r[1]<=top[0]:break
                new.append(r)
                if len(new)>2 or max(a for a,b in new)>min(b for a,b in new):break
            else:
                surv+=1
        maxs=max(maxs,surv)
    return maxs

def classify(pattern,f,L,ab):
    d=[bound(p,ab) for p in L]
    if any(b<=0 for a,b in d):return 'nonpositive'
    assert all(a>0 for a,b in d)
    d=[(floor(a*10**21),ceil(b*10**21)) for a,b in d]
    assert all(b<c or a>e for (a,b),(c,e) in combinations(d,2))
    c={(a,b):k for (a,b),k in zip(pairs,pattern)}
    c.update({(b,a):k for (a,b),k in zip(pairs,pattern)})
    D=[[iv(0) for _ in V] for _ in V]
    for (i,j),k in c.items():D[i][j]=d[k]
    bad=[{i,j,k} for i,j,k in combinations(V,3) if area_zero(L[c[i,j]],L[c[i,k]],L[c[j,k]],f)]
    def pair(i,j,k,l):return poly_mul(L[c[i,j]],L[c[k,l]],f)
    masks=[]
    for W in combinations(V,8):
        if any(a.issubset(W) for a in bad):continue
        u,v,w=W[:3]
        B=[tuple(minus(plus(D[u][i],D[u][j]),D[i][j]) for j in (v,w)) for i in V]
        def orient(i,j,k):
            a,b=B[i];x,y=B[j];p,q=B[k]
            l,h=minus(times(minus(x,a),minus(q,b)),times(minus(y,b),minus(p,a)))
            assert h<0 or l>0
            return 1 if l>0 else -1
        if sum(len({orient(i,j,k) for k in W if k not in (i,j)})==1 for i,j in combinations(W,2))!=8:continue
        if all(area_zero(pair(u,v,w,k),pair(u,w,v,k),pair(u,k,v,w),f) for k in W[3:]):
            masks.append((W,True))
        else:masks.append((W,False))
    if not masks:return 'no eight'
    if all(a for W,a in masks):return 'circular'
    assert len(d)==6
    n=extension_cap(D,d,c, next(W for W,b in masks if not b))
    assert n<=1
    return 'max one' if n else 'no assignment'
def flexible_124():
    # Generate every cyclic order (fix 0 first), pruning each prefix.
    from itertools import permutations
    palette=P[124]
    assert set(palette)==set(range(5))
    for ranks in permutations(range(5)):
        W=[[0]*9 for _ in V]
        for (i,j),c in zip(pairs,palette):
            W[i][j]=W[j][i]=ranks[c]
        def compatible(a,b,c,d):
            diag=sorted((W[a][c],W[b][d]))
            opposite=[sorted((W[a][b],W[c][d])),sorted((W[a][d],W[b][c]))]
            return all(diag[0]>u or diag[1]>v for u,v in opposite)
        def possible(prefix):
            if len(prefix)==8:return True
            for j in range(1,9):
                if j in prefix:continue
                if all(compatible(a,b,c,j) for a,b,c in combinations(prefix,3)):
                    if possible(prefix+[j]):return True
            return False
        assert not possible([0]) and not possible([1])
    print('flexible 124: all 120 rank orders excluded')

def flexible_520():
    colors=dict(zip(pairs,P[520]))
    for T in [(0,1,7),(2,4,6)]:
        assert {colors[e] for e in combinations(T,2)}=={0,1,2}
    x=sp.symbols('s')
    assert sp.expand((1+(x-1)**2/4-(x+1)**2/4)**2-(x-1)**2)==0
    print('flexible 520: disjoint collinear triples 0,1,7 and 2,4,6')

flexible_124()
flexible_520()

def independent_triples():
    def cross(p,q):
        i,j=p;k,l=q
        return i<k<j<l or k<i<l<j
    stats=Counter()
    edges=list(combinations(range(6),2))
    for mask in range(1<<15):
        graph=[p for j,p in enumerate(edges) if mask>>j&1]
        if any(not set(p)&set(q) and not cross(p,q) for p,q in combinations(graph,2)):continue
        ts=[T for T in combinations(range(6),3) if not any(a in T and b in T for a,b in graph)]
        n=len(set().union(*ts))
        stats[n]+=1
        assert n>=5
    print('independent triple union:',sorted(stats.items()))
independent_triples()

def check8():
    def cross(p,q):
        i,j=p;k,l=q
        return i<k<j<l or k<i<l<j
    E=list(combinations(range(8),2))
    stats=Counter()
    def visit(G,rem):
        T=[t for t in combinations(range(8),4) if all(i not in t or j not in t for i,j in G)]
        stats[len(set().union(*T))]+=1
        for k,p in enumerate(rem):
            visit(G+[p],[q for q in rem[k+1:] if set(p)&set(q) or cross(p,q)])
    visit([], E)
    assert min(stats)>=5
    print("independent quadruple union:",sorted(stats.items()))
check8()

counts=Counter()
for index,(pattern,entry) in enumerate(zip(P,S)):
    for row in entry.get('solutions',[]):
        if row['f'] is None:
            F0=(F(0),F(1))
            L=[(F(v),) for v in row['lengths']]
            boxes=[iv(F(0))]
        else:
            F0=tuple(map(F,row['f']))
            L=[tuple(map(F,v)) for v in row['lengths']]
            boxes=roots(F0)
        assert len(pattern)==36 and set(pattern)==set(range(len(L)))
        assert F0[-1]==1 and all(len(p)==len(F0)-1 for p in L)
        for ab in boxes:
            counts[classify(pattern,F0,L,ab)]+=1
assert sum(counts.values())-counts["nonpositive"]==811
print("root labels:",sorted(counts.items()))

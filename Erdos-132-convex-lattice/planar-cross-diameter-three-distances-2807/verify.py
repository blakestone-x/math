"""Bipartite three-distance bound with a cross diameter, 2807.

Adapted from 2785: no internal palette or field assumption.

See theorem.md for geometric coverage. Unknown algebraic cases are kept.
Python 3.10+, standard library only. No files or command-line arguments.
"""
if not __debug__:
    raise RuntimeError("enable assertions")

# I. Pick three noncollinear anchors and six distinct columns.
from itertools import combinations,permutations,product
from collections import Counter,defaultdict

R=list(product(range(3), repeat=3))
J=[tuple(R.index(tuple(r[i] for i in pi))for r in R)for pi in permutations(range(3))]
def valid(B):
    s=[0,0,0]
    for j in B:
        a,b,c=R[j]
        if a==b==c:
            if s[0]:return False
            s[0]=1
        mask=((a==2)<<2)|((b==2)<<1)|(c==2)
        if mask.bit_count()>=2:
            if s[1]&mask==mask or mask==7 and s[1]:return False
            s[1]|=mask
    for j in B:
        for m in (0,1):
            if all(x!=1-m for x in R[j]) and R.index(tuple(2+m-x for x in R[j]))in B:return False
    return all(len(set((R[j][i],R[j][k])for j in B))>=2 and not all(R[j][i]==R[j][k]for j in B)for i,k in combinations(range(3),2))
def reps():
    for B in combinations(range(27),6):
        if not valid(B):continue
        if any(tuple(sorted(p[j]for j in B))<B for p in J[1:]):continue
        yield B

# II. F(eta) = gamma: Cramer minors and two metric equations.
from math import gcd
from functools import lru_cache
from itertools import combinations
from functools import reduce
from math import comb
N=7  # width including right-hand side
# Substitute t=2^96; all decoded coefficient norms are <2^58.
lambdas=(0,1,2**96)
def row(j):
    x,y,z=[lambdas[t]for t in R[j]]
    x-=z;y-=z
    return (x*x,2*x*y,y*y,x,y,1,z)
M=[row(j)for j in range(27)]
orders={d:list(combinations(range(N),d))for d in range(1,7)}
nodes={d:[[(orders[d-1].index(c[:i]+c[i+1:]),j,(-1)**(d+i-1))for i,j in enumerate(c)]for c in orders[d]]for d in range(2,7)}
@lru_cache(None)
def wedge(B):
    if len(B)==1:return M[B[0]]
    z=wedge(B[:-1]);m=M[B[-1]]
    return tuple(sum(z[i]*m[j]*s for i,j,s in C)for C in nodes[len(B)])
base=2**96
def decode(n):
    ans=[]
    while n:
        n,r=divmod(n,base)
        if r>base//2:r-=base;n+=1
        assert abs(r)<2**85,r
        ans.append(r)
    return tuple(ans)
def primitive(p):
    if not p:return ()
    g=gcd(*p)
    if p[-1]<0:g=-g
    return tuple(x//g for x in p)
def pgcd(p,q):
    if len(p)<len(q):return pgcd(q,p)
    p=primitive(p);q=primitive(q)
    while q:
        if len(q)==1:return (1,)
        p=list(p)
        while len(p)>=len(q):
            s=p[-1];t=q[-1];p=[t*x for x in p]
            for i,x in enumerate(reversed(q)):p[-1-i]-=s*x
            while p and not p[-1]:p.pop()
        p,q=q,primitive(p)
    return p
def clean(p):
    if not p:return ()
    p=list(p)
    while p[0]==0:p.pop(0)
    while sum(p)==0:
        p.pop()
        for i in range(1,len(p)):p[i]+=p[i-1]
    return primitive(p)
pat=defaultdict(list)
stats=Counter()
for B in reps():
    C=wedge(B)
    if not any(C):
        pat[()].append(B);stats['allzero']+=1;continue
    d,z,y,x,w,v,u=C  # column omissions 6,5,...,0
    y,w,u=[-k for k in(y,w,u)]
    p,q=2*(w*x-v*y)+w*d,2*(u*y-v*x)+u*d
    if not d:g=reduce(pgcd,(decode(a)for a in C))
    else:g=pgcd(decode(p),decode(q))
    g=clean(g);stats[len(g)-1]+=1
    pat[g].append(B)

# III. Joint necessary t-polynomials for four-anchor patterns.
def live(g):
    if not g:return True
    # No positive root >1 when translation g(1+s) has one coefficient sign.
    return any(sum(comb(i,j)*g[i] for i in range(j,len(g)))<0 for j in range(len(g)))
def bases():
    for g,L in pat.items():
        if live(g):
            for B in L:yield B,g
B3=dict(bases())
ext=defaultdict(dict)
for B,g in B3.items():
    for p in set(J):
        ss=tuple(sorted(p[j] for j in B))
        C=tuple(zip(*(R[j]for j in ss)))
        x,y,z=C
        pairs=tuple(a*3+b for a,b in zip(x,y))
        slots=[tuple(i for i in range(6) if pairs[i]==r)for r in sorted(set(pairs))]
        for rec in product(*(permutations([z[i]for i in t])for t in slots)):
            key=tuple(d for r in rec for d in r)
            ext[pairs][key]=g
@lru_cache(None)
def extend(x,y):
    p=tuple(sorted(range(6),key=lambda i:(x[i],y[i])))
    pt=tuple(3*x[i]+y[i]for i in p)
    inv=tuple(p.index(i) for i in range(6))
    return {tuple(z[i]for i in inv):g for z,g in ext.get(pt,{}).items()}

# Fourth anchor: all triples noncollinear or a distinguished interior point.
def noDcycle(m):
    parent=list(range(10))
    def get(i):
        while parent[i]!=i:i=parent[i]
        return i
    for i,row in enumerate(m):
        for j,x in enumerate(row,4):
            if x!=2:continue
            a,b=get(i),get(j)
            if a==b:return False
            parent[a]=b
    return True
@lru_cache(None)
def gcds(a,b):
    return pgcd(a,b)
def prep():
    for B,g in B3.items():
        x,y,z=map(tuple,zip(*(R[t]for t in B)))
        a=extend(x,y);b=extend(x,z);c=extend(y,z)
        for pair in (None,0,1,2):
            A,B1,C,m=(x,y,z,(a,b,c)) if pair is None or pair==0 else (x,z,y,(b,a,c)) if pair==1 else (y,z,x,(c,a,b))
            d,e,f=m
            choices=(e.keys()&f.keys())
            if pair is None:choices&=d.keys()
            for t in choices:
                if pair is not None and any(t[i]>=max(A[i],B1[i])for i in range(6)): continue
                R4=(A,B1,C,t)
                if not noDcycle(R4):continue
                g4=reduce(gcds,[g,e[t],f[t]]+([d[t]]if pair is None else []))
                if not live(g4):continue
                yield R4,g4,pair is not None
def plane(m,g,col):
    a,b,c,d=([lambdas[i] for i in row] for row in m)
    x=[b[i]-a[i]-b[0]+a[0]for i in range(1,6)]
    z=[d[i]-a[i]-d[0]+a[0]for i in range(1,6)]
    if col:
        for i,j in combinations(range(5),2):
            g=clean(gcds(g,decode(x[i]*z[j]-x[j]*z[i])))
            if not live(g):return (1,)
    else:
        y=[c[i]-a[i]-c[0]+a[0]for i in range(1,6)]
        for i,j,k in combinations(range(5),3):
            g=clean(gcds(g,decode(z[k]*(x[i]*y[j]-x[j]*y[i])+z[i]*(x[j]*y[k]-x[k]*y[j])+z[j]*(x[k]*y[i]-x[i]*y[k]))))
            if not live(g):return (1,)
    return g
def canon(m,col):
    P=(m,(m[1],m[0],m[2],m[3]))if col else permutations(m)
    return min(tuple(sorted(zip(*p)))for p in P)
def all4():
    unique=set()
    for m,g,col in prep():
        g=plane(m,g,col)
        if live(g):
            code=canon(m,col)
            if (code,col)in unique:continue
            unique.add((code,col))
            yield tuple(zip(*code)),g,col


assert (sum(stats.values()),len(B3))==(24725,5103)
print("triple filter",sum(stats.values()),len(B3),flush=True)
L=list(all4())
assert len(L)==620
print("four-by-six roles",len(L),flush=True)

# IV. Extend by one column or row, checking every four-by-six restriction.
S=defaultdict(set)
for m,g,col in L:
    for p in permutations(m):
        S[tuple(sorted(zip(*p)))].add(g)
assert len(S)==12276
print("raw row/column dictionary",len(S),flush=True)
def canonical(m):
    return min(tuple(sorted(zip(*p))) for p in permutations(m))
def col6to7(S):
    parents=defaultdict(list)
    for s in S:parents[s[:5]].append(s)
    for s in S:
        for other in parents[s[:5]]:
            if s[-1]<other[-1]:
                v=s+(other[-1],)
                if all(v[:i]+v[i+1:]in S for i in range(5)):yield v
Z=set(canonical(zip(*q))for q in col6to7(S))
print("4x7",len(Z),flush=True)
def exp4to5(S):
    parents=defaultdict(set)
    for s in S:
        base=tuple(t[:3]for t in s)
        slots=[tuple(i for i in range(6) if base[i]==r)for r in sorted(set(base))]
        for rows in product(*(permutations([s[i][-1]for i in t])for t in slots)):
            d=tuple(x for g in rows for x in g)
            parents[base].add(d)

    for base,rows in parents.items():
        for r,s in combinations(rows,2):
            v=(*zip(*base),r,s)
            if all(tuple(sorted(zip(*(v[:i]+v[i+1:]))))in S for i in range(3)):yield v
W=set(canonical(p)for p in exp4to5(S))
print("5x6",len(W),flush=True)
assert (len(Z),len(W))==(91,26)


# V. Selected algebraic fibers: exact linear and quadratic systems.
from fractions import Fraction
from functools import total_ordering
from math import isqrt

@total_ordering
class K:
    p=2
    # a+b sqrt(p)
    __slots__=('a','b')
    def __init__(self,a,b=0):
        self.a,self.b=Fraction(a),Fraction(b)
    def __add__(x,y):
        if not isinstance(y,K):y=K(y)
        return K(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return K(-x.a,-x.b)
    def __sub__(x,y):return x+(-y)
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if not isinstance(y,K):y=K(y)
        return K(x.a*y.a+K.p*x.b*y.b,x.a*y.b+x.b*y.a)
    __rmul__=__mul__
    def __truediv__(x,y):
        if not isinstance(y,K):y=K(y)
        a,b=y.a,y.b
        d=a*a-K.p*b*b
        return x*K(a/d,-b/d)
    def __rtruediv__(x,y):return K(y)/x
    def __eq__(x,y):
        if not isinstance(y,K):y=K(y)
        return x.a==y.a and x.b==y.b
    def __lt__(x,y):
        z=x-y
        a,b=z.a,z.b
        if a>=0:return b<0 and a*a<K.p*b*b
        return b<=0 or a*a>K.p*b*b
    def __hash__(x):return hash((x.a,x.b))
    def __repr__(x):return f"<{x.a},{x.b}>"

# Return False on inconsistency, None if too many free variables.
def line(M,allowed):
    M=[list(r)for r in M]
    n=len(M[0])-1
    piv=[]
    for j in range(n):
        i=len(piv)
        v=next((k for k in range(i,len(M))if M[k][j]!=0),None)
        if v is None:continue
        M[i],M[v]=M[v],M[i]
        M[i]=[x/M[i][j]for x in M[i]]
        for k in range(len(M)):
            if i!=k and M[k][j]!=0:
                M[k]=[a-M[k][j]*b for a,b in zip(M[k],M[i])]
        piv.append(j)
    if any(r[-1]!=0 for r in M[len(piv):]):return False
    free=[j for j in range(n)if j not in piv]
    if len(free)>allowed:return None
    def gen(s):
        v=[s if isinstance(s,K) else K(s)]*n
        for i,j in enumerate(piv):
            v[j]=M[i][-1]-(M[i][free[0]]*s if free else 0)
        return v
    return gen,bool(free)

def test4(m,tv):
    # Given the ratio in Q[sqrt(2)] or Q[sqrt(5)].
    ls=(K(0),K(1),tv)
    T=[]
    for a,b,c,d in zip(*m):
        x,y,z,h=[ls[i]for i in(a,b,c,d)]
        T.append((x-z,y-z,z,h-z))
    if len({(x,y)for x,y,_,_ in T})<6:return 'duplicate'
    P=line([(x,y,K(1),h)for x,y,z,h in T],0)
    Q=line([(x*x,2*x*y,y*y,x,y,K(1),z)for x,y,z,h in T],1)
    if P is False or Q is False:return 'linear'
    if P is None or Q is None:return None
    A,B,C=P[0](0)
    gen,free=Q
    def eq(s):
        u,v,w,x,y,z=gen(s)
        return (2*(w*x-v*y)+w,
                2*(u*y-v*x)+u,
                4*C*(u*w-v*v)-(A*A-A)*w+2*A*B*v-(B*B-B)*u)
    roots=[K(0)]
    if free:
        polys=[]
        for h,y,z in zip(eq(0),eq(1),eq(-1)):
            b=(y-z)/2
            a=y-b-h
            if a!=0 or b!=0 or h!=0:polys.append((a,b,h))
        if not polys:return None
        a,b,h=polys[0]
        if a!=0:
            for A1,B1,C1 in polys[1:]:
                y,z=a*B1-A1*b,a*C1-A1*h
                if y!=0 or z!=0:
                    a,b,h=K(0),y,z
                    break
        if a==0:
            if b==0:return 'eq'
            roots=[-h/b]
        else:
            d=b*b-4*a*h
            if d<0:return 'imag'
            if d.b!=0:return None
            d=d.a
            s=Fraction(isqrt(d.numerator),isqrt(d.denominator))
            if s*s!=d:return None
            roots=[(-b+u)/(2*a)for u in (s,-s)]
    stop='eq'
    for h in roots:
        if any(v!=0 for v in eq(h)):continue
        u,v,w,x,y,z=gen(h)
        det=u*w-v*v
        if u<=0 or det<=0:stop='gram';continue
        M=-(w*x+u*y)/(8*det)-z
        if M<=0:stop='radius';continue
        S1=[(K(1),K(0)),(K(0),K(1)),(K(0),K(0)),(A,B)]
        S2=[(x,y)for x,y,z,h in T]
        vals=set()
        for p,S in enumerate([S1,S2]):
            for (a,b),(c,d)in combinations(S,2):
                i,j=a-c,b-d
                vals.add((w*i*i-2*v*i*j+u*j*j)/(4*det)if p==0 else u*i*i+2*v*i*j+w*j*j)
        if min(vals)<=0 or max(vals)>M+tv:stop='range';continue
        return None
    return stop


# For every ratio not handled explicitly, conservatively keep the pattern.
def reject(m,g):
    K.p=2
    if g in [(-1,-1,1),(1,-3,1)]:
        K.p=5
        roots=[K(Fraction(-g[1],2),Fraction(sgn,2))for sgn in (1,-1)]
    elif len(g)==2:roots=[K(Fraction(-g[0],g[1]))]
    elif g==(4,-4,1):roots=[K(2)]
    elif g==(6,-5,1):roots=[K(2),K(3)]
    elif g in [(-1,-2,1),(2,-4,1),(-2,0,1)]:
        roots=[K(-g[1]//2,sgn)for sgn in (1,-1)]
    else:return None
    for t0 in roots:
        if t0>1 and not test4(m,t0):return None
    return 'ok'


# VI. The entire restriction must fail, including every collinearity role.
groups=defaultdict(list)
for m,g,col in L:
    groups[canonical(m)].append((m,g))
@lru_cache(None)
def impossible(key, golden):
    assert key in groups
    return all((golden or g not in [(-1,-1,1),(1,-3,1)])and reject(m,g)
               for m,g in groups[key])
def tests(t):
    if len(t)==7:
        return [canonical(zip(*(t[:i]+t[i+1:]))) for i in range(7)]
    rows=tuple(zip(*t))
    return [canonical(rows[:i]+rows[i+1:])for i in range(5)]
for C in Z,W:
    before=0
    for t0 in sorted(C):
        restrictions=tests(t0)
        before+=not any(impossible(k,False)for k in restrictions)
        assert any(impossible(k,True)for k in restrictions)
    print("extensions / undecided without golden ratios / remaining",len(C),before,0)

# Two tight examples. For 4+6, (x,y) denotes (sqrt(3)*x, y).
A=[(0,0),(0,6),(-2,6),(2,6)]
B=list(product((-1,1),(1,5,7)))
def norm(a,b):
    return 3*(a[0]-b[0])**2+(a[1]-b[1])**2
assert {norm(x,y)for x in A for y in B}=={4,28,52}
assert max(norm(x,y)for side in (A,B)for x,y in combinations(side,2))==48
def steps(m,offset):
    return {min(j,2*m-j)for i in range(m)for h in range(m)
            for j in [(2*h-2*i+offset)%(2*m)]}
assert steps(5,1)=={1,3,5} and steps(5,0)=={0,2,4}
print("tight 4+6 and 5+5: PASS")

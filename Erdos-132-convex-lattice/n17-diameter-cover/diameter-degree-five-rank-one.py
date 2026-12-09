from itertools import combinations
from functools import lru_cache
from sympy import ZZ, Poly, Symbol, Rational
from sympy.polys.factortools import dup_zz_factor,dup_zz_cyclotomic_poly
from sympy.polys.densearith import dup_mul,dup_rem,dup_quo
from sympy.polys.euclidtools import dup_gcd

# Laurent polynomials as dictionaries of integer coefficients.
def es(*A):
    r={}
    for a in A:
        for k,x in a.items():r[k]=r.get(k,0)+x
    return {k:x for k,x in r.items() if x}
def ez(n):return {} if n==0 else {0:n}
def esc(a,f):return {k:v*f for k,v in a.items() if v*f}
def em(a,b):
    r={}
    for i,x in a.items():
        for j,y in b.items():r[i+j]=r.get(i+j,0)+x*y
    return {k:x for k,x in r.items() if x}
def dense(a):return [] if not a else [a.get(k,0) for k in range(min(a),max(a)+1)]
@lru_cache(maxsize=None)
def small_orders(n):
    out=set()
    for i in range(1,6*n+1):
        f=dup_zz_cyclotomic_poly(i,ZZ)
        assert not dup_rem([1]+[0]*(i-1)+[-1],f,ZZ)
        out.add(tuple(f))
    return out

def shift(p,n):return {i+n:a for i,a in p.items()}
def cut(A,F):
    F=list(reversed(dense(F)))
    if not F:return [1]
    while len(A)>1:
        G=dup_gcd(A,F,ZZ)
        if len(G)<=1:return A
        A=dup_quo(A,G,ZZ)
    return A
def univariate(A):return list(reversed(dense(A)))
def recon(idx,vals):
    i,j,k=idx
    aj=es(ez(0),{j:1},{i:-1});bj=es({-j:1},{-i:-1})
    ak=es({k:1},{i:-1});bk=es({-k:1},{-i:-1})
    da=es(vals[0],esc(vals[1],-1));db=es(vals[0],esc(vals[2],-1))
    D=es(em(bj,ak),esc(em(aj,bk),-1))
    U=es(em(da,ak),esc(em(aj,db),-1))
    V=es(em(bj,db),esc(em(da,bk),-1))
    R=es(em(es(vals[0],ez(-1)),D),shift(U,-i),shift(V,i))
    N=es(em(U,V),esc(em(R,D),-1))
    circle=es(em(U,V),esc(em(D,D),-1))
    return D,U,V,N,circle
def extra(idx,D,U,V,squarebase,other):
    i,k=idx
    return es(em(es(squarebase,esc(other,-1)),D),
       esc(em(es({-k:1},{-i:-1}),U),-1),
       esc(em(es({k:1},{i:-1}),V),-1))
def exact_after_filters(p,n):
    c,FF=dup_zz_factor(p,ZZ)
    rec=[c];good=[1];bad=small_orders(n)
    for f,j in FF:
        for _ in range(j):
            rec=dup_mul(rec,f,ZZ)
            if tuple(f) not in bad:good=dup_mul(good,f,ZZ)
    assert rec==p
    return good

from sympy import Poly, Symbol, Rational
from sympy.polys.euclidtools import dup_gcd
from collections import Counter
x=Symbol("x")
@lru_cache(maxsize=None)
def stripArc(f,n):
    f=list(f)
    if f==f[::-1]:
        if len(f)%2==0:return False
        d=(len(f)-1)//2
        if d==0:return True
        u,z0=2,x
        E=f[d]+f[d-1]*z0
        for k in range(2,d+1):
            u,z0=z0,(x*z0-u).expand()
            E+=f[d-k]*z0
        return Poly(E,x).count_roots(Rational(2)-Rational(10,9*n*n),2)==0
    # A nonzero unit-circle root is also a root of the reversed polynomial.
    return len(dup_gcd(f,f[::-1],ZZ))==1


from collections import Counter
from itertools import product
from math import gcd
from functools import reduce
from sympy import QQ, CRootOf

SPECIAL=(1,2,1,-2,-3,-2,1,2,1)
EXPECTED=((0,2,3,4,6),True,(0,3,4,6),(0,3,2,1),SPECIAL)
def collision_rank(B):
    mod=1009
    root=[[int(j==i-1) for j in range(4)] for i in range(5)]
    old={};A=[]
    for i,j in combinations(range(5),2):
        d=B[j]-B[i];v=[y-x for x,y in zip(root[i],root[j])]
        if d in old:A.append([(x-y)%mod for x,y in zip(v,old[d])])
        else:old[d]=v
    h=0
    for j in range(4):
        k=next((k for k in range(h,len(A)) if A[k][j]),None)
        if k is None:continue
        A[h],A[k]=A[k],A[h]
        for k in range(h+1,len(A)):
            u=A[k][j];v=A[h][j]
            if u:A[k]=[(v*x-u*y)%mod for x,y in zip(A[k],A[h])]
        h+=1
    return h

def profiles(B,seen):
    n=len(B)
    if n==5:
        if reduce(gcd,B)==1 and B<=tuple(B[-1]-x for x in reversed(B)) and collision_rank(B)==3:
            yield len(seen),B
        return
    for x in range(B[-1]+1,11+n):
        V=seen|{x-y for y in B}
        if len(V)<=7:yield from profiles(B+(x,),V)

def checked_factors(P,n):
    if not P:raise AssertionError('identical univariate condition')
    if len(P)<=1:return []
    c,F=dup_zz_factor(P,ZZ);T=[c]
    for f,k in F:
        for i in range(k):T=dup_mul(T,f,ZZ)
    assert T==P
    bad=small_orders(n)
    return [tuple(f) for f,k in F if tuple(f) not in bad and not stripArc(tuple(f),n)]

def witnesses(B,contact,k,labels):
    for idx in combinations(B[1:] if contact else B,k):
        for v in combinations(range(1,len(labels)),k):
            ids=tuple(reversed(v))
            if contact:idx0=(0,)+idx; ids=(0,)+ids
            else:idx0=idx
            yield idx0,ids,[labels[t] for t in ids]

def run(B,contact,d):
    n=max(B);steps=sorted({j-i for i,j in combinations(B,2)})
    labels=[ez(1)]+[{0:2,j:-1,-j:-1} for j in steps]
    unknown=7-d
    extra_trials=0;survive=[]
    for ir,ids,v in witnesses(B,contact,(3 if contact else 4) if d==5 else (4 if contact else 5)-unknown,labels):
        extra_trials+=1
        D,U,V,N,C=recon(ir[:3],v[:3])
        if not C:continue
        FF=[N]+[extra((ir[0],j),D,U,V,v[0],k) for j,k in zip(ir[3:],v[3:])]
        G=[]
        for p in FF:
            if p:G=dup_gcd(G,univariate(p),ZZ)
        if not G:raise AssertionError(('identity',B,ir,ids))
        G=cut(G,C)
        for f in checked_factors(G,n):survive.append((B,contact,ir,ids,f))
    radial_trials=0
    if d==5:
        for ir,ids,v in witnesses(B,contact,2 if contact else 3,labels):
            radial_trials+=1
            D,U,V,N,C=recon(ir,v)
            if not C:continue
            R2=em(U,V)
            AA=[es(R2,esc(em(w,em(D,D)),-1)) for w in labels[1:]]
            AA += [es(D,esc(shift(U,-k),-1),esc(shift(V,k),-1)) for k in B if k not in ir]
            for H in AA:
                G=dup_gcd(univariate(N),univariate(H),ZZ)
                assert G
                G=cut(G,C)
                for f in checked_factors(G,n):survive.append((B,contact,ir,ids,f))
    print(','.join(map(str,B)), 'contact' if contact else 'crossing',extra_trials,radial_trials,len(survive),flush=True)
    return survive

def special():
    t=Symbol('t')
    K=QQ.algebraic_field(CRootOf(Poly.from_list(SPECIAL,t),0));w=K.unit
    a=[w**j for j in (0,2,3,4,6)]+[K.zero]
    b=[w**(-j) for j in (0,2,3,4,6)]+[K.zero]
    D=[K.one]+[2-w**j-w**(-j) for j in (1,2,3,4,6)]
    def sol(n,i,j,c,d):
        A,B=a[i]-a[n],b[i]-b[n]
        U,V=a[j]-a[n],b[j]-b[n]
        det=B*U-A*V
        return (c*U-A*d)/det,(B*d-c*V)/det
    def dist(p,q,x,y):return (p-x)*(q-y)
    p,q=sol(0,2,3,K.one-D[3],K.one-D[2])
    V=[dist(p,q,x,y) for x,y in zip(a,b)]
    assert V[0]==D[0] and V[4]==D[1]
    W=set(V+D)
    assert len(W)==8 and len(set(D))==6
    S=list(W);keep=set()
    for x,y,z in product(S,repeat=3):
        X,Y=sol(0,1,2,x-y,x-z)
        if dist(X,Y,a[0],b[0])!=x:continue
        if any(r and r not in W for r in (dist(X,Y,h,k) for h,k in zip(a+[p],b+[q]))):continue
        keep.add((X,Y))
    assert len(keep)+3<17
    print('special',len(S)**3,len(keep),len(keep)+3,flush=True)

surv=[]
L=list(profiles((0,),set()))
assert Counter(d for d,B in L)=={4:1,5:3,6:3,7:4}
for d,B in L:
    if d==4:
        assert B==(0,1,2,3,4)
        continue
    for contact in (True,False):surv.extend(run(B,contact,d))
assert surv==[EXPECTED]
special()

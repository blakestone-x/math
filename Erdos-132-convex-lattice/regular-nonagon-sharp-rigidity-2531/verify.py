"""Exact regular-nonagon test. Python 3.10+; no third-party libraries."""
from itertools import product,combinations,permutations
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
def cubic():
    # Arithmetic in Q[theta]/f (f monic, ascending coefficients).
    f=(1,-3,0,1)
    n=len(f)-1
    assert f[n]==1 and n
    class K(tuple):
        def __new__(cls,co):
            return super().__new__(cls,(co,) + (F(0),)*(n-1) if isinstance(co,(int,F)) else co)
        def __add__(x,y):
            if not isinstance(y,K):y=K(F(y))
            return K(a+b for a,b in zip(x,y))
        __radd__=__add__
        def __neg__(x):return K(-a for a in x)
        def __sub__(x,y):return x+-y
        def __rsub__(x,y):return -x+y
        def __mul__(x,y):
            if not isinstance(y,K):return K(a*y for a in x)
            return mul(x,y)
        __rmul__=__mul__
        def __truediv__(x,y):
            return x*inverse(y) if isinstance(y,K) else x*F(1,y)
    @lru_cache(None)
    def mul(x,y):
        z=[F(0)]*(2*n-1)
        for i,u in enumerate(x):
            if u:
                for j,v in enumerate(y):
                    if v:z[i+j]+=u*v
        for i in range(2*n-2,n-1,-1):
            if z[i]:
                for j,c in enumerate(f[:-1]):z[i+j-n]-=z[i]*c
        return K(z[:n])
    @lru_cache(None)
    def inverse(x):
        M=[list(r) for r in zip(*[x*K(F(i==j) for j in range(n)) for i in range(n)],K(F(1)))]
        for i in range(n):
            j=next(j for j in range(i,n) if M[j][i])
            M[i],M[j]=M[j],M[i]
            M[i]=[t/M[i][i] for t in M[i]]
            for j in range(n):
                if i!=j:M[j]=[t-M[j][i]*r for t,r in zip(M[j],M[i])]
        val=K(row[-1] for row in M)
        assert val*x==K(1)
        return val
    return K((F(0),F(1),F(0))),K(F(1)),K(F(0))

def nonagon():
    t,one,zero=cubic()
    X=[(one,zero),(zero,one)]
    for _ in range(9):X.append(tuple(t*x-y for x,y in zip(X[-1],X[-2])))
    assert X[9:]==X[:2]
    X=X[:9]
    def dot(A,B):return 2*(A[0]*B[0]+A[1]*B[1])+t*(A[0]*B[1]+A[1]*B[0])
    def dist(A,B):
        U=(A[0]-B[0],A[1]-B[1]);return dot(U,U)/2
    C=[dot(X[0],X[i]) for i in range(5)]
    O=[2-z for z in C[1:]]
    assert set(O)=={dist(x,y) for x,y in combinations(X,2)} and len(set(O))==4
    off=[]
    for i,j in permutations(range(1,9),2):
        rows=[]
        for k,r in [(i,O[1]),(j,O[2])]:
            vec=tuple(x-y for x,y in zip(X[k],X[0]))
            rows.append((dot(vec,X[0]),dot(vec,X[1]),O[0]-r))
        (a,b,c),(u,v,w)=rows
        det=a*v-b*u;Z=((c*v-b*w)/det,(a*w-c*u)/det)
        if dist(Z,X[0])==O[0] and len({dist(Z,Y) for Y in X})==9 and set(O)<={dist(Z,Y) for Y in X}:off.append((i,j,Z))
    assert off==[]
    print("Off-axis placements: 0 from 56 tests")
    for i,j,k in combinations(range(5),3):
        for a,b,c in permutations(range(5),3):
            if (a,b,c)==(i,j,k):continue
            assert (C[i]-C[j])*(C[a]-C[c])!=(C[i]-C[k])*(C[a]-C[b])
    def labels(s):return {1+s*s-s*c for c in C}
    def new(s):return labels(s)-set(O)
    def chosen(l):
        for c,e in combinations(C,2):
            for x,y in permutations(l,2):
                s=(y-x)/(c-e)
                if s==one or s==zero:continue
                if 1+s*s-s*c==x:yield s
    twos=set(chosen(O))

    assert twos=={-C[1],-C[2],-C[4]} and all(len(new(s))==3 for s in twos)
    print("Nonidentical affine triple matches: 0 from 590 tests")
    print("Two or more old contacts: precisely -C1, -C2, -C4 (two each)")
    def pt(s,i):return tuple(s*x for x in X[i])
    orig=(zero,zero)
    for s in sorted(twos):
        assert not {v for v in chosen(new(s)) if len(new(v)|new(s))<=5 and len(new(v))==4}
        Z=[(pt(z,i),new(z)) for z in sorted(twos) for i in range(9) if (z,i)!=(s,0)]
        a=pt(s,0)
        D={(i,j):{dist(b,c)}-set(O) for i,(b,_) in enumerate(Z) for j,(c,_) in enumerate(Z[:i])}
        D.update({(i,-1):{dist(a,b)}-set(O) for i,(b,_) in enumerate(Z)})
        out=Counter();center=Counter()
        def rec(V,R,start):
            out[len(V)]+=1
            if len(set(O)|R|{one,s*s}|{dist(orig,Z[j][0]) for j in V[1:]})<=9:
                center[len(V)]+=1
            for i in range(start,len(Z)):
                R1=R|Z[i][1]
                for j in V:R1|=D[i,j]
                if len(R1)<=5:rec(V+[i],R1,i+1)
        rec([-1],new(s),0)
        assert out=={1:1,2:16,3:37,4:12} and center=={1:1,2:2}
    print("At any pinned two-contact radius:",sorted(out.items()),"with center:",sorted(center.items()))
    A=O+[one]
    cand=set(chosen(A))|{one/c for c in C}|{(1+v-a)/c for v,a,c in product(A,A,C)}
    good={s for s in cand-{one,zero} if len(new(s))>=4 and len(set(A)|labels(s)|{s*s})<=9}
    assert good=={-one}
    print("Center and <=1 old: only signed radius -1")
    assert len({r/k for r,k in permutations(O,2)})==12
    for r,k in product(O,repeat=2):
        sq=r/k
        for old in O:
            for c in C:
                s=(1+sq-old)/c
                if s==one or s==zero or s*s!=sq:continue
                assert len(set(O)|labels(s)|{sq*t for t in O})>9
    print("Nonidentity old ratios: 12; one-hit union tests: 0 survivors")
    Y=X+[pt(-t,j) for j in range(4)]
    c=Counter(dist(a,b) for a,b in combinations(Y,2))
    assert len(c)==9 and zero not in c and t*t!=one
    print("Order-13 example: 9 labels, multiplicities",sorted(c.values()))
nonagon()

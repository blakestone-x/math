"""Exact rational checks for confocal simplex comparisons; Python 3.9+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product

totals=Counter()


def V(x):
    return tuple(map(F,x))


def add(x,y):
    return tuple(a+b for a,b in zip(x,y))


def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))


def scale(x,k):
    return tuple(a*k for a in x)


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def sq(x):
    return dot(x,x)


def unit(d,i):
    return tuple(F(i==j) for j in range(d))


def diag(D):
    return tuple(scale(unit(len(D),i),F(a)) for i,a in enumerate(D))


def tr(A):
    return tuple(zip(*A))


def mv(A,x):
    return tuple(dot(r,x) for r in A)


def mul(A,B):
    C=tr(B)
    return tuple(mv(C,r) for r in A)


def diff(A,B):
    return tuple(sub(r,s) for r,s in zip(A,B))


def det(A):
    if not A:
        return F(1)
    return sum((-1)**j*a*det(tuple(r[:j]+r[j+1:] for r in A[1:]))
               for j,a in enumerate(A[0]) if a)


def inv(A):
    d=len(A)
    B=[list(V(r)+unit(d,i)) for i,r in enumerate(A)]
    for j in range(d):
        p=next(i for i in range(j,d) if B[i][j])
        B[p],B[j]=B[j],B[p]
        B[j]=list(scale(B[j],1/B[j][j]))
        for i in range(d):
            if i!=j and B[i][j]:
                B[i]=list(sub(B[i],scale(B[j],B[i][j])))
    return tuple(tuple(r[d:]) for r in B)


def matrix(D,b,c):
    return tuple(r+(-v,) for r,v in zip(D,b))+(scale(b,-1)+(c,),)


def value(H,x):
    p=x+(F(1),)
    return dot(p,mv(H,p))


def dual(D,b,c,t):
    M=diff(diag([1]*len(D)),tuple(scale(r,t) for r in D))
    N=inv(M)
    return matrix(mul(D,N),mv(N,b),c+t*dot(b,mv(N,b))),M


def construct(L,b,seed):
    d=len(L)
    M=mul(tr(L),L)
    D=diff(diag([1]*d),M)
    N=inv(M)
    c=sq(seed)-dot(sub(seed,b),mv(N,sub(seed,b)))
    H=matrix(D,b,c)
    assert det(H)
    dual1,Q=dual(D,b,c,F(1))
    assert Q==M and value(dual1,seed)==0
    # Intersect rational lines through the seed with the dual quadric.
    anchors={seed}
    for direction in product([-1,0,1],repeat=d):
        u=V(direction)
        a=dot(u,mv(mul(D,N),u))
        if a:
            linear=value(dual1,add(seed,u))-a
            p=add(seed,scale(u,-linear/a))
            assert value(dual1,p)==0
            anchors.add(p)
    P=sorted(anchors)
    assert any(det(tuple(sub(p,seed) for p in Q)) for Q in
               permutations([p for p in P if p!=seed],d))
    for t in [F(j,8) for j in range(9)]:
        K,R=dual(D,b,c,t)
        assert det(K)*det(R)==det(H)
        for p in P:
            g=sub(mv(D,p),b)
            q=mv(inv(R),g)
            assert value(K,p)==value(H,p)+t*dot(g,q)
            assert value(K,p)==(t-1)*dot(q,mv(N,g))
            assert t==1 or value(K,p)<0
            totals['dual parameters']+=1
    for p in P:
        q=mv(inv(tr(L)),sub(p,b))
        for z in product([-1,0,1],repeat=d):
            x=V(z)
            assert sq(sub(x,p))-sq(sub(mv(L,x),q))==value(H,x)
            totals['cross-distance identities']+=1
    totals['dimensions '+str(d)]+=1
    if not det(D):
        totals['singular quadratic parts']+=1


def shape(P):
    return tuple(sq(sub(P[i],P[j])) for i,j in ((0,1),(1,2),(2,0)))


def offsets(P):
    return tuple(sub(p,P[0]) for p in P[1:])


def heights(P):
    return tuple(sq(p)-sq(P[0]) for p in P[1:])


def all_triangles():
    sites=list(map(V,[(0,0),(1,0),(2,0),(0,1),(1,1),(0,2)]))
    placements=[P for P in permutations(sites,3) if det(offsets(P))]
    shapes={shape(P):P for P in placements}
    weights=Counter()
    lifts=defaultdict(set)
    I=diag([1,1])
    for sp,Q in shapes.items():
        N=inv(offsets(Q))
        for P in placements:
            if sp==shape(P):
                continue
            L=mul(N,offsets(P))
            t=scale(mv(N,sub(heights(Q),heights(P))),F(1,2))
            D=diff(I,mul(tr(L),L))
            b=sub(P[0],mv(tr(L),sub(Q[0],t)))
            c=sq(P[0])-sq(sub(Q[0],t))
            H=matrix(D,b,c)
            if not det(H):
                totals['degenerate comparisons excluded']+=1
                continue
            k=next(x for r in H for x in r if x)
            key=tuple(x/k for r in H for x in r)
            K,M=dual(D,b,c,F(1))
            for j,p in enumerate(P):
                assert value(K,p)==0
                assert mv(tr(L),sub(Q[j],t))==sub(p,b)
                lifts[key,p].add(k)
            weights[key]+=1
            totals['finite comparisons']+=1
    assert all(len(v)==1 for v in lifts.values())
    assert max(weights.values())<=len(sites)*(len(sites)-1)*(len(sites)-2)
    totals['projective comparison equations']=len(weights)
    totals['anchor parameter fibers']=len(lifts)
    totals['largest finite weight']=max(weights.values())
    assert any(w>1 for w in weights.values())


def main():
    assert __debug__
    for d in (2,3,4):
        seed=unit(d,0)
        b=V([0]*d)
        construct(diag([2]*d),b,seed)
        construct(diag([2]+[F(1,2)]*(d-1)),b,seed)
        construct(diag([2]*(d-1)+[1]),unit(d,d-1),seed)
    construct((V([2,1]),V([1,2])),V([1,0]),V([0,1]))
    construct((V([1,1]),V([0,2])),V([1,0]),V([1,1]))
    all_triangles()
    for key,value in sorted(totals.items()):
        print(key,value)


if __name__=='__main__':
    main()

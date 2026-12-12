"""Finite-field specialization for fixed-angle seven-neighbor arcs."""
from itertools import combinations,product
from math import isqrt
from ast import literal_eval

def check_case(N,p,S,K,force_radius=False,ap7_boundary=False):
    assert all(p%d for d in range(2,isqrt(p)+1))
    w=next(w for w in range(2,p) if pow(w,N,p)==1 and len({pow(w,k,p) for k in range(N)})==N)
    V=[(pow(w,k,p),pow(w,-k,p))for k in range(N)]
    P=[V[k] for k in S]; C0=(0,0)
    def d(X,Y):return (X[0]-Y[0])*(X[1]-Y[1])%p
    full={d(V[0],v) for v in V};assert len(full)==1+N//2
    D={d(x,y) for x,y in combinations(P,2)}
    assert len(D)==K and 0 not in D
    if force_radius:D.add(1)
    assert 1 in D and len(D)==K+int(force_radius)
    b=8-len(D)
    def solve(offered,anchors,palette,budget):
        out=set(); trials=0
        for (a,b),(c,e),(f,g) in anchors:
            A,B,C,E=b-e,a-c,b-g,a-f
            det=(A*E-B*C)%p;assert det
            iv=pow(det,-1,p)
            for t,u,v in product(palette,repeat=3):
                trials+=1
                q=(iv*(E*(u-t)-B*(v-t))%p,iv*(A*(v-t)-C*(u-t))%p)
                if len({d(q,y) for y in offered}-palette)<=budget:out.add(q)
        return out,trials
    out,trials=solve(P,combinations(P[:2*b+3],3),D,b)
    exceptional=out.difference(V+[C0]);extend=0
    if ap7_boundary:
        assert exceptional=={(811,650),(69,416)} and w==41
        for q in sorted(exceptional):
            palette=D|{d(q,y) for y in P}
            assert len(palette)==8 and 0 not in palette and d(q,C0) not in palette
            # If q comes from a real candidate B, these are eight distinct
            # reduced actual non-diameter distances, hence the full palette.
            added,n=solve(P+[C0,q],[tuple(P[:3])],palette,0)
            assert not added,(q,added)
            extend+=n
    else:assert not exceptional,(N,S,exceptional)
    print('PASS',N,p,tuple(S),'initial triples',trials,'off-circle survivors',len(exceptional),'second-saturation trials',extend)

for line in open('classification.out').read().splitlines()[2:]:
    K=int(line[0]); S=literal_eval(line[2:]);N=6*S[-1]
    p=1009 if N==36 else next(1+N*j for j in range(2,100) if all((1+N*j)%d for d in range(2,isqrt(1+N*j)+1)))
    check_case(N,p,S,K,ap7_boundary=N==36)
for S in [(0,1,2,3,4,5,7),(0,1,2,3,4,6,7),(0,1,2,3,5,6,7)]:
    check_case(48,1009,S,7,force_radius=True)

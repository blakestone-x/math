"""Finite specialization for the eight-anchor fixed-grid cases."""
from itertools import combinations,product
from math import isqrt

def sieve(N,p,indices,budget,allowed):
    assert all(p%d for d in range(2,isqrt(p)+1))
    w=next(w for w in range(2,p) if pow(w,N,p)==1 and len({pow(w,k,p) for k in range(N)})==N)
    V=[(pow(w,k,p),pow(w,-k,p))for k in range(N)]
    P=[V[k] for k in indices]
    def d(X,Y):return (X[0]-Y[0])*(X[1]-Y[1])%p
    full={d(V[0],v) for v in V}
    assert len(full)==1+N//2
    D={d(x,y) for x,y in combinations(P,2)}
    assert len(D)==8-budget and 0 not in D and 1 in D
    out=set();trials=0
    for (a,b),(c,e),(f,g) in combinations(P[:(5 if budget else 3)],3):
        A,B,C,E=b-e,a-c,b-g,a-f
        det=(A*E-B*C)%p;assert det
        iv=pow(det,-1,p)
        for t,u,v in product(D,repeat=3):
            trials+=1
            q=(iv*(E*(u-t)-B*(v-t))%p,iv*(A*(v-t)-C*(u-t))%p)
            if len({d(q,y) for y in P}-D)<=budget:out.add(q)
    assert out=={(0,0)}|{V[k] for k in allowed},(N,indices,out)
    # Distinct reduced full-grid chords and zero lift every admissible old triple.
    # The center has actual distance one to all anchors, and radius one is old.
    print('PASS',N,p,'anchors',indices,'assignments',trials,'center or unit-grid indices',allowed)

for j in range(1,8):
    sieve(48,1009,[k for k in range(9) if k!=j],0,[j])
sieve(54,109,[0,2,3,4,5,6,7,9],0,[])
sieve(42,1009,list(range(8)),1,list(range(9))+[41])

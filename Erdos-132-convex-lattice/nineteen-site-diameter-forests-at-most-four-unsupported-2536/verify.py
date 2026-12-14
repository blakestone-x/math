"""Small audit of the boundary profiles and all mask readings."""
from itertools import combinations
def forests(total,lo=2):
    if total==0:yield ()
    for a in range(lo,total+1):
        for tail in forests(total-a,a):yield (a,)+tail

def profiles():
    for nu in range(2,8):
        if min(28-2*nu,14+2*nu)<20:continue
        for T in range(2,15):
            for paths in forests(T):
                k=sum(x>=3 for x in paths)
                if sum(x//2 for x in paths)>nu:continue
                for u in range(15-T):
                    if T+u<2*nu:continue
                    f=14-T-u
                    for q in range(8):
                        for rho in range(15):
                            if min(T,f)-u-k-q-rho>=6:
                                yield nu,paths,u,q,rho
P=list(profiles())
assert set(P)=={(3,(2,2,2),0,0,0),(3,(2,2,3),0,0,0),(3,(2,5),0,0,0),
                (3,(7,),0,0,0),(4,(2,2,2,2),0,0,0)}
print("profiles",sorted(P))

def e(i,j):return tuple(sorted((i,j)))
def cyc(x):return list(zip(x,x[1:]+x[:1]))
def order(x,V):return [i for i in x if i in V]
def match(t):
    A=list(range(2*t));D={e(i,i+t) for i in range(t)}
    M={e(i,(i+t-1)%(2*t)) for i in A}
    side=set(map(lambda z:e(*z),cyc(A)))
    ct=total=0
    for mask0 in combinations(sorted(side),6):
        mask=set(mask0);num=0
        for i in A:
            for s in (1,-1):
                B,P,K,F,Q,O=[(i+j*s)%(2*t) for j in (0,1,2,t,t+1,t+2)]
                if not {e(B,P),e(F,Q),e(P,K)}<=mask:continue
                assert {e(B,F),e(P,Q),e(K,O)}<=D
                assert {e(B,Q),e(F,P)}<=M
                assert not {e(B,P),e(F,Q),e(P,K)}&(M|D)
                num+=1
        assert num;ct+=1;total+=num
    print("matching",t,"masks/readings",ct,total)
match(3);match(4)

# Path: j-th edge joins j and j+1. Final jump (W,R)->(N,S).
# New coordinate flips on every internal single, with the leaf last.
# Test by cyclic active order, path adjacency and stride-three marks.
def test(t):
    W,R,Z=t,t-1,t-2
    row1=list(range(0,t+1,2))
    row2=list(range(1,t+1,2))
    assert (W,R)==(row1[-1],row2[-1])
    h={2:2,4:1,6:0}[t]
    row1+=[t+1+2*i for i in range(h)]
    row2+=[t+2+2*i for i in range(h)]
    A=row1+row2
    D={e(i,i+1) for i in range(t)}|{e(t+1+2*i,t+2+2*i) for i in range(h)}
    jumps=[(W,R)]+list(zip(row1[1+t//2:],row2[t//2:]))+[(1,0)]
    M={e(i,i+3) for i in range(t-2)}
    for (a,b),(c,d) in zip(jumps,jumps[1:]):M.update({e(a,d),e(c,b)})
    N,S=jumps[1]
    U=[W,N,R,S,Z]
    assert len(D)==t+h and len(M)==6 and not M&D
    q=A.index(W)
    assert order(A[q:]+A[:q],U)==U
    assert {ij for ij in D if set(ij)<=set(U)}=={e(W,R),e(N,S),e(R,Z)}
    assert {e(W,S),e(N,R)}<=M
    assert not {e(W,N),e(R,S),e(W,Z)}&(M|D)
    print("long path edges",t,"cycle",A,"roles",U,"extra units",sorted({e(Z,N),e(Z,S)}&M))
for t in (2,4,6):test(t)

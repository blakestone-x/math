"""Cyclic upper masks, eight active contacts, and local rejection certificates."""
from collections import Counter
from itertools import combinations, permutations, product
from sys import argv

H = range(8)
def p(i,j):
    return tuple(sorted((i,j)))
def pairs(X):
    return tuple(combinations(sorted(X),2))
def crosses(x,y):
    a,b=x; c,d=y
    return a<c<b<d or c<a<d<b
def ok(G,x,y):
    if set(x)&set(y) or crosses(x,y):
        return True
    a,b,c,d=sorted(x+y)
    return sum(q in G for q in ((a,c),(b,d)))>=1+(x in G)+(y in G)

def fan(G,M,C):
    for i in C:
        rays=[p(i,(i+j)%8) for j in range(1,8)]
        high=[e for e in rays if e in M+G]
        if set(high[1:-1])&set(M):return False
        if sum(e in G for e in rays)>2:return False
    return True

def masks():
    # Strict hull: U=0, other inactive V. G = diameter edges in A.
    for V in range(1,8):
        A=tuple(i for i in H if i not in (0,V))
        C=(0,)+A
        for m in (3,4,5):
            for G in combinations(pairs(A),m):
                if set().union(*G)!=set(A):continue
                if not all(crosses(q,(0,V)) for q in G):continue
                if not all(ok(G,q,t) for q,t in pairs(G)):continue
                pool=[x for x in pairs(C) if x not in G and
                      all(ok(G,x,y) for y in G+((0,V),))]
                for M in combinations(pool,3):
                    if not all(ok(G,x,y) for x,y in pairs(M)):continue
                    if not fan(G,M,C):continue
                    u=sum(0 in x for x in M)
                    for v in range(u,3):
                        for L in combinations(A,v):
                            Ledges=tuple(p(i,V) for i in L)
                            if all(ok(G,q,t) for q in Ledges for t in G+M):
                                yield A,G,M,V,set(L)

def inner():
    out=[]
    def visit(E,P):
        if set().union(*E)==set(H) and all(
            any(set(q)<=set(T) for q in E) for T in combinations(H,5)):
            N=[{j for j in H if p(i,j) in E} for i in H]
            assert all(j-i not in (1,7) for i,j in E)
            out.append((E,N))
        for i,q in enumerate(P):
            visit(E+(q,),[t for t in P[i+1:] if set(t)&set(q) or crosses(q,t)])
    visit((),pairs(H))
    return out

def direction(G,M,C,N):
    for i,j in M:
        for a,b in ((i,j),(j,i)):
            if not a:continue # U has only one contact in W
            partners=[(sum(q)-2*a)%8 for q in G if a in q]
            first=(b-a)%8<min(partners)
            assert first or (b-a)%8>max(partners)
            if N[C[a][int(not first)]]-set(C[b]):return False
    return True

def rows(O,I):
    for A,G,M,V,L in O:
        for missing in combinations(range(1,8),2):
            seq=[k for k in H if k not in missing]
            arcs={a:(g,(g+1)%8) for a,g in zip(A,seq)}
            for w in H:
                if {a for a in A if w in arcs[a]}!=L:continue
                C={**arcs,0:(w,w)}
                side={x:{a<V for a in A if x in C[a]} for x in H if x!=w}
                if any(len(s)>1 for s in side.values()):continue
                for E,N in I:
                    if any(i!=w and j!=w and side[i]&side[j] for i,j in E):continue
                    good={a:N[i]&N[j] for a,(i,j) in arcs.items()}
                    good[0]=set()
                    if any(good[i] or good[j] for i,j in M):continue
                    if any(good[i]-set(C[j]) or good[j]-set(C[i]) for i,j in G):continue
                    if any(p(a,b) not in G and p(C[a][z],C[b][z]) in E
                           for a,b in pairs(A) for z in (0,1)):continue
                    if not direction(G,M,C,N):continue
                    yield A,G,M,V,L,w,arcs,E,good

def instances(A,C,E,G,M):
    for P,B,Q,F in permutations(A,4):
        if p(P,Q) not in G or p(B,F) not in G:continue
        if p(P,B) in G+M or p(Q,F) in G+M:continue
        if p(B,Q) in G or p(P,F) in G:continue
        k=int(p(B,Q) in M)+int(p(P,F) in M)
        for x in C[B]&C[P]:
            for y in C[Q]&C[F]:
                if p(x,y) in E:yield k,(P,B,Q,F,x,y)

def extra(A,C,E,G,M,T):
    for k,(P,B,Q,F,x,y) in T:
        if not k or p(B,Q) not in M:continue
        for U,V in permutations(set(A)-{P,B,Q,F},2):
            if p(U,V) not in G or p(U,Q) not in M:continue
            low=[(P,U),(Q,V),(P,V),(B,U),(F,U)]
            if any(p(*a) in G+M for a in low):continue
            l,r=p(P,Q)
            if (l<B<r)==(l<U<r):continue
            for z in C[P]&C[U]:
                for w in C[Q]:
                    if p(z,w) not in E or len({x,y,z,w})!=4:continue
                    low=[(Q,x),(P,y),(Q,z),(U,y),(F,z),(U,x),(B,z),
                         (P,w),(B,w),(U,w),(F,w)]
                    if any(t in C[h] for h,t in low):continue
                    return (1301 if k==2 else 1307),(P,B,Q,F,U,V,x,y,z,w)

def reversed_wings(A,C,E,G,M):
    for order in permutations(A):
        P,U,F,Q,V,B=order
        if not any(sorted(r:=tuple(s*(i-P)%8 for i in order))==list(r)
                   for s in (1,-1)):continue
        if set(G)!={p(P,Q),p(B,F),p(U,V)}:continue
        if {e for e in M if 0 not in e}!={p(B,Q),p(P,V)}:continue
        supports=[{P,B},{Q,F},{P,U},{Q,V}]
        for x,y,z,w in product(*(set.intersection(*(C[i] for i in T)) for T in supports)):
            if len({x,y,z,w})!=4:continue
            if {e for e in E if {x,y,z,w}.issuperset(e)}!={p(x,y),p(z,w)}:continue
            if [{i for i in A if a in C[i]} for a in (x,y,z,w)]!=supports:continue
            return 1312,(*order,x,y,z,w)

def classify(A,G,M,V,L,w,arcs,E,good):
    C={i:set(z) for i,z in arcs.items()}
    assert set.union(*C.values())==set(H)
    assert sum(0 in q for q in M)<=1
    for P in A:
        for a,b in pairs(sum(q)-P for q in G if P in q):
            for x in C[a]&C[b]:
                assert p(a,b) not in G
                y=next(sum(q)-x for q in E if x in q)
                assert y not in C[a]|C[b]
                return 1250,(P,a,b,x,y)
    assert len(G)==3
    if any(good.values()):return 1251,tuple(i for i in A if good[i])
    T=list(instances(A,C,E,G,M))
    if 2 in dict(T) and len(dict(T))>1:return 1279,T
    return extra(A,C,E,G,M,T) or reversed_wings(A,C,E,G,M) or (0,None)

O=list(masks())
I=inner()
print("outer, inner",len(O),len(I))
assert len(I)==81
K=Counter()
for row in rows(O,I):
    stage,witness=classify(*row)
    K[stage]+=1
    if not stage or '--ledger' in argv: print(stage,row[:-1],witness)
print("labeled alignments",sum(K.values()),sorted(K.items()))
assert len(O)==238
assert K=={0:4,1250:108,1251:12,1279:24,1301:2,1307:10,1312:8}


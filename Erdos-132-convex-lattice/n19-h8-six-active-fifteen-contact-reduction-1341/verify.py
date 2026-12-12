"""Cyclic upper masks, compressed W endpoints, and local rejection certificates."""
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
                for M in (M for k in range(4,8) for M in combinations(pool,k)):
                    if not all(ok(G,x,y) for x,y in pairs(M)):continue
                    if not fan(G,M,C):continue
                    u=sum(0 in x for x in M)
                    for v in range(u,3):
                        for L in combinations(A,v):
                            Ledges=tuple(p(i,V) for i in L)
                            if all(ok(G,q,t) for q in Ledges for t in G+M):
                                yield A,G,M,V,set(L)


from itertools import combinations_with_replacement
from functools import lru_cache
@lru_cache(None)
def inner(n):
    out=[]
    P=list(pairs(range(n)))
    k=2 if n==6 else 3
    Q=list(map(set,combinations(range(n),k)))
    hit={p:sum(1<<j for j,t in enumerate(Q) if t&set(p)) for p in P}
    ids={p:0 for p in P}
    def visit(E,rest,T):
        if len(E)>=k+1:
            L=T
            while L:
                bit=L&-L;L-=bit;t=Q[bit.bit_length()-1]
                if sum(sum(i in e and (sum(e)-i) not in t for e in E)<=2 for i in t)>=2:break
            else:
                if not (n==6 and len(E)==3 and len(set().union(*E))==6):
                    index=1<<len(out)
                    N=[set() for i in range(n)]
                    for i,j in E:
                        ids[(i,j)]|=index;N[i].add(j);N[j].add(i)
                    out.append((E,N))
        for i,q in enumerate(rest):
            visit(E+(q,),[t for t in rest[i+1:] if set(t)&set(q) or crosses(q,t)],T&hit[q])
    visit((),P,(1<<len(Q))-1)
    return out,ids
def patterns(b,f,m,s):
    for t in range(m,19-f):
        for share in combinations(range(6),f-12+t):
            for single in combinations(range(6),12-f+s):
                if any(j in share and (j-1)%6 in share for j in single):continue
                for skip in combinations_with_replacement(range(b-t+m),t-m):
                    C=[];h=i=0;bad=set()
                    for j in range(6):
                        a=h
                        if j not in single:
                            h+=1+skip.count(i);i+=1
                            bad.update(range(a+1,h))
                        C.append((a%b,h%b))
                        if j not in share:h+=1+skip.count(i);i+=1
                    assert h==b and i==b-t+m
                    yield t,tuple(C),bad

def rows(O,b,f,m,s):
    I,ids=inner(b)
    full=(1<<len(I))-1
    Pat=list(patterns(b,f,m,s))
    print('b,f,m,s',b,f,m,s,'inner',len(I),'pat',len(Pat),'outer',len(O),flush=True)
    for A,G,M,V,L in O:
        for t,Ar,bad in Pat:
            arcs=dict(zip(A,Ar))
            for w in range(b):
                if {a for a in A if w in arcs[a]}!=L:continue
                C={**arcs,0:(w,w)}
                side={x:{a<V for a in A if x in C[a]} for x in range(b) if x!=w}
                if any(len(z)>1 for z in side.values()):continue
                bit=full
                for x,y in ids:
                    if x in bad or y in bad or (x!=w and y!=w and side[x]&side[y]):
                        bit&=~ids[(x,y)]
                if not bit:continue
                for a,d in pairs(A):
                    if p(a,d) in G or len(set(C[a]))<2 or len(set(C[d]))<2:continue
                    for z in [0,1]:
                        x=C[a][z];y=C[d][z]
                        if x not in C[d] and y not in C[a]:
                            bit&=~ids[p(x,y)]
                if not bit:continue
                for i,j in M:
                    for a,d in ((i,j),(j,i)):
                        if not a or len(set(C[a]))<2:continue
                        partners=[(sum(q)-2*a)%8 for q in G if a in q]
                        first=(d-a)%8<min(partners)
                        assert first or (d-a)%8>max(partners)
                        u=C[a][int(not first)]
                        for x in range(b):
                            if x!=u and x not in C[d]:bit&=~ids[p(u,x)]
                while bit:
                    j=bit&-bit;bit-=j;E,N=I[j.bit_length()-1]
                    good={a:N[i]&N[k] if i!=k else set() for a,(i,k) in arcs.items()}
                    good[0]=set()
                    if any(good[i] or good[k] for i,k in M):continue
                    if any(good[i]-set(C[k]) or good[k]-set(C[i]) for i,k in G):continue
                    yield A,G,M,V,L,w,arcs,E,good,t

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

pair=p
def wing(A,C,E,G,M):
    for p,b,q,f,c,s in permutations(A,6):
        if any(pair(i,j) not in G for i,j in [(p,q),(b,f),(c,s)]):continue
        if any(pair(i,j) not in M for i,j in [(p,f),(b,q),(c,f),(b,s)]):continue
        if any(pair(i,j) in G+M for i,j in [(p,b),(q,f),(b,c),(s,f),(p,c),(s,q),(c,q),(s,p)]):continue
        i,j=pair(b,f)
        if (i<p<j)==(i<c<j):continue
        for x in C[b]&C[p]:
            for y in C[q]&C[f]:
                if pair(x,y) not in E:continue
                for w in C[b]&C[c]:
                    if len({x,y,w})==3:return (p,b,q,f,c,s,x,y,w)



def classify(A,G,M,V,L,w,arcs,E,good,t):
    C={i:set(z) for i,z in arcs.items()}
    T=list(instances(A,C,E,G,M))
    if 2 in dict(T) and len(dict(T))>1:return 1279,T
    other=extra(A,C,E,G,M,T)
    if other:return other
    if 2 in dict(T) and (W:=wing(A,C,E,G,M)):return 1305,W
    for P in A:
        for a,b in pairs(sum(q)-P for q in G if P in q):
            for x in C[a]&C[b]:
                if p(a,b) in G:continue
                for i,j in E:
                    if x not in (i,j):continue
                    y=i+j-x
                    if y in C[a]|C[b]:continue
                    if y not in C[P]:return 'avg',(P,a,b,x,y)
                    return 'witness',(P,a,b,x,y)
    if any(good.values()):return 'good',tuple(i for i in A if good[i])
    return 'left',tuple(sorted(dict(T)))

def mirror(A,G,M,V,L,w,arcs,E,good,t):
    # Allow both orientations since v>u may leave U with only one contact.
    
    allm=M+((0,V),)+tuple(p(i,V) for i in L)
    for order in permutations(A,4):
        B,P,F,Q=order
        if p(B,F) not in G or p(P,Q) not in G or p(B,Q) not in M:continue
        if p(B,P) in G+M or p(F,Q) in G+M:continue
        if p(P,F) in G:continue
        j=int(p(P,F) in M)
        for U,Z in ((0,V),(V,0)):
            if p(B,U) not in allm or p(F,Z) not in allm:continue
            if any(p(i,h) in allm for i,h in [(F,U),(B,Z),(P,U),(P,Z),(Q,U),(Q,Z)]):continue
            T=(B,P,U,F,Q,Z)
            if not any(sorted(r:=tuple((i-B)*s%8 for i in T))==list(r) for s in (-1,1)): continue
            for x in set(arcs[B])&set(arcs[P]):
                for y in set(arcs[F])&set(arcs[Q]):
                    if p(x,y) not in E or w in (x,y):continue
                    if not j:return ('mirror1',(*T,x,y))
                    if Z!=V or (V-B)%8 not in (1,7):continue
                    for t0 in arcs[B]:
                        if p(w,t0) not in E or t0 in (x,y) or any(t0 in arcs[h] for h in (P,Q,F)):continue
                        return ('mirror2',(*T,x,y,t0))
    return None

O=list(masks())
print('outer by mark count', sorted(Counter(len(row[2]) for row in O).items()))
totals=Counter()
remain=Counter()
for f,m,s in [(16,0,4),(15,3,3),(15,1,3),(15,0,4),(15,0,3)]:
    b=12-m-s
    K=Counter()
    for row in rows(O,b,f,m,s):
        stage,witness=classify(*row)
        A,G,M,V,L,w,arcs,E,good,t=row
        C={i:set(z) for i,z in arcs.items()}
        u=sum(0 in q for q in M)
        S0=set(range(b))-set.union(*C.values())
        if stage=='witness':
            assert (f,t,u) in ((16,0,1),(15,1,1),(15,1,2))
            if u==2:
                assert m==0 and len(S0)==1
                x,=S0
                assert any(x in q and w not in q for q in E)
        if stage=='good':
            assert f==15 and t==0 and u in (1,2)
            assert any(len(set().union(*T))==6 for T in combinations(G,3))
        if stage=='left' and (mirrorResult:=mirror(*row)):
            stage,witness=mirrorResult
        if stage=='left':
            assert f==15 and t==m==0 and V==4 and len(M)==4 and u==len(L) in (1,2)
            remain[s,len(G),u]+=1
            if '--residual' in argv: print(s,row[:-2])
        K[str(stage)]+=1
        if '--ledger' in argv:print(stage,row,witness)
    totals.update(K)
    print(sum(K.values()),sorted(K.items()),flush=True)
print('total',sum(totals.values()),sorted(totals.items()))
print('remaining by smooth,diameters,u',sorted(remain.items()))
assert totals['left']==62


"""Independent exact local enumeration, run shuffles, and whole-host census."""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import comb, factorial as fac

if not __debug__:
    raise RuntimeError("Run unoptimized Python")

def bits(A):
    return range(len(A))

def permutations_on(A,B,keyx,keyy):
    """All injections preserving both orders on the given slots."""
    A=sorted(A,key=keyx)
    for Y in combinations(sorted(B,key=keyx),len(A)):
        if sorted(bits(A),key=lambda i:keyy(A[i]))==sorted(bits(Y),key=lambda i:keyy(Y[i])):
            yield tuple((x,y) for x,y in zip(A,Y) if x!=y)

def support(P):
    A={x for p in P for x,y in p}
    B={y for p in P for x,y in p}-A
    return A,B

def components(V,adj):
    V=set(V)
    while V:
        C={V.pop()}
        while True:
            rest=V & set().union(*(adj[i] for i in C))
            if not rest: break
            C|=rest; V-=rest
        yield C

def arrowcount(P):
    adj=defaultdict(set)
    for p in P:
        for x,y in p:
            adj[x].add(y)
            adj[y].add(x)
    return sum(1 for _ in components(adj,adj))

def patch_type(d,j):
    return {(3,1):'U',(3,2):'V',(4,2):'W'}[d,j]

def classify(P):
    return patch_type(len(P)+1,sum(len(p)==1 for p in P))

def templates():
    T=[]
    counts=Counter()
    for a,b in ((2,1),(1,2),(2,2)):
        n=a+b
        U=tuple(range(n))
        for A in combinations(U,a):
            for Y in permutations(U):
                V=list(permutations_on(A,U,int,Y.index))
                cuts=[(n,n)] if n==3 else [(n,2),(2,n)]
                for i,j in cuts:
                    rx=tuple(x<i for x in U)
                    ry=tuple(Y.index(x)<j for x in U)
                    P=[p for p in V if p and all(rx[x]==rx[y] and ry[x]==ry[y] for x,y in p)]
                    if set.union(set(),*support(P))!=set(U): continue
                    assert arrowcount(P)==n-2
                    key=(a,b,len(P)+1,sum(len(p)==1 for p in P))
                    Xruns=[r for r in (U[:i],U[i:]) if r]
                    Yruns=[r for r in (Y[:j],Y[j:]) if r]
                    counts[key]+=F(1,fac(len(Xruns))*fac(len(Yruns)))
                    T.append((key,Xruns,Yruns))
    expected={(2,1,3,1):4,(2,1,3,2):2,(1,2,3,2):18,
              (2,2,3,1):16,(2,2,3,2):8,(2,2,4,2):32}
    assert counts==expected
    print('local templates',len(T),'weights',*[int(counts[x]) for x in expected])
    return T,counts

def shuffles(A,B):
    for I in combinations(range(len(A)+len(B)),len(A)):
        x,y=iter(A),iter(B)
        M=[(0,next(x)) if j in I else (1,next(y)) for j in range(len(A)+len(B))]
        assert [q for i,q in M if i==0]==A and [q for i,q in M if i==1]==B
        yield M

def pairtest(T,counts):
    pairs=Counter(); ctr=0
    for (a,A,B),(b,C,D) in product(T,repeat=2):
        for X,Y in product(shuffles(A,C),shuffles(B,D)):
            pairs[a,b]+=F(1,fac(len(X))*fac(len(Y)))
            ctr+=1
    assert pairs=={(a,b):counts[a]*counts[b] for a,b in product(counts,repeat=2)}
    print('ordered pair shuffles',ctr,'factorizations',len(pairs))

ordinary={(1,1,1,2),(2,1,1,2),(1,2,1,2),(2,2,2,3)}

def census_state(pi,S,occ,diagnostic):
    def shape(P):
        A,B=support(P)
        f=set(S)-A
        def gapcount(order):
            return len({sum(order[z]<order[q] for z in f) for q in A|B})
        return len(A),len(B),arrowcount(P),gapcount(range(len(pi)))+gapcount(pi)
    N=defaultdict(set)
    for O in (S,sorted(S,key=pi.__getitem__)):
        for x,y in zip(O,O[1:]):
            N[x].add(y); N[y].add(x)
    by_sup={p:support([p]) for p in occ if p}
    V={p for p,(A,B) in by_sup.items() if sum(1 for _ in components(A,N))==1}
    G={p:set() for p in V}
    for p,q in combinations(V,2):
        A,B=by_sup[p]; C,D=by_sup[q]
        if A&C or B&D or any(N[x]&C for x in A):
            G[p].add(q); G[q].add(p)
    # Find each placement from the actual list of maps rather than by static table.
    patches=[]
    H=Counter()
    outside=set(range(len(pi)))-set(S)
    for a,b in ((1,2),(2,1),(2,2)):
        for A,B in product(combinations(S,a),combinations(outside,b)):
            A=set(A); B=set(B)
            P={p for p,(C,D) in by_sup.items() if C<=A and D<=B}
            if support(P)!=(A,B) or shape(P) not in ordinary: continue
            assert P<=V and all(q in G[p] for p,q in combinations(P,2))
            H[classify(P)]+=1
            patches.append(P)
    counts=Counter()
    for C in components(V,G):
        local=[p for p in patches if p<=C]
        if shape(C) in ordinary:
            if len(C)==1:
                assert not local and len(next(iter(C)))==1
                counts['F']+=1
            else:
                assert local==[C]
                counts[classify(C)]+=1
        else:
            # Extend each rooted vertex or local patch to a short exceptional tuple.
            counts['bad']+=1
            for B in local+[{p} for p in C]:
                D=set(B)
                while len(D)<min(len(C),4):
                    D.add(min(set.union(*(G[p] for p in D))-D))
                assert shape(D) not in ordinary
                diagnostic['rooted extensions']+=1
        diagnostic['non-component patch']+=len(local) if shape(C) not in ordinary else 0
    for P,Q in combinations(patches,2):
        if P&Q or any(G[p]&Q for p in P):
            assert shape(P|Q) not in ordinary
            diagnostic['overlaps']+=1
        else:
            diagnostic['separated pairs']+=1
    if not counts['bad']:
        assert H==Counter({i:counts[i] for i in 'UVW'})
        j=sum(len(p)==1 for p in V)
        assert j==counts['F']+H['U']+2*H['V']+2*H['W']
        assert len(occ)==2**(counts['F']+2*H['W'])*3**(H['U']+H['V'])
        diagnostic['ordinary states']+=1
    diagnostic['states']+=1
    return H

def census():
    log=Counter()
    def fall(x,a):
        return fac(x)//fac(x-a) if a<=x else 0
    for n in range(1,7):
        for k in range(1,n+1):
            freq=Counter()
            for pi in permutations(range(n)):
                G=defaultdict(list)
                for S in combinations(range(n),k):
                    G[tuple(sorted(range(k),key=lambda i:pi[S[i]]))].append(S)
                for group in G.values():
                    for S in group:
                        occ=[tuple((x,y) for x,y in zip(S,Y) if x!=y) for Y in group]
                        freq.update(census_state(pi,S,occ,log))
            m=n-k
            def planted(a,b,v,w):
                if a>k or b>m: return F()
                f=k-a
                return (fall(k,a)*fall(m,b)*F(fac(f),fac(k+b))**2
                        *comb(f+1,v)*comb(f+1,w)*fac(n)*comb(n,k))
            X=planted(2,1,1,1); Y=planted(1,2,1,1); Z=planted(2,2,1,2)
            assert freq['U']==4*X+32*Z and freq['V']==2*X+18*Y+16*Z and freq['W']==64*Z
    print('whole host census',dict(sorted(log.items())))
    extra=Counter()
    for pi,S in [(tuple(range(7)),(1,3,5)),(tuple(range(9)),(0,3,4,7,8))]:
        occ=list(permutations_on(S,range(len(pi)),int,pi.__getitem__))
        census_state(pi,S,occ,extra)
    assert extra['separated pairs']>0
    print('additional separated patch pairs',extra['separated pairs'])
    assert 3**21<2**34
if __name__=='__main__':
    pairtest(*templates())
    census()

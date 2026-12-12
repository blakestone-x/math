"""Finite identities, unoptimized Python 3. No sampling or asymptotic extrapolation."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial as fac, comb, prod

if not __debug__:
    raise RuntimeError('Do not disable assertions')

def fall(n,r):
    return fac(n)//fac(n-r)

def signature(pi, X, images):
    """Return the actual planted template and numbers of runs."""
    keep = {x for j,x in enumerate(X) if all(Y[j]==x for Y in images)}
    active = (set(X).union(*images)) - keep
    A=sorted(active)
    idx={x:i for i,x in enumerate(A)}
    orders=sorted(active|keep),sorted(active|keep,key=pi.__getitem__)
    cuts=[]
    for order in orders:
        runs=[]
        for x in order:
            if x in keep:
                if runs and runs[-1]: runs.append([])
            else:
                if not runs: runs.append([])
                runs[-1].append(idx[x])
        cuts.append(tuple(tuple(r) for r in runs if r))
    domain=tuple(idx[x] for x in X if x not in keep)
    moves=tuple(tuple(idx[x] for x in Y if x not in keep) for Y in images)
    return domain,moves,*cuts

def count_graph(pi,X,occ):
    """Count representations by deleting vertices, separately from occurrences."""
    order=sorted(X,key=pi.__getitem__)
    adj={i:set() for i in X}
    for O in (X,order):
        for i,j in zip(O,O[1:]):
            adj[i].add(j)
            adj[j].add(i)
    def decompose(Y):
        S={x for x,y in zip(X,Y) if x!=y}
        blocks=[]
        while S:
            C={S.pop()}
            while True:
                add=set().union(*(adj[i] for i in C)) & S
                if not add: break
                C|=add
                S-=add
            blocks.append(tuple(y if x in C else x for x,y in zip(X,Y)))
        return frozenset(blocks)
    splits=[decompose(Y) for Y in occ]
    assert len(set(splits))==len(occ)
    V=[Y for Y,T in zip(occ,splits) if len(T)==1]
    assert all(T<=set(V) for T in splits)
    D={Y:{x for x,y in zip(X,Y) if x!=y} for Y in V}
    B={Y:set(Y)-set(X) for Y in V}
    graph={Y:{Y} for Y in V}
    for i,j in combinations(V,2):
        if B[i]&B[j] or D[i]&D[j] or any(adj[x]&D[j] for x in D[i]):
            graph[i].add(j)
            graph[j].add(i)
    assert all(all(j not in graph[i] for i,j in combinations(T,2)) for T in splits)
    @lru_cache(None)
    def rec(U):
        if not U: return Counter({0:1})
        x=next(iter(U))
        return rec(U-{x})+Counter({j+1:c for j,c in rec(U-graph[x]).items()})
    coeff=rec(frozenset(V))
    assert coeff==Counter(map(len,splits))
    # Check (4) for eta=1/2 exactly in Q(sqrt(2)), q=sqrt(2)-1.
    a,b=0,0
    for i in range(max(coeff),-1,-1):
        a,b=2*b-a+coeff[i],a-b
    c,d=a*a+2*b*b-len(occ),2*a*b
    if c<0: assert d>0 and 2*d*d>=c*c
    if d<0: assert c>0 and c*c>=2*d*d
    return len(V),max(coeff)

def census():
    counts,states,types,occ_pairs,maxdegree,maxvertices=0,0,0,0,0,0
    for n in range(1,7):
        for k in range(1,n+1):
            placements=Counter()
            for pi in permutations(range(n)):
                bucket=defaultdict(list)
                for X in combinations(range(n),k):
                    pattern=tuple(sorted(range(k),key=lambda j:pi[X[j]]))
                    bucket[pattern].append(X)
                for occ in bucket.values():
                    for X in occ:
                        states+=1
                        vertices,d=count_graph(pi,X,occ)
                        maxdegree,maxvertices=max(d,maxdegree),max(maxvertices,vertices)
                        if n<=5:
                            for Ys in product(occ,repeat=2):
                                placements[signature(pi,X,Ys)]+=1
                                occ_pairs+=1
            for (dom,images,V,W),ct in placements.items():
                a,v,w=len(dom),len(V),len(W)
                u=sum(map(len,V))
                f,b=k-a,u-a
                assert u==sum(map(len,W))
                pred=fall(k,a)*fall(n-k,b)*F(fac(f),fac(k+b))**2*comb(f+1,v)*comb(f+1,w)
                assert ct==fac(n)*comb(n,k)*pred
                if u:
                    base=F(n-k,k)**b*F(k)**(v+w-u)/(fac(v)*fac(w))
                    # Cancel the smallest factors, before using the e^l bound.
                    ell=max(a-v-w,0)
                    assert pred<=base*F(k**ell,fall(k,ell))
                types+=1
            counts+=1
    print('host layers:',counts,'mask states:',states,'max vertices:',maxvertices,'max independent size:',maxdegree)
    print('ordered map pairs:',occ_pairs,'template-layer counts checked:',types)

def geometry():
    tested=0
    for k in range(1,8):
        counts=Counter()
        # Deliberately unequal rational spacings including the two exterior gaps.
        x=list(range(1,k+2)); y=[3+j*j for j in range(k+1)]
        for s in permutations(range(k)):
            bonds=sum(abs(i-j)==1 for i,j in zip(s,s[1:]))
            counts[bonds]+=1
            P=[0]*k
            for i,j in product(range(k+1),repeat=2):
                winners=[r for r in (i-1,i) if 0<=r<k and j in (s[r],s[r]+1)]
                if winners: P[min(winners)]+=x[i]*y[j]
            for i,j in enumerate(s):
                b=int(i>0 and abs(j-s[i-1])==1)
                assert P[i]==(x[i]+x[i+1])*(y[j]+y[j+1])-b*x[i]*y[max(j,s[i-1])]
            tested+=1
        for r in range(k):
            assert sum(comb(b,r)*ct for b,ct in counts.items()) <= comb(k-1,r)*2**r*fac(k-r)
    print('disjoint rectangle and bond tests:',tested)

def occupation():
    tested=0
    for m,z in product(range(1,8),(F(1,2),F(1,3),F(2,3))):
        p=[F(i,15) for i in range(1,5)]
        star=[u/(1+2*m*u) for u in p]
        A=1+(z-1)*sum(star)
        q=[z*u/A for u in star]
        assert all(u<=v for u,v in zip(q,star))
        p0=1-sum(star); q0=1-sum(q)
        tot=F()
        for cuts in combinations(range(m+4),4):
            N=[b-a-1 for a,b in zip((-1,)+cuts,cuts+(m+4,))]
            multi=fac(m)//prod(fac(c) for c in N)
            t=multi*prod(x**c for x,c in zip(star+[p0],N))*z**sum(N[:4])
            w=multi*prod(x**c for x,c in zip(q+[q0],N))
            assert t==A**m*w
            tot+=w
            # Intersection graph on first-order and value-order neighbors.
            edges={(0,1),(1,2),(2,3),(0,2),(1,3)}
            seen=set()
            for i in range(4):
                if N[i] and all((j,i) not in edges for j in seen): seen.add(i)
            D=sum(max(n-1,0) for n in N[:4])+sum(bool(N[i]*N[j]) for i,j in edges)
            assert sum(N[:4])-len(seen)<=D
            tested+=1
        assert tot==1
    print('exact multinomial tilt and thinning tests:',tested)

if __name__=='__main__':
    census()
    geometry()
    occupation()

"""Finite consistency checks; no numerical sampling of the limiting density."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import permutations,combinations

def typ(p,X):
    t=[p[i] for i in X]
    d={x:j for j,x in enumerate(sorted(t))}
    return tuple(d[x] for x in t)

def blocks(m,X):
    start=0
    while start<m:
        z=start
        while z<m and z in X: z+=1
        end=z
        while end<m and end not in X: end+=1
        if end>z:
            yield start,z,end
        start=end

def B(X,g):
    return sum(x<g for x in X)

parents=marks=closures=slots=two=0
for m in range(1,7):
    subsets=[X for k in range(m+1) for X in combinations(range(m),k)]
    for p in permutations(range(m)):
        parents+=1
        occ=defaultdict(list)
        for X in subsets: occ[typ(p,X)].append(X)
        left={a:xs[0] for a,xs in occ.items()}
        S={a:set() for a in occ}
        witnesses={}
        for b,Y in left.items():
            if not b: continue
            r=b.index(len(b)-1)
            a=b[:r]+b[r+1:]
            S[a].add(r)
            witnesses[a,r]=Y[:r]+Y[r+1:]
        assert sum(map(len,S.values()))==len(left)-1
        records=defaultdict(list)
        for a,X in left.items():
            for i,j,k in blocks(m,X):
                outside=tuple(x for x in X if x<i or x>=k)
                records[i,k,outside].append(j-i)
                marks+=1
                for t in range(1,k-j+1):
                    Y=tuple(sorted(X+tuple(range(j,j+t))))
                    assert left[typ(p,Y)]==Y
                    closures+=1
        for (i,k,outside),splits in records.items():
            assert sorted(splits)==list(range(min(splits),k-i))
            assert 2*sum(k-i-x for x in splits)<=(k-i+1)*len(splits)
        totals=[0]*(m+1)
        for a,xs in occ.items():
            X=xs[0]
            loss=0
            for g in range(m+1):
                R={B(Y,g) for Y in xs}
                e=len(R-S[a])
                totals[g]+=e
                loss+=1-e
                if e==0:
                    for r in S[a]:
                        V=witnesses[a,r]
                        s=B(V,g)
                        assert s in S[a]
                        W=witnesses[a,s]
                        dist=abs(B(W,g)-s)
                        if not dist: continue
                        two+=1
                        for h in range(max(0,g-dist+1),min(m+1,g+dist)):
                            t,u=B(V,h),B(W,h)
                            assert t!=u
                            assert len({B(Y,h) for Y in xs}-S[a]) >= (t not in S[a])+(u not in S[a])
            for H in range(1,m+1):
                Z=sum(k-j for i,j,k in blocks(m,X) if k-i>=H)
                assert loss<=H*len(S[a])+Z
        kids=[X for k in range(m+2) for X in combinations(range(m+1),k)]
        for g,n in enumerate(totals):
            q=p[:g]+(m,)+p[g:]
            assert len({typ(q,X) for X in kids})==len(occ)+n
            slots+=1
print("PASS:",parents,"parents,",slots,"slots,",marks,"marked blocks,",closures,"canonical fillings,",two,"distinct witness pairs (with multiplicity).")

assert Q(257,512)*Q(64,63) <= Q(51,100)
assert Q(10,7)**250 < 2**129 # f(.6)<.516
assert Q(86,100)*Q(51,100)<Q(45,100)
assert Q(86,100)*(256*20+1+Q(51,100))<256*20
assert Q(51,100)+(256*20+2)*Q(1,2**20)<Q(3,5)
assert (Q(45,100)*1024-256)*20 >=2048
assert 2**12*2**8 >= 2**20 # coarse power floor, refine below
assert (2**20-1)**9 > 2**(20*8+10)
assert Q(3,4)**8*4< Q(1,2)
assert Q(45,100)*3-1==Q(35,100)
assert Q(35,100)*3-1==Q(5,100)
assert 2**48 >= 8*129*2**28
assert 2**10*480*Q(1,2**480)+2**60*Q(1,2**312)<1
assert 2**228+2**11*480**2+2**62*2**168<=2**64*2**168
assert 2**228+2**11*480**2+20*2**216*2**24<=2**230*2**24
h=2**300//3
poly=135*(3*h*h+9*h+13)
assert 2**298<h<2**300 and poly<2**620 and h-620>2**275+1
print("PASS: rational constants, bootstraps, final tail comparison.")

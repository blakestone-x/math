"""Second method, cost through four. All incidence words and edge bijections;
no first/last filter, transversal DP, or leaf symmetry shortcut."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations,product,permutations
from math import factorial as fac

if not __debug__: raise RuntimeError("Use unoptimized Python")

def support(v,w):
    for E in combinations(range(v*w),v+w-1):
        P=[(y//w,y%w) for y in E]
        touch={0}
        for _ in P:
            touch.update([j for j,(x,y) in enumerate(P)
                          if any(x==P[i][0] or y==P[i][1] for i in touch)])
        if len(touch)==len(P) and len({x for x,y in P})==v and len({y for x,y in P})==w:
            yield P

def words(cells,D):
    # Choose subsets of positions per letter; repeated letters are unlabeled.
    slots=tuple(range(sum(D[i] for i in cells)))
    def rec(rest,available):
        if not rest:
            yield {}
            return
        i=rest[0]
        for T in combinations(available,D[i]):
            later=tuple(x for x in available if x not in T)
            for m in rec(rest[1:],later):
                yield {**m,i:T}
    yield from rec(cells,slots)

def positions(P,D,axis):
    rows=[[i for i,e in enumerate(P) if e[axis]==j] for j in range(max(e[axis] for e in P)+1)]
    for pieces in product(*(words(r,D) for r in rows)):
        yield tuple(pieces[e[axis]][i] for i,e in enumerate(P))

def direct(b):
    result=Counter(); trial=0
    for a in range(1,b+1):
        ids=tuple(range(a))
        for v in range(1,a+1):
            w=a+1-v
            total=Counter()
            for P in support(v,w):
                # Number outside at each cell is D[i]-1.
                for D in product(range(2,b+2),repeat=a):
                    if sum(D)!=a+b: continue
                    offsets=[sum(D[:i]) for i in ids]
                    picks=list(product(*map(range,D)))
                    masks=[sum(1<<(offsets[i]+s[i]) for i in ids) for s in picks]
                    for X,Y in product(positions(P,D,0),positions(P,D,1)):
                        sx=[tuple(sorted(ids,key=lambda j:(P[j][0],X[j][s[j]]))) for s in picks]
                        for Z in product(*map(permutations,Y)):
                            trial+=1
                            seen={}; freq={}
                            for ii,s in enumerate(picks):
                                sy=tuple(sorted(ids,key=lambda j:(P[j][1],Z[j][s[j]])))
                                key=sx[ii],sy
                                seen[key]=seen.get(key,0)|masks[ii]
                                freq[key]=freq.get(key,0)+1
                            for key,d in freq.items():
                                if seen[key]==(1<<sum(D))-1: total[d]+=d
            for d,n in total.items(): result[d]+=Q(n,fac(v)*fac(w))
    return result,trial

if __name__=='__main__':
    for b in range(1,5):
        counts,N=direct(b)
        print('cost',b,'unfiltered ordered templates before marks',N,'d:weight',','.join(f'{d}:{counts[d]}' for d in sorted(counts)),flush=True)

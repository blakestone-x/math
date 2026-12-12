"""Exact leading-template enumeration by bipartite trees (standard library)."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product, permutations
from math import factorial as fac, prod
import sys

if not __debug__:
    raise RuntimeError("Run unoptimized Python")

def splits(B,a):
    for cuts in combinations(range(1,B),a-1):
        yield tuple(x-y for y,x in zip((0,)+cuts,cuts+(B,)))

def trees(v,w):
    for E in combinations(product(range(v),range(w)),v+w-1):
        rows={0}; cols=set()
        for _ in range(v+w):
            cols.update(j for i,j in E if i in rows)
            rows.update(i for i,j in E if j in cols)
        if len(rows)==v and len(cols)==w: yield E

@lru_cache(None)
def words(D):
    """For each word, increasing transversals under first-occurrence order.
    Generate only words whose last-occurrence order agrees with first order.
    """
    words=Counter()
    m=len(D)
    places=[[] for _ in D]
    def extend(order,step):
        if step==sum(D):
            valid=[]
            for s in product(*map(range,D)):
                P=[places[i][s[i]] for i in order]
                if all(x<y for x,y in zip(P,P[1:])): valid.append(s)
            for e,d in enumerate(D):
                assert len({s[e] for s in valid})==d
            words[tuple(valid)]+=1
            return
        for i,d in enumerate(D):
            cnt=len(places[i])
            if cnt==d: continue
            if cnt==d-1 and any(len(places[j])<D[j] for j in order[:order.index(i)]):
                continue
            places[i].append(step)
            extend(order+(i,) if not cnt else order,step+1)
            places[i].pop()
    extend((),0)
    return words

@lru_cache(None)
def masks(D,I,swap):
    """Encode allowed transversals as bit sets on all choices of one slot per cell.
    swap describes the bijections summed over at column runs.
    """
    local=tuple(D[i] for i in I)
    mult=prod(fac(D[i]) for i,g in zip(I,swap) if g==2)
    perms=[tuple(permutations(range(D[i]))) if g==1 else (tuple(range(D[i])),)
           for i,g in zip(I,swap)]
    index=Counter()
    for idx,T in enumerate(product(*map(range,D))):
        index[tuple(T[i] for i in I)]|=1<<idx
    M=Counter()
    for p in product(*perms):
        for X,freq in words(local).items():
            mask=0
            for x in X:
                mask |= index[tuple(q[j] for q,j in zip(p,x))]
            M[mask]+=freq*mult
    return M

def leading(B,detail=False):
    counts=Counter()
    graph_count=0
    for a in range(1,B+1):
        for v in range(1,a+1):
            w=a+1-v
            for E in trees(v,w):
                row=[tuple(t for t,(i,j) in enumerate(E) if i==u) for u in range(v)]
                col=[tuple(t for t,(i,j) in enumerate(E) if j==u) for u in range(w)]
                for sizes in splits(B,a):
                    graph_count+=1
                    D=tuple(x+1 for x in sizes)
                    arrays=[masks(D,I,(0,)*len(I)) for I in row]
                    for I in col:
                        # At least one leaf means relabeling choices is immaterial.
                        sw=tuple(2 if len(I)==1 or len(row[E[t][0]])==1 else 1 for t in I)
                        arrays.append(masks(D,I,sw))
                    Z={(1<<prod(D))-1:1}
                    for Y in sorted(arrays,key=len):
                        tmp=Counter()
                        for x,c in Z.items():
                            for y,d in Y.items(): tmp[x&y]+=c*d
                        Z=tmp
                    for choices,count in Z.items():
                        value=choices.bit_count()
                        assert 2<=value<=2**B
                        counts[value]+=Q(value*count,fac(v)*fac(w))
                        if detail:
                            yield (D,choices,Q(count,fac(v)*fac(w)))
    if not detail: yield counts,graph_count

def main(B):
    for b in range(1,B+1):
        counts,num=next(leading(b))
        assert all(q.denominator==1 for q in counts.values())
        print("b",b,"trees with sizes",num,"d:weight",','.join(f'{d}:{counts[d]}' for d in sorted(counts)),flush=True)
if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 4)

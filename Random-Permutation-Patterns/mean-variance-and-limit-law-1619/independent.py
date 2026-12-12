"""Independent checks via pairs of subsets on sorted slots, no labeling
of arrows, no simulation and no imports from author's checker."""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial as fact, comb, prod

checks=Counter()
@lru_cache(None)
def placements(k,s):
    # W[p] counts paired-subset words for each unlabeled path multiset p;
    # W0 also requires each arrow in a different common-fixed gap.
    u=k+s
    W=Counter()
    W0=Counter()
    for X in combinations(range(u),k):
        left=set(X)
        for overlap in combinations(X,k-s):
            Y=sorted(set(overlap)|(set(range(u))-left))
            arrows={x:y for x,y in zip(X,Y) if x!=y}
            sources=set(arrows)-set(arrows.values())
            lens=[]
            assert len(sources)==s
            for z in sources:
                d=0
                while z in arrows:
                    d+=1; z=arrows[z]
                    assert d<=k
                lens.append(d)
            p=tuple(sorted(lens)); f=k-sum(p)
            assert sum(p)==len(arrows)
            W[p]+=1
            fixed=sorted(left-set(arrows))
            if all(d==1 for d in p) and len({sum(i<x for i in fixed) for x in sources})==s:
                W0[p]+=1
    for p,w in W.items():
        f=k-sum(p)
        aut=fact(f)*prod(fact(z) for z in Counter(p).values())
        assert w*aut<=3**(sum(p)+s)*fact(f+s)
        if sum(p)==s:
            assert W0[p]==2**s*comb(f+1,s)
            assert (w-W0[p])*aut*k<=3**(2*s)*fact(f+s)*s*(s-1)
        checks['types']+=1
        checks['words']+=w
    return W,W0

def paired(n,k):
    a=Q(0); good=Q(0)
    for s in range(1,min(n-k,k)+1):
        W,W0=placements(k,s)
        for p,w in W.items():
            # Choose k+s union positions, their position word, their value
            # word and an isomorphism preserving domain and arrow direction.
            f=k-sum(p)
            aut=fact(f)*prod(fact(z) for z in Counter(p).values())
            B=Q(comb(n,k+s)*aut,fact(k+s))
            a+=B*w**2; good+=B*W0[p]**2
    return a,good

def avoid(k,h):
    # Integrate the union area with an ordered expansion into 2k monomials;
    # exchangeability of the first k spacings removes sigma.
    result=Q(1)
    for j in range(1,h+1):
        z=0
        for terms in product(range(2*k),repeat=j):
            exponent=Counter(t//2 for t in terms)
            exponent.update(k+(t+1)//2 for t in terms)
            z+=prod(fact(m) for m in exponent.values())
            checks['ordered monomials']+=1
        result+=(-1)**j*comb(h,j)*Q(z*fact(k)**2,fact(k+j)**2)
    return result

def main(n):
    layers=[list(combinations(range(n),k)) for k in range(n+1)]
    # Pattern by all pairwise comparisons of the selected positions.
    basis={X:list(combinations(X,2)) for row in layers for X in row}
    single=Counter(); equal=Counter(); miss=Counter()
    a=b=0
    for perm in permutations(range(n)):
        d=0
        for k,row in enumerate(layers):
            history=defaultdict(list)
            for X in row:
                code=tuple(perm[i]<perm[j] for i,j in basis[X])
                seen=history[code]
                # Among earlier realizations a displacement of just one
                # position in the sorted index list is an earlier single.
                if not seen:
                    single[k]+=1; d+=1
                else:
                    equal[k]+=2*len(seen)
                    if not any(sum(i!=j for i,j in zip(X,Y))==1 for Y in seen):
                        single[k]+=1; miss[k]+=1
                seen.append(X)
        a+=d; b+=d*d
    for k,row in enumerate(layers):
        allpairs,sep=paired(n,k)
        assert allpairs*fact(n)==equal[k]
        assert avoid(k,n-k)*len(row)*fact(n)==single[k]
        assert 2*miss[k]<=(allpairs-sep)*fact(n)
        checks['layer tests']+=1
    m=Q(a,2**n*fact(n))
    print('n',n,'mean',m,'variance',Q(b,4**n*fact(n))-m*m)
    checks['pair counts']+=sum(equal.values())
    checks['misses']+=sum(miss.values())
    checks['masks']+=2**n*fact(n)
if __name__=='__main__':
    assert __debug__
    for n in range(1,8):
        main(n)
    # Additional shape checks, including profiles up to twelve slots.
    for u in range(2,13):
        for s in range(1,u//2+1):placements(u-s,s)
    for k,v in sorted(checks.items()):print(k,v)

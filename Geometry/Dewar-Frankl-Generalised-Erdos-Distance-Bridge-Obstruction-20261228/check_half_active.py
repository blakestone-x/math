"""Finite combinatorial and residue checks for half-active.md, Python 3.10+."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

stats = Counter()


def energy(ps, h):
    b, k = len(ps), len(ps)//2
    # Real-axis digits suffice for the local energy check.
    assert all(0<h<p and p%4==1 for p in ps)
    supports = list(combinations(range(b), k))
    S = {tuple(d.get(i,0) for i in range(b)) for I in supports
         for v in product(range(1,h+1),repeat=k) for d in [dict(zip(I,v))]}
    assert len(S)==comb(b,k)*h**k
    counter = Counter(tuple((a+c)%p for a,c,p in zip(x,y,ps))
                      for x,y in product(S,repeat=2))
    E = sum(v*v for v in counter.values())
    ratio = F(E,len(S)**3)
    upper = F(1,len(supports)**2)+F(b,h)
    # A sharper finite check uses the number of necessary cancellations.
    # Given the supports the values at different primes are independent.
    patterns = [frozenset(I) for I in supports]
    refined = F(0)
    for X,Y,Z in product(patterns,repeat=3):
        r=len(X|Y|Z)
        refined+=min(1,F(comb(r,k),h**(r-k)))
    refined/=len(patterns)**3
    assert ratio <= refined <= upper
    for i in range(b):
        frequencies=Counter(x[i] for x in S)
        assert 2*frequencies[0]==len(S)
        assert F(len(frequencies)*sum(m*m for m in frequencies.values()),len(S)**2)==F((1+h)**2,4*h)
    stats['energy_pairs']+=len(S)**2
    print('energy',ps,'h',h,'ratio',ratio,'refined',refined,'upper',upper)


def cuts():
    # Every nonempty product of count restrictions across a two-way cut.
    # A count i represents binom(a,i) supports.
    for b in range(2,13,2):
        k=b//2
        tot=comb(b,k)
        for a in range(1,b//2+1):
            m=b-a
            pm=[comb(a,i)*comb(m,k-i) for i in range(a+1)]
            assert sum(pm)==tot
            for left in range(1,2**(a+1)):
                x=sum(comb(a,i) for i in range(a+1) if left>>i&1)
                for right in range(1,2**(m+1)):
                    y=sum(comb(m,i) for i in range(m+1) if right>>i&1)
                    both=sum(pm[i] for i in range(a+1) if left>>i&1 and right>>(k-i)&1)
                    assert both*both<=x*y*max(pm)
                    stats['cut_products']+=1


def covers():
    for b in range(2,65,2):
        k=b//2
        for D in range(1,b+1):
            blocks=[min(D,b-i) for i in range(0,b,D)]
            # Dynamic program counts the products, and separately the
            # supports covered with multiplicity in those products.
            counts={0:(1,1)}
            for r in blocks:
                nxt={}
                for j,(u,v) in counts.items():
                    for z in range(min(r,k-j)+1):
                        n,w=nxt.get(j+z,(0,0))
                        nxt[j+z]=n+u,w+v*comb(r,z)
                counts=nxt
            products,sites=counts[k]
            assert products<=(D+1)**len(blocks)
            assert sites==comb(b,k)
            stats['count_covers']+=1
    for r in range(0,301):
        assert (1+r)*comb(r,r//2)**2<=4**r
        stats['binomial_bounds']+=1


def concentration():
    # Each mode is zero in these Bernoulli examples. Test the conditional
    # antichain bound and its average over the number of unequal copies.
    for n in range(1,9):
        for p0,p1 in product((F(1,5),F(1,3),F(1,2)),repeat=2):
            probabilities=[(p0,p1)[j%2] for j in range(n)]
            mean=F(0)
            for j,p in enumerate(probabilities):
                mean+=2*p*(1-p)
            assert mean>=sum(probabilities)
            def distribution(ps):
                out=[1]
                for p in ps:
                    out=[(out[i]*(1-p) if i<len(out) else 0)+(out[i-1]*p if i else 0)
                         for i in range(len(out)+1)]
                return out
            law=distribution(probabilities)
            unequal=distribution([2*p*(1-p) for p in probabilities])
            assert max(law)<=sum(q*F(comb(i,i//2),2**i) for i,q in enumerate(unequal))
            stats['copy_distributions']+=1
    for n in range(1,9):
        for weights in product((1,2,3),repeat=n):
            sums=Counter({0:1})
            for w in weights:
                sums+=Counter({x+w:v for x,v in sums.items()})
            assert max(sums.values())<=comb(n,n//2)
            stats['antichain_trials']+=1


if __name__=='__main__':
    assert __debug__
    energy((13,17,29,37),9)
    energy((13,17,29,37,41,53),4)
    cuts()
    covers()
    concentration()
    for key,value in sorted(stats.items()):
        print(key,value)
    print('All exact slice checks passed.')

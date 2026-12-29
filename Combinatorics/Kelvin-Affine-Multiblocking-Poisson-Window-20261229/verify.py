"""Exact exceptional binary affine span/absent-hyperplane counts."""
from itertools import product
from fractions import Fraction as F
from collections import Counter

def rank(vs):
    b=[]
    for v in vs:
        for w in b:v=min(v,v^w)
        if v:b.append(v);b.sort(reverse=True)
    return len(b)

checks=0
for n in (1,2,3):
 for m in range(1,6):
    cnt=Counter()
    for seq in product(range(1<<n),repeat=m):
        codim=n-rank([v^seq[0] for v in seq[1:]])
        # An affine hyperplane {x: u.x=b} misses the sample iff all dots
        # agree on the opposite bit, one such hyperplane per nonzero u.
        absent=sum(len({(u&v).bit_count()%2 for v in seq})==1 for u in range(1,1<<n))
        assert absent==(1<<codim)-1
        cnt[codim]+=1;checks+=1
    # Exact deficiency Markov probabilities, after one point affine rank zero.
    p={n:F(1)}
    for _ in range(m-1):
        r=Counter()
        for d,v in p.items():
            r[d]+=v*F(1,1<<d)
            if d:r[d-1]+=v*(1-F(1,1<<d))
        p=r
    assert {d:F(c,(1<<n)**m) for d,c in cnt.items()}=={d:v for d,v in p.items() if v}
print('Exact binary affine-span/absent-hyperplane sequence checks:',checks)

"""Direct finite differences, all incidence words through b=4."""
from pathlib import Path
from fractions import Fraction as Q
from itertools import product,permutations
from math import factorial as fac
from collections import Counter,defaultdict
import runpy
from functools import lru_cache

if not __debug__: raise RuntimeError('Assertions required.')
words=runpy.run_path(str(Path(__file__).with_name('unfiltered.py')))
support=words['support']
positions=words['positions']

@lru_cache(None)
def prime_factors(q):
    z=[]
    while q>1:
        p=next(x for x in range(2,q+1) if q%x==0)
        z.append(p)
        q//=p
    return z

@lru_cache(None)
def group_contrib(D,T):
    all_slots=set((j,i) for j,d in enumerate(D) for i in range(d))
    chosen=[set(enumerate(t)) for t in T]
    assert set.union(*chosen)==all_slots
    r=Counter()
    for mark in chosen:
        other=list(all_slots-mark)
        for mask in range(1<<len(other)):
            allowed=mark|{e for j,e in enumerate(other) if (mask>>j)&1}
            count=sum(t<=allowed for t in chosen)
            assert count
            sign=(-1)**(len(other)-mask.bit_count())
            for p in prime_factors(count): r[p]+=sign
    return r

def direct(b):
    tot=Counter();trials=0
    for a in range(1,b+1):
        ids=tuple(range(a))
        for v in range(1,a+1):
            w=a+1-v
            tally=Counter()
            for P in support(v,w):
                for D in product(range(2,b+2),repeat=a):
                    if sum(D)!=a+b: continue
                    picks=list(product(*map(range,D)))
                    for X,Y in product(positions(P,D,0),positions(P,D,1)):
                        sx=[tuple(sorted(ids,key=lambda j:(P[j][0],X[j][s[j]]))) for s in picks]
                        for Z in product(*map(permutations,Y)):
                            trials+=1
                            by_orders=defaultdict(list)
                            for sx0,s in zip(sx,picks):
                                sy=tuple(sorted(ids,key=lambda j:(P[j][1],Z[j][s[j]])))
                                by_orders[sx0,sy].append(s)
                            for choices in by_orders.values():
                                if all(len({s[i] for s in choices})==D[i] for i in ids):
                                    tally.update(group_contrib(D,tuple(choices)))
            for p,x in tally.items():tot[p]+=Q(x,fac(v)*fac(w))
    print('b',b,'unfiltered templates',trials,'prime:coefficient',
          ','.join(f'{p}:{tot[p]}' for p in sorted(tot) if tot[p]),flush=True)

if __name__=='__main__':
    for b in range(1,5): direct(b)

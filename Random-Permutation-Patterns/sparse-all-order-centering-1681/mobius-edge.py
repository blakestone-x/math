"""Independent signed-edge recursion for all prime-vector coefficients.
Run next to edge-root.py or in a directory adjacent to hierarchy-audit/.
"""
from pathlib import Path
from itertools import permutations, product
from functools import cache
from collections import Counter
import runpy,sys

f=Path(__file__).with_name('edge-root.py')
if not f.exists():
    f=f.parent.parent/'hierarchy-audit'/'edge-root.py'
src=runpy.run_path(str(f))
children,words,before=(src[n] for n in ('children','words','before'))

@cache
def cross(q,t):
    """Include every surviving subset of the joining edge, with its sign."""
    r=Counter()
    for (a,m),freq in branch(q,t).items():
        for v in permutations(m):
            for d in range(1,1<<q):
                u=tuple(x if d&(1<<i) else 0 for i,x in enumerate(v))
                r[a,u] += freq*(-1)**(q-d.bit_count())
    return {k:z for k,z in r.items() if z}

@cache
def branch(q,b):
    """Signed sum over deleting slots on descendant edges only."""
    r=Counter()
    for kid in children(b):
        for chosen in product(*(cross(*x).items() for x in kid)):
            n=0
            wt=1
            seq=[]
            for (a,msg),c in chosen:
                n+=1+a
                wt*=c
                seq.append(msg)
            for root in range(len(seq)+1):
                V=seq[:root]+[(1,)*q]+seq[root:]
                for p in words(tuple(map(len,V))):
                    f=before(p,V,root,1)
                    g=before(p,V,root,-1)
                    m=tuple(sorted(x*y for x,y in zip(f,g)))
                    # A zero entry means deleting or retaining that root slot
                    # gives the same final count with opposite sign.
                    if m[0]:
                        r[n,m]+=wt
    return {k:z for k,z in r.items() if z}

def vector(b):
    factors=Counter()
    for q in range(2,b+2):
        for t in range(b+2-q):
            for ((a,x),c),((z,y),f) in product(branch(q,t).items(),cross(q,b+1-q-t).items()):
                d=sum(i*j for i,j in zip(x,y))
                if d>1:
                    factors[1+a+z,d]+=c*f*d
    primes=Counter()
    for (a,d),mass in factors.items():
        assert mass%a==0
        p=2
        while d>1:
            if d%p==0:
                primes[p]+=mass//a
                d//=p
            else:
                p+=1
    return primes

if __name__=='__main__':
    for b in range(1,1+int(sys.argv[1] if len(sys.argv)>1 else 6)):
        r=vector(b)
        print('b',b,'prime:coefficient',','.join(str(p)+':'+str(r[p]) for p in sorted(r) if r[p]),flush=True)

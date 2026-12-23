"""Stress tests for the two different signs and the omitted horizontal classes."""
from itertools import product
from math import gcd

def exercise(w, labels, p, q, l, r, m, H, J):
    R, U = q+l, r+m
    assert gcd(R,q)==gcd(U,r)==1 and U%p==0
    def base(x):
        return min(x,(-x)%w)
    assert all(-x%w in labels for x in labels)
    pairs = {(x,y) for x,y in product(labels,repeat=2) if base(x)!=base(y)}
    assert labels and len(labels)<p
    f = labels+[labels[0]]*(p-len(labels))
    def key(x,u):
        return f.index(x if u>=0 else -x%w)
    # Exact two-stage coverage is checked by exhaustive fiber factorization.
    sk=set()
    for x,y in pairs:
        one=set()
        for u,v in product(range(-H,H+1),repeat=2):
            one.add(((u+v)%q,(base(x)*u+base(y)*v)%R))
            sk.add((key(x,u),key(y,v)))
        assert len(one)==q*R
    for a,b in sk:
        assert a!=b
        two={((u+v)%r,(a*u+b*v)%U) for u,v in product(range(-J,J+1),repeat=2)}
        assert len(two)==r*U
    proj={(s*u%q,s*v%r,s*k*v%p)
          for u,v,k,s in product(range(H+1),range(-J,J+1),range(p),(-1,1))}
    holes=set(product(range(q),range(r),range(p)))-proj
    exceptional={p*t%r for t in range(-(r//p),r//p+1)}
    assert all(v in exceptional for _,v,_ in holes)
    print(w, p, 'base sums',len({(x+y)%w for x,y in pairs}), 'slope pairs',len(sk),
          'missing projections',len(holes),'out of',q*r*p)

if __name__=='__main__':
    exercise(4,[0,1,3],5,11,2,13,2,9,13)
    exercise(6,[0,1,5,3],5,13,6,19,6,24,31)
    exercise(8,[0,1,7,2,6],7,23,6,347,24,32,235)

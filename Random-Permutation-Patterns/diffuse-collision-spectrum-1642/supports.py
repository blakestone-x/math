"""Independent rank-support calculations for the diffuse-grid theorem.
Use Python 3.10+ with assertions. No floating point arithmetic.
"""
from fractions import Fraction as Q
from itertools import permutations, product
from collections import Counter
from math import comb as B, factorial as F, prod


def independent(n,maxd):
    """Two calculations for independent axes. Compare union sizes after
    hypergeometric updates with the exact beta product integral.
    """
    law=Counter({0:Q(1)})
    for d in range(1,maxd+1):
        nxt=Counter()
        for r,mass in law.items():
            for a in range(n-1):
                # a labels between the endpoints in the new order.
                w=Q(n-a-1,B(n,2))
                for h in range(max(0,a-(n-2-r)),min(a,r)+1):
                    nxt[r+a-h]+=mass*w*Q(B(r,h)*B(n-2-r,a-h),B(n-2,a))
        law=nxt
        assert sum(law.values())==1
        for j in range(n-1):
            # For V the strip-union mass, E(1-V)^l=(2/(l+2))^d.
            e=sum((-1)**i*B(j,i)*Q(2,n-j+i)**d for i in range(j+1))
            assert law[j]==B(n-2,j)*e
    return (n-1)*maxd


def inside(a,b,c,ra,rb,rc):
    # Points in cell a have coordinates (a_j+t)/n for even j and
    # (a_j+1-t)/n for odd j, with a single continuous uniform mark t.
    for j in range(len(a)):
        s=(-1)**j
        x=(a[j],s*ra)
        y=(b[j],s*rb)
        z=(c[j],s*rc)
        if x<z<y or y<z<x:
            return True
    return False


def integral(h,l):
    # Given endpoint mark order, three spacings are uniform on a simplex.
    # E (h dot spacings)^l = 1/binom(l+2,2) times the complete homogeneous
    # polynomial of degree l in the three coordinates of h.
    return sum(h[0]**a*h[1]**b*h[2]**(l-a-b)
               for a in range(l+1) for b in range(l-a+1))/B(l+2,2)


def singular(d):
    n=4
    W={tuple((i+j*t)%n for j in range(d)):2-t
       for i in range(n) for t in range(2)}
    Z=sum(W.values())
    assert all(sum(v for a,v in W.items() if a[j]==q)==Z//n
               for j in range(d) for q in range(n))
    prob=Counter()
    for a,b in product(W,repeat=2):
        for r,s in [(1,3),(3,1)]:
            h=[Q(sum(W[c] for c in W if inside(a,b,c,r,s,t)),Z)
               for t in (0,2,4)]
            for j in range(n-1):
                mix=B(n-2,j)*sum((-1)**l*B(n-2-j,l)*integral(h,j+l)
                                 for l in range(n-1-j))
                prob[j]+=Q(W[a]*W[b],2*Z**2)*mix
    cnt=Counter()
    # Exact enumeration of all mark ranks for a random pair and two
    # further labels, allowing all box collisions and repeated axes.
    for cells in product(W,repeat=n):
        mult=prod(W[a] for a in cells)
        for w in permutations(range(n)):
            j=sum(inside(cells[0],cells[1],cells[i],w[0],w[1],w[i])
                  for i in range(2,n))
            cnt[j]+=mult
    assert sum(cnt.values())==F(n)*Z**n and sum(prob.values())==1
    assert all(Q(cnt[j],F(n)*Z**n)==prob[j] for j in range(n-1))
    print("d",d,"singular spectrum",*(B(n,2)*prob[j] for j in range(n-1)))
    return len(W)**n*F(n)


if __name__=="__main__":
    assert __debug__
    print("independent exact coefficients",sum(independent(n,7) for n in range(2,17)))
    print("singular labeled samples",sum(singular(d) for d in range(2,5)))

"""Integer formal checks for the proposed inverse and rational checks for a simplified proof."""
from fractions import Fraction as F
from math import factorial as fact
from itertools import product

def trig(x,d,n):
    return sum((-1)**k*x**(2*k+d)/fact(2*k+d) for k in range(n+1))
lo,hi=F('.739'),F('.740')
assert trig(lo,0,3)>lo and trig(hi,0,2)<hi
assert trig(lo,1,3)>F('.673') and trig(hi,1,2)<F('.675')
t0,t1=F('.325'),F('.327')
gamma=F(8,25)
assert t1/lo<F('.443')
assert (2-t1)*lo/2>F('.60')
for k,target in [(3,F(1,4)),(4,F(1,15)),(5,F('.012')),(6,F('.002'))]:
    assert (k-t0)*hi**(k-1)/fact(k)<target
assert hi/(5-t1)<gamma/2
assert F('.002')/(1-gamma/2)<F('.0024')
assert F('.012')+F('.0024')<F('.015')
assert F(1,4)+F(1,15)+F('.015')<F(1,3)
assert F('.658')>F('.443')/(1-gamma)
assert F('.673')-(1-gamma)/3>F('.443')
assert F('.012')*(1/gamma+1/gamma**2)/(1-F(1,16))==F('.165')
assert F('.065')*gamma**2>F('.0048')
assert F('.230')>F('.443')*gamma/(1-gamma)
print('Simplified rational inequalities passed.')
# Compute polynomials G for every binary word directly from D, independent of the claimed inverse.
N=10
G={():[F(1)]}
for n in range(1,N+1):
    for w in product((0,1),repeat=n):
        ys={w[:i]+w[i+1:] for i in range(n)}
        G[w]=[F(1)]+[-sum(G[y][j] for y in ys)/(j+1) for j in range(n)]
        # Check the formal product H G coefficient by coefficient, with H from the endpoint formula.
        poly=G[w].copy()
        for k in range(1,n+1):
            if w[k-1]!=w[0]:continue
            sign=(-1)**sum(z!=w[0] for z in w[:k])
            for j,coeff in enumerate(G[w[k:]]):
                poly[k+j]+=sign*coeff/fact(k)
                poly[k+j-1]-=sign*coeff/fact(k-1)
        assert not any(poly), (w,poly)
    actual_mean=[sum(G[w][j] for w in product((0,1),repeat=n))/2**n for j in range(n+1)]
    expected=[F((-1)**j*fact(n+1),2**j*fact(j)*fact(n+1-j)) for j in range(n+1)]
    assert actual_mean==expected
print('Inverse product and binary mean passed through length',N,'for',len(G)-1,'nonempty words.')

"""Independent interval and combinatorial diagnostics for 2099."""
from fractions import Fraction as F
from itertools import product
from math import factorial, isqrt
def at(d):
    s = [F((-1)**k, (2*k+1)*d**(2*k+1)) for k in range(38)]
    return sum(s), sum(s[:-1])
L,U=at(5); l,u=at(239)
pi=(16*L-4*u,16*U-4*l)
scale=10**28
def enc(z,w):
    return F(z*scale//1,scale),-F(-w*scale//1,scale)
pi=enc(*pi)
def cs(t):
    # 0 <= t < 1, monotone; parity bound on the alternating tail.
    def approx(x,N):
        return sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(N+1))
    return enc(approx(t*pi[1],25),approx(t*pi[0],24))
def add(*xs):
    return sum(x[0] for x in xs),sum(x[1] for x in xs)
def neg(x):return -x[1],-x[0]
def mul(x,y):
    pr=[i*j for i in x for j in y]
    return min(pr),max(pr)
def sq(x):return mul(x,x)
def rt(x):
    assert x[0]>0
    return F(isqrt(x[0]*scale**2//1),scale), F(1+isqrt(x[1]*scale**2//1),scale)
def fixed(x):return (F(x),F(x))
def solve(y,c):
    return add(rt(add(sq(c),y,fixed(-1))),neg(c))
def length(x,y,z):
    return add(sq(x),sq(y),mul(fixed(-2),mul(mul(x,y),z)))
orders=residuals=classes=0
for h in list(range(7,40,2))+[57,89,123,201]:
    m=h//2
    c=cs(F(1,h))
    a=fixed(1)
    cos=[cs(F(2*k,h)) for k in range(m+1)]
    D=length(a,a,cos[m])
    L=length(a,a,cos[m-1])
    r=solve(L,c)
    B=length(a,r,cos[m-1])
    M=mul(sq(r),D)
    assert D[0]>L[1] and L[0]>B[1] and B[0]>M[1] and M[0]>1
    for k,z in enumerate(cos[:m-1]):
        assert length(a,a,z)[1]<M[0]
        assert length(a,r,z)[1]<M[0]
        residuals+=2
    # Test non-junction intermediate boundaries with P at angle 0.
    # Evaluate assigned P-neighbor distances on 23 rays per side.
    for R in (L,add(mul(fixed(F(2,3)),L),mul(fixed(F(1,3)),D))):
        r0=solve(R,c)
        assert mul(sq(r0),D)[1]<R[0]
        prev=None
        for j in range(1,24):
            p=F(j,24*h)
            y=solve(R,cs(p))
            assert y[1]<r0[0]
            near=length(a,y,neg(cs(F(2,h)-p)))
            far=length(a,y,neg(cs(F(2,h)+p)))
            if R==L: assert B[1]<far[0] and near[1]<L[0]
            if prev:
                assert prev[0][1]<near[0] and prev[1][0]>far[1]
            prev=(near,far)
            classes+=1
    orders+=1
print("Orders, strict lower classes, off-axis arc directions:",orders,residuals,classes)

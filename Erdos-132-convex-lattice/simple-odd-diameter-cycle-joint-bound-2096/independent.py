"""Independent interval and combinatorial diagnostics for 2096."""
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
classes=0;choices=0
for h in list(range(7,40,2))+[57,89,123,201]:
    m=h//2
    c=cs(F(1,h))
    a=fixed(1)
    cos=[cs(F(2*k,h)) for k in range(m+1)]
    D=length(a,a,cos[m])
    L=length(a,a,cos[m-1])
    r=solve(L,c)
    B=length(a,r,cos[m-1])
    q=solve(B,c)
    assert 0<q[0]<q[1]<r[0]<r[1]<1
    assert B[1]<L[0]<L[1]<D[0]
    # Exceptional offsets have equalities by their defining equations.
    for i,x in enumerate((a,r,q)):
        for j,y in enumerate((a,r,q)):
            if i>j:continue
            for k,z in enumerate(cos):
                if not i and ((j<2 and k>=m-1) or k==m): continue
                assert length(x,y,z)[1]<B[0]
                classes+=1
    if h>15:continue
    # Generate all proper subsets without assuming their cardinalities.
    for S in range((1<<h)-1):
        m1=m2=m3=0
        for i in range(h):
            m1+=1
            m2+=1+2
            m3+=2+bool(S>>((i+m)%h)&1)+bool(S>>((i-m)%h)&1)
        n=2*h+S.bit_count()
        assert 2*m2+3*m3==6*n and 5*min(m2,m3)<6*n and m2>n
        choices+=1
print("Strict lower-offset intervals, proper subsets:",classes,choices)
rows=0
# Half-units spent: 0,1 (chord),2 (mixed).
for x,u,y,v in product((0,1),repeat=4):
    for L,R,s in product(range(3), range(3),range(4)):
        if L==1 and not u or R==1 and not v:continue
        if s==0 and (L==2 and not x*u or R==2 and not y*v):continue
        # Baseline times six is 6+2(x+y)+(u+v)+8s.
        A=6+2*(x+y)+u+v+8*s-3*(L+R)
        assert 5*A>=2*(4-x-y-u-v+s)
        if not A: assert x*u*y*v==1 and s==0 and L==R==2
        rows+=1
print("Admissible local profiles:",rows)

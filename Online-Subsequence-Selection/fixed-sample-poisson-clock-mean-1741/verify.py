"""Exact diagnostics: characteristic coefficients and two finite Bellman clocks.
Python 3.10+, standard library only. No floating-point operations.
"""
from fractions import Fraction as F
if not __debug__:
    raise SystemExit("enable assertions")

# Truncate Q[sqrt(2)][v] at degree two. y is an extra polynomial variable.
# v = 1/z. Records have keys (power of sqrt(2) mod 2, power of v).
def term(a=1, r=0, p=0):
    return {(r,p):F(a)} if a else {}
def add(*A):
    C={}
    for a in A:
        for k,x in a.items():
            C[k]=C.get(k,F(0))+x
    return {k:x for k,x in C.items() if x}
def mul(*A):
    C=term()
    for a in A:
        C=add(*(term(x*y*2**((r+s)//2),(r+s)%2,p+q)
                for (r,p),x in C.items() for (s,q),y in a.items() if p+q<=2))
    return C
def check():
    H=add(term(F(1,2),1),term(F(1,12),0,1))
    B=[term(),add(term(-1,1),term(F(1,6),0,1),term(F(1,144),1,2)),
       term(F(1,12),0,2)]
    def eval_at_H(c):
        return add(*(mul(d,*([H]*i)) for i,d in enumerate(c)))
    assert all(p==2 for r,p in eval_at_H(B))
    def integral(c):
        return add(*(mul(term(F(4,i+1)),d,*([H]*(i+1)))
                     for i,d in enumerate(c)))
    G=[add(x,mul(y,term(-1,0,1))) for x,y in zip(B+[{}],[{}]+B)]
    got=integral(G)
    assert got==add(term(1,1),term(F(-1,6),0,1),term(F(-1,144),1,2))
    print('Poisson trial integral coefficients (sqrt parity,degree):',
          sorted(got.items()))

def grid(n,p,L,upper):
    """Outward-rounded fixed-horizon upper or lower value, uniform costs
    conditional on availability p per tick. Left or right sum in remaining
    budget, not consumed budget. Ties give zero integrand.
    """
    assert 0<=p<=1
    D=1<<46
    a=[0]*(L+1)
    num,den=p.numerator,p.denominator*L
    rnd=den-1 if upper else 0
    off=int(upper)
    for t in range(n):
        b=[0]*(L+1)
        l=off
        region=0
        for i in range(1,L+1):
            region+=a[i-1+off]
            cut=a[i]-D
            while l<i+off and a[l]<=cut:
                region-=a[l]
                l+=1
            gain=region-(i+off-l)*cut
            if L<=32:
                assert gain==sum(max(0,a[j]-cut) for j in range(off,i+off))
            b[i]=a[i]+(num*gain+rnd)//den
            assert b[i]>=b[i-1] and b[i]>=a[i]
        a=b
    return F(a[-1],D)

def bounds():
    for p in (F(1),F(2,5),F(3,71)):
        for u in (False, True):
            grid(100,p,32,u)
    print('direct grid sum checks:',3*2*100*32)
    print('n, fixed interval, Poisson interval, difference interval (scale 10^6)')
    def band(x):
        a,b=x
        assert a<=b
        return int(a*10**6//1),int(-((-b*10**6)//1))
    N=1024
    L=2048
    for n in (1,2,4,8,16,32):
        p=F(n,N)
        v=grid(n,F(1),L,False),grid(n,F(1),L,True)
        w=grid(N,p-p*p/2,L,False),grid(N,p,L,True)
        if n==1: assert v[0]<=1<=v[1]
        if n==2: assert v[0]<=F(3,2)<=v[1]
        d=v[0]-w[1],v[1]-w[0]
        assert 0<d[0]<=d[1]
        print(n,band(v),band(w),band(d),flush=True)

if __name__=='__main__':
    check()
    bounds()
    print('PASS')

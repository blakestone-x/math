"""Finite checks for the large-prime refinement. Standard Python."""
from functools import lru_cache
from fractions import Fraction as F
from math import gcd, prod

@lru_cache(None)
def divisors(n):
    return tuple(d for d in range(1,n+1) if n%d==0)

@lru_cache(None)
def c(n,r):
    # Partition all nth roots by exact order.
    return int(r%n==0)*n-sum(c(d,r%d) for d in divisors(n) if d<n)

def mob(n):
    return (-1)**sum(1 for d in divisors(n) if len(divisors(d))==2) # squarefree n only

def moment(q,r,j):
    return sum(F(c(d,r%d),d**(2*j+1)) for d in divisors(q))

count=0
for q in range(2,25):
    for r in range(q):
        for P in (2,3,5,6,15,30,35,77):
            if gcd(q,P)!=1: continue
            a=r+q*((1-r)*pow(q,-1,P)%P)
            assert a%q==r and a%P==1
            for n in divisors(P):
                for d in divisors(q):
                    assert c(d*n,a%(d*n))==c(d,r%d)*mob(n)
            for j in range(4):
                base=moment(q,r,j)
                refined=moment(q*P,a,j)
                factor=prod(1-F(1,p**(2*j+1)) for p in divisors(P)
                            if len(divisors(p))==2)
                assert 0<refined==base*factor
                count+=1
print("PASS:",count,"exact CRT-refined kernel coefficients.")

checks=0
for P in (1,2,15,30,210,2310,30030):
    D=divisors(P)
    coprime=0
    for Y in range(1,301):
        coprime+=int(gcd(Y,P)==1)
        assert coprime==sum(mob(n)*(Y//n) for n in D)
        assert abs(sum(F(mob(n),n) for n in D if n<=Y))<=2
        checks+=1
print("PASS:",checks,"finite floor cancellations and truncated constant bounds.")

# Uniform kernel envelope and margin algebra; delta is scale-free after dividing by it.
assert 2+6+2<=10
assert sum(F(1,n**3) for n in range(1,4))+F(1,18)<=2
count=0
for q in range(2,65):
    C=moment(q,0,0)
    for r in range(q):
        A=moment(q,r,0)
        assert 0<A<=C
        crossing=1/(A+C)
        for L in (0,crossing/2,crossing,2*crossing):
            assert max(A*L,1-C*L)>=A/(A+C)
        # w=delta=1; padded raw count removes half the guaranteed excess.
        eps=F(1,4)/(A+C)
        assert A/(A+C)-2*A*eps==A/(2*(A+C))
        count+=1
print("PASS:",count,"positive class constants and half-margin identities.")

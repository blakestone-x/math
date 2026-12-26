from fractions import Fraction as F

# Unnormalized numerator of the sampled Fejer gain.
def gain(N,H,k):
    k %= N
    return sum(max(0,H+1-abs(k+l*N)) for l in (-1,0,1))

n_lift=n_color=n_band=0
for N in range(3,33):
    assert gain(N,N,0)==N+3
    for r in range(1,6):
        for H in range(1,N):
            for k in range(N):
                assert gain(r*N,r*(H+1)-1,r*k)==r*gain(N,H,k)
                n_lift+=1

for N in range(2,11):
    for bits in range(1,2**N):
        S=[i for i in range(N) if bits>>i & 1]
        for h in range(1,2*N):
            # Half-open arc length h/(2N).
            count=max(sum(2*((v-u)%N)<h for v in S) for u in S)
            for r in range(max(1,count),5):
                L=[x+j*N for j in range(r) for x in S]
                A=L+[x+r*N for x in L]
                assert all(2*(A[i+r]-A[i])>=h for i in range(len(L)))
                n_color+=1

for k in [F(101,100),F(187,100),F(2),F(3),F(100)]:
    rho=(1-1/k)/8
    for r in range(1,17):
        f0=-((-2*r)//rho)
        for f in range(f0,f0+101):
            for F0 in (f,r*f):
                T=F(F0,r)
                J=(1-4*rho)*T//2
                b=rho*T//1
                d=r*(J+b)
                m=d+b
                assert b>=2 and d+m<=(1-rho)*F0 and 2*m<=F0
                assert 2*d>=r*(2*J+1)
                n_band+=1

# Exact cyclotomic calculation with omega=exp(2*pi*i/128).
# A term a*omega^j is represented by a pair (a,j), then reduced
# modulo X^64+1. All amplitudes use integer real and imaginary parts.
def reduce128(terms):
    v=[0]*64
    for a,j in terms:
        v[j%64]+=a*(-1 if j%128>=64 else 1)
    return v
N,r,f,d,m=128,2,48,20,22
S=list(range(3,N,8))
A={x:[(i+1,0),(2-i,32)] for i,x in enumerate(S)}
n_lifted_tests=0
for x in S:
    for l in range(-d,d+1):
        lhs=reduce128((len(S)*a,j-l*x) for a,j in A[x])
        rhs=reduce128((a,j-k*x-(l-k)*u)
            for k in range(len(S)) for u in S for a,j in A[u])
        assert lhs==rhs
        n_lifted_tests+=1
print(n_lift,n_color,n_band,n_lifted_tests)

from math import gcd, isqrt

def norm(z,m):
    z %= m
    return min(z,m-z)

def spread(m,a):
    assert gcd(a,m)==1
    return min(j+norm(a*j,m) for j in range(1,m//2+1))

even=odd=plus2=0
for t in range(2,101):
    r=2*t
    N=(r*r+1)//2
    m=N+1
    for n in (N,N+1,N+2):
        assert isqrt(2*n)==r
    a=2*t-1 if gcd(2*t-1,m)==1 else 2*t+1
    assert spread(m,a)==r-1
    even+=1
    if t%2==0:
        assert spread(N+2,(N+2)//2-t)==r
        plus2+=1
    r+=1
    N=(r*r+1)//2
    m=N+1
    for n in (N,N+1,N+2):
        assert isqrt(2*n)==r
    if t%3!=1:
        assert spread(m,2*t+1)==r-1
        odd+=1
    else:
        assert spread(N+2,(2*t*t+4)//3)==r
        plus2+=1
print("exact linear lower constructions",even,"even at one extra,",odd,"odd at one extra,",plus2,"at two extra")

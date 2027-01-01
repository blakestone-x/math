"""Integer enclosures of harmonics and remainder multipliers."""
from localize import I,Box,k,z,pi,S,comb,factorial,below,above,absbox,lru_cache,dec,units
from symmetric import coef,lam
@lru_cache(None)
def polynomial(p,l):
    # Coeff of x^l in F_p(1/(M(1-x)^2)). Expand in u=1-1/M.
    # Terms through r=50 where r is the power of z=k^2/4.
    assert 0<=p<=6 and 0<=l<=18
    out=[I(0) for j in range(52)]
    for r in range(p,51):
        v=(-1)**(r-p)*z**r*comb(2*r+1+l,l)/(factorial(r-p)*factorial(r+p)*(r+1))
        for j in range(r+2):out[j]+=v*((-1)**j*comb(r+1,j))
    assert 2*4**51*comb(121,18)*S<factorial(51)**2
    return out

def cf(p,l,u):
    assert 0<=u.a<=u.b<S
    v=I(0)
    for a in reversed(polynomial(p,l)):v=a+u*v
    return v+Box(-1,1)

def mean_cf(l,u):
    a=polynomial(0,l)[:]
    a[0]-=lam*(l+1)
    a[1]+=lam*(l+1)
    if l==0:a[0]+=lam
    v=I(0)
    for t in reversed(a):v=t+v*u
    return v+Box(-1,1)

def envelope(p,u,Q):
    C=cf(p,1,u)
    above(C,0)
    b=cf(p,2,u)/C
    above(b,0)
    d=cf(p,3,u)/C
    tail=sum(absbox(cf(p,l,u))*Q**(l-4) for l in range(4,19))
    R=I(2)/5
    tail+=2000*Q**15/R**19/(1-Q/R)
    return C,b,d,tail/C

def limits():
    u=Box(0,(I(4)/1000).b)
    Q=I(71)/1000
    for j in range(1,7):print(j,*envelope(j,u,Q))
    R=I(2)/5
    cost=sum(absbox(mean_cf(l,u))*Q**(l-4)for l in range(4,19))
    cost+=2000*Q**15/R**19/(1-Q/R)
    print("mean cost",cost)
    below(cost,82,10)
    below(mean_cf(0,u),-1318,10**9)
    below(mean_cf(2,u),1,10**5)
    mean_cf(3,u).inside(0,1972,1000)

if __name__=='__main__':
    limits()


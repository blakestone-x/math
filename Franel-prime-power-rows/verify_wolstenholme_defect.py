"""Exact diagnostic replay for the second signed Franel defect digit.

Python stdlib only. The two big primes use one literal short row, not p**2 rows.
"""
from fractions import Fraction
from math import isqrt


def prime(p):
    return p>1 and all(p%d for d in range(2,isqrt(p)+1))


def strip(n,p):
    assert n>0
    s=0
    while n%p==0:
        s,n=s+1,n//p
    return s,n


def H(K,j,p,d):
    m=p**d
    return sum(pow(k,-j,m) for k in range(1,K) if k%p)%m


def eta_from_short(p):
    h=H(p,2,p,3)
    assert h%p==0
    return h//p


def P(r,p,d=2):
    m=p**d
    return -r*(r-1)*(r+1)*(2-3*r)*pow(24,-1,m)%m


def short_certificate(p, target):
    assert prime(p)
    mod=p**6
    S2=S3=S4=1
    w=1
    h2=0
    for k in range(1,p):
        inv=pow(k,-1,mod)
        h2=(h2+inv*inv)%(p**3)
        w=w*(1-p*inv)%mod
        w2=w*w%mod
        S2=(S2+w2)%mod
        S3=(S3+w2*w)%mod
        S4=(S4+w2*w2)%mod
    assert w==1
    # Independent first-harmonic evaluation by exact reflection pairs.
    h1=sum(p*pow(k*(p-k),-1,p**4) for k in range(1,(p+1)//2))%(p**4)
    eh2,eh1,digit=target
    assert h2==eh2 and h1==eh1
    assert h2//(p*p)==digit and h2%(p*p)==0
    assert h1%p**2==0 and (-2*(h1//p**2))%p**2==h2//p
    for r,S in zip((2,3,4),(S2,S3,S4)):
        assert S%p==0
        x=((1-p*r)*(S//p)-(1-r))%(p**5)
        assert x%p**3==0 and x//p**3==P(r,p)*(h2//p)%p**2
    print(f"p={p}: η*/p = {digit} mod p; exact signed bottom-row replay passed.")
    return 7


def low_harmonics(p):
    check=0
    ep=eta_from_short(p)
    for s in (1,2):
        K=p**s
        for u in (1,2,3):
            k=u*K
            v=H(k,2,p,3*s)
            assert v%K==0
            assert v//K*pow(u,-1,p**(2*s))%p**2==ep
            assert H(k,3,p,2*s)==0 and H(k,4,p,s)==0
            check+=3
        if p<=13:
            v=H(p*K,2,p,3*s+1)
            assert v%p**(s+1)==0
            assert (v//p**(s+1)-H(K,2,p,3*s)//K)%p**(2*s)==0
            check+=2
    m=p**2
    b=t=A=prefix=elem=0
    for k in range(1,p):
        x=pow(k,-1,m)
        b=(b+x*x)%m
        t=(t+b*x)%m
        A=(A+x*x*elem)%p
        elem=(elem+x*prefix)%p
        prefix=(prefix+x)%p
    assert A==0 and t==(-3*pow(2,-1,m)*ep)%m
    check+=2
    return check


def row_mod(p,q,d):
    N,m=p**q,p**d
    w=1
    yield w
    for k in range(1,N):
        s,u=strip(k,p)
        w=w*(1-p**(q-s)*pow(u,-1,m))%m
        yield w
    assert w==1


def corrected(p,q,r,d):
    S=sum(pow(w,r,p**(d+q)) for w in row_mod(p,q,d+q))%p**(d+q)
    assert S%p**q==0
    return (1-p**q*r)*(S//p**q)%p**d


def literal_level_checks(p,q):
    c=0
    for r in (-5,-2,-1,0,1,2,3,4,7):
        m=p**(3*q+2)
        d=(corrected(p,q,r,3*q+2)-corrected(p,q-1,r,3*q+2))%m
        assert d%p**(3*q)==0
        assert d//p**(3*q)==(P(r,p)*eta_from_short(p))%p**2
        c+=2
    return c


def coeffs(p,q,d,n):
    # Compute the exact p-adic exponential coefficients of the full signed row.
    M=p**(d+q)
    coeff=[0]*(n+1)
    fval=[0]*(n+1)
    fi=[1]*(n+1)
    fu=1
    for j in range(1,n+1):
        s,u=strip(j,p); fval[j]=fval[j-1]+s
        fu=fu*u%M; fi[j]=pow(fu,-1,M)
    logs=[]
    for j in range(1,2*(d+q)+1):
        s,u=strip(j,p)
        if j-s<d+q:
            logs.append((j,(-1 if j%2==0 else 1)*p**(j-s)*pow(u,-1,M)))
    for w in row_mod(p,q,d+q):
        x=(w-1)//p
        L=sum(v*pow(x,j,M) for j,v in logs)%M
        assert L%p==0
        L//=p
        for j in range(n+1):
            if j-fval[j]<d+q:
                coeff[j]=(coeff[j]+p**(j-fval[j])*pow(L,j,M)*fi[j])%M
    assert all(x%p**q==0 for x in coeff)
    coeff=[x//p**q for x in coeff]
    return [(y-p**q*x)%p**d for x,y in zip([0]+coeff,coeff)]


def complete_coefficient_checks():
    c=0
    for p,q in ((7,1),(7,2),(11,1),(11,2),(13,1)):
        d=3*q+2; n=2*(d+q+2)
        x,y=coeffs(p,q,d,n),coeffs(p,q-1,d,n)
        gap=[(a-b)%p**d for a,b in zip(x,y)]
        assert all(g%p**(3*q)==0 for g in gap)
        # P=r(r-1)(r+1)(3r-2)/24 = (3r^4-2r^3-3r^2+2r)/24.
        e=eta_from_short(p)*pow(24,-1,p*p)
        expected=[e*z%(p*p) for z in (0,2,-3,-2,3)]+[0]*(n-4)
        assert [g//p**(3*q) for g in gap]==expected
        c+=len(gap)
    return c


def shape(p,J,r):
    m=p**3
    c2=Fraction(-r*(r-1)*(r+1),12)
    val=c2*(1-Fraction(3*r,2))
    def mod(x):
        return x.numerator*pow(x.denominator,-1,m)%m
    out=mod(val)
    q,_=strip(J,p)
    for j,w in enumerate(row_mod(p,q,3),1):
        if j==J:
            break
        y=Fraction(J,j)
        f=(1-(1-y)**r)/y
        g=(1+Fraction(r-1,2)*y)*f-r
        K=c2*(f-r)+Fraction(r,2)*((1-y)*g/y**2-c2)
        out=(out+pow(w,r,m)*mod(K))%m
    return out


def main():
    primes=(7,11,13,17,19)
    a=sum(low_harmonics(p) for p in primes)
    b=sum(literal_level_checks(p,q) for p in primes for q in (1,2))
    b+=sum(literal_level_checks(p,3) for p in (7,11,13))
    c=complete_coefficient_checks()
    d=0
    for p in primes:
        for j in (1,2):
            for r in (-3,-1,2,3,8):
                assert shape(p,p**j,r)==P(r,p,3)
                d+=1
    e=short_certificate(16843,(3835443494480,48177927432085881,13520))
    e+=short_certificate(2124679,(2258507276080677505,7789974034231319599150893,500305))
    print(f"{a} harmonic, {b} row, {c} whole-coefficient, {d} limit-shape, {e} named-prime checks passed.")


if __name__=="__main__":
    main()

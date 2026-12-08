"""Exact bounded replay for the normalized cubic Franel limit.

Python standard library. Full-row path is independent of the Abel packets.
A separate diagnostic compares all coefficients of small normalized increments.
"""
from fractions import Fraction
from functools import lru_cache
from math import comb


def strip(n,p):
    assert n > 0
    s = 0
    while n % p == 0:
        n //= p
        s += 1
    return s,n


def residue(x,p,h):
    x = Fraction(x)
    return x.numerator*pow(x.denominator,-1,p**h)%(p**h)


def valuation_bound(x,p,h):
    x = Fraction(x)
    return x == 0 or strip(abs(x.numerator),p)[0]-strip(x.denominator,p)[0] >= h


def div_y(x, ynum, yden, p, d, precision):
    """Divide modular x by y=ynum/yden of p-order d, returning precision digits."""
    assert x%p**d == 0
    sd,u = strip(ynum,p)
    td,v = strip(yden,p)
    assert sd-td == d
    mod = p**precision
    return (x//p**d)*v*pow(u,-1,mod)%mod


def psi(x,r,e,p,h):
    """Teichmüller exponent e and integer p-adic coordinate r, mod p^h."""
    order = p**(h-1)
    if x%p == 1:
        return pow(x,r,p**h)
    exp = r+order*((e-r)%(p-1))  # order=1 mod p-1
    return pow(x,exp,p**h)


def choose_row(N,literal=False):
    if literal:
        yield from ((-1 if k%2 else 1)*comb(N-1,k) for k in range(N))
        return
    u = 1
    yield u
    for k in range(1,N):
        u = -u*(N-k)//k
        yield u


@lru_cache(None)
def harmonic(K,j,p,h):
    mod = p**h
    return sum(pow(i,-j,mod) for i in range(1,K) if i%p)%mod


def eta(p,h):
    h2 = harmonic(p**h,2,p,2*h)
    assert h2%p**h == 0
    return h2//p**h


def kernel(J,j,r,e,p,h):
    sj,u = strip(j,p)
    sJ,a = strip(J,p)
    d = sJ-sj
    extra = h+3*d
    mod = p**extra
    y = a*p**d*pow(u,-1,mod)%mod
    num = (1-psi((1-y)%mod,r,e,p,extra))%mod
    f = div_y(num,J,j,p,d,h+2*d)
    mid = p**(h+2*d)
    g = ((1+(r-1)*y*pow(2,-1,mid))*f-r)%mid
    G = div_y(g,J**2,j**2,p,2*d,h)
    low = p**h
    c2 = -r*(r-1)*(r+1)*pow(12,-1,low)%low
    return (c2*(f-r)+r*pow(2,-1,low)*((1-y)*G-c2))%low


def V(p,a,e,h,r):
    J = a*p**(h-1)
    mod = p**h
    c2 = -r*(r-1)*(r+1)*pow(12,-1,mod)%mod
    out = c2*(1-3*r*pow(2,-1,mod))
    for j,b in enumerate(choose_row(J),1):
        if j<J:
            out += psi(b,r,e,p,h)*kernel(J,j,r,e,p,h)
    return out%mod


def fast_row(N,p,precision):
    """Consecutive-ratio modular signed row, allowing either row parity."""
    mod = p**precision
    s,a = strip(N,p)
    u = 1
    yield u
    for k in range(1,N):
        j,v = strip(k,p)
        assert j<=s
        y = a*p**(s-j)*pow(v,-1,mod)%mod
        u = u*(1-y)%mod
        yield u
    assert u == (-1 if N%2==0 else 1)%mod


def corrected(p,a,e,q,r,precision,literal=False):
    P,mod = p**q,p**precision
    N = a*P
    assert N <= 78125 or (not literal and N <= 390625)
    bases = choose_row(N,True) if literal else fast_row(N,p,precision+q)
    S = sum(psi(b,r,e,p,precision+q) for b in bases)%(P*mod)
    assert S%P == 0
    return (1-N*r)*(S//P)*pow(a,-1,mod)%mod


def E(p,a,e,q,h,r,literal=False):
    v = (corrected(p,a,e,q,r,3*q+h,literal)-corrected(p,a,e,q-1,r,3*q+h,literal))%p**(3*q+h)
    assert v % p**(3*q) == 0
    return v//p**(3*q)


def harmonic_and_packet_checks():
    c = 0
    for p in (5,7,11):
        for h in (1,2,3):
            m = p**h
            for k in {p, 2*p, m, 2*m, p+m, 13*p}:
                s,u=strip(k,p)
                t,v=strip(k+m,p)
                H2 = Fraction(harmonic(k,2,p,2*max(s,t)+2*h),k)
                H2new = Fraction(harmonic(k+m,2,p,2*max(s,t)+2*h),k+m)
                H1 = Fraction(harmonic(k,1,p,2*max(s,t)+2*h),k*k)
                H1new = Fraction(harmonic(k+m,1,p,2*max(s,t)+2*h),(k+m)**2)
                assert valuation_bound(H2-H2new,p,h)
                assert valuation_bound(H1-H1new,p,h)
                assert residue(H2,p,min(s,h)) == eta(p,h)%p**min(s,h)
                assert residue(H1,p,min(s,h)) == -eta(p,h)*pow(2,-1,p**min(s,h))%p**min(s,h)
                c += 4
            # Two parts of F(k) separated into the coefficient of c2*r and of c3.
            if h <= 2 or p == 5:
                S1=S2=0
                B=0
                mod=p**(3*h)
                for k in range(1,m+1):
                    if k%p:
                        B=(B+pow(k,-2,mod))%mod
                        S1+=B*pow(k,-1,mod)
                        S2+=pow(k,-3,mod)
                    else:
                        S1+=residue(Fraction(B,k)-Fraction(harmonic(k,1,p,3*h),k*k),p,h)
                assert S1%p**(h-1) == S2%p**(h-1) == 0
                c += 2
    return c


def full_row_checks():
    c=0
    cases = [
        (5,1,0,1,2),(5,1,0,2,4),(5,1,0,3,6),
        (7,1,0,1,2),(7,1,0,2,4),(11,1,0,1,2),
        (5,2,2,1,2),(5,2,2,2,4),(5,3,1,2,4),
        (7,2,4,1,2),(7,5,3,1,2),(7,4,2,2,4),
        (11,10,8,1,2),(13,9,2,1,2),
    ]
    for p,a,e,h,q in cases:
        mod=p**h
        ints=(e,e+p-1,e+2*(p-1),e-(p-1),-1,0,1,2)
        if p**q*a>6000:
            ints=ints[:4]
        for r in set(ints):
            small=V(p,a,e,h,r)
            assert small == V(p,a,e,h+1,r)%mod
            assert E(p,a,e,q,h,r) == a**3*eta(p,h)*small%mod
            c += 2
            if p**q*a<=1300:
                assert E(p,a,e,q,h,r,True) == E(p,a,e,q,h,r)
                c += 1
    # A 5-adic limit root has 84 mod 125: v5(r+1)=1, so use precision 4.
    assert V(5,1,0,4,84)==0
    assert V(5,1,0,4,84+25)!=0
    groups=[0,0,0]
    for j,b in enumerate(choose_row(125),1):
        if j<125:
            i=strip(j,5)[0]
            groups[i]=(groups[i]+psi(b,84,0,5,4)*kernel(125,j,84,0,5,4))%625
    assert groups==[0,0,0]
    # q >= 6 transfers this digit from the limit by the coefficientwise quotient.
    for q in (3,4,5):
        assert E(5,1,0,q,4,84)==0
    assert E(5,1,0,2,4,109)==0 and E(5,1,0,2,4,84)==375
    return c+10


@lru_cache(None)
def log_terms(p,precision):
    mod=p**precision
    terms=[]
    for j in range(1,2*precision+1):
        s,u=strip(j,p)
        if j-s<precision:
            terms.append((j,(-1 if j%2==0 else 1)*p**(j-s)*pow(u,-1,mod)))
    return terms


def analytic_coeffs(b,e,p,precision,degree):
    mod=p**precision
    root=pow(b,p**(precision-1),mod)
    principal=b*pow(root,-1,mod)%mod
    d=(principal-1)//p
    log=sum(coef*pow(d,j,mod) for j,coef in log_terms(p,precision))%mod
    assert log%p==0
    log//=p
    char=pow(root,e,mod)
    out=[char]
    facunit=1
    facval=0
    for j in range(1,degree+1):
        s,u=strip(j,p)
        facunit=facunit*u%mod
        facval+=s
        out.append(0 if j-facval>=precision else
                   char*p**(j-facval)*pow(log,j,mod)*pow(facunit,-1,mod)%mod)
    return out


def corrected_coeffs(p,a,e,q,precision,degree):
    P,N=p**q,a*p**q
    rawmod=p**(q+precision)
    mod=p**precision
    total=[0]*(degree+1)
    for b in fast_row(N,p,q+precision):
        c=analytic_coeffs(b,e,p,q+precision,degree)
        total=[(x+y)%rawmod for x,y in zip(total,c)]
    assert all(x%P==0 for x in total)
    total=[(x//P)*pow(a,-1,mod)%mod for x in total]
    return [(x-N*prior)%mod for x,prior in zip(total,[0]+total)]


def increments_coeffs(p,a,e,q,h,degree):
    prec=3*q+h
    big,small=(corrected_coeffs(p,a,e,j,prec,degree) for j in (q,q-1))
    d=[(x-y)%p**prec for x,y in zip(big,small)]
    assert all(x%p**(3*q)==0 for x in d)
    return [x//p**(3*q) for x in d]


def coefficient_checks():
    c=0
    for p,a,e,h,q in ((5,1,0,1,2),(5,1,0,2,4),(5,2,2,1,2),(7,3,1,1,2)):
        degree=2*(4*(q+1)+h+2)
        s= increments_coeffs(p,a,e,q,h,degree)
        t= increments_coeffs(p,a,e,q+1,h,degree)
        assert s==t
        c+=degree+1
        for r in (-2,-1,0,1,2,e+p-1):
            assert sum(x*pow(r,j,p**h) for j,x in enumerate(s))%p**h==a**3*eta(p,h)*V(p,a,e,h,r)%p**h
            c+=1
    return c


def main():
    a=harmonic_and_packet_checks()
    b=full_row_checks()
    c=coefficient_checks()
    print(f"{a} exact harmonic/packet checks, {b} smaller-row/large-row and recovery checks, and {c} complete coefficient/evaluation checks.")


if __name__ == "__main__":
    main()

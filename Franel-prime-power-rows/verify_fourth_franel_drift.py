"""Bounded exact replay for the fourth ordinary Franel defect digit.

No row of length >p at either named large prime. Small full-row comparisons
are diagnostics only (their etas need not be divisible by p).
"""
from functools import lru_cache
from math import isqrt, prod


def split(n,p):
    s=0
    while n%p==0:
        s,n=s+1,n//p
    return s,n


def weights_raw(N,p,h):
    q,a=split(N,p)
    mod=p**h
    b=1
    yield b
    for k in range(1,N):
        s,u=split(k,p)
        b=b*(1-a*p**(q-s)*pow(u,-1,mod))%mod
        yield b
    assert b==(-1 if N%2==0 else 1)%mod


def psi(b,e,r,p,h):
    return pow(b,r+p**(h-1)*((e-r)%(p-1)),p**h)


@lru_cache(None)
def H(K,j,p,h):
    return sum(pow(i,-j,p**h) for i in range(1,K) if i%p)%p**h


@lru_cache(None)
def eta(p):
    K=p*p
    a=H(K,2,p,6)
    assert a%K==0
    return a//K


@lru_cache(None)
def theta(p):
    a=H(p,4,p,3)
    assert a%p==0
    return a//p


def harmonic_diagnostic():
    c=0
    for p in (11,13,17,19,23):
        mod=p**4
        for s in (1,2):
            for u in (1,2,3,5,p-1):
                K=p**s*u
                h2=H(K,2,p,4+s)
                h1=H(K,1,p,4+2*s)
                assert h2%p**s==0 and h1%p**(2*s)==0
                assert (h2//p**s)*pow(u,-1,mod)%mod==(eta(p)+theta(p)*K*K)%mod
                assert -(h1//p**(2*s))*pow(u,-2,mod)%mod==(
                    eta(p)*pow(2,-1,mod)+theta(p)*K*K*pow(4,-1,mod))%mod
                assert (2*H(K,3,p,4)+3*theta(p)*K*K)%mod==0
                assert (K*H(K,4,p,4)-theta(p)*K*K)%mod==0
                c+=6
    return c


def choose(r,n):
    from math import factorial
    return prod(r-j for j in range(n))//factorial(n)


def cnu(r,n,p,h):
    m=p**h
    return ((-1)**n*choose(r,n+1)+(r-1)*pow(2,-1,m)*(-1)**(n-1)*choose(r,n))%m


def omitted_packet_sum(p,a,e,q,r):
    N=a*p**q
    m=p**4
    c2,c3,c4=[cnu(r,j,p,4) for j in (2,3,4)]
    B=ans=0
    for k,b in enumerate(weights_raw(N,p,4),1):
        if k%p:
            inv=pow(k,-1,m)
            B=(B+inv*inv)%m
            mod=p**(4+q)
            y=N*pow(k,-1,mod)%mod
            d=(1-pow(1-y,r,mod))%mod
            assert d%p**q==0
            f=(d//p**q)*k*pow(a,-1,m)%m
            w=psi(b,e,r,p,4)
            ans=(ans+w*(c2*B*inv*f+c3*inv**3+N*c4*inv**4))%m
    T=sum(H(j+1,2,p,4)*pow(j,-1,m) for j in range(1,p))%m
    W=sum(psi(b,e,r,p,4) for b in weights_raw(N//p,p,4))
    assert ans==c2*r*T*W%m


def weighted_diagnostic():
    c=0
    cases=[(11,10,6,2),(13,12,8,2),(17,16,2,2),(11,2,0,3),
           (11,10,6,3),(13,3,2,3),(11,2,2,4)]
    for p,a,e,q in cases:
        M=a*p**(q-1)
        m=p*p
        for r in (-3,-1,0,2,5):
            vals=[psi(b,e,r,p,2) for b in weights_raw(M,p,2)]
            for j in range(4):
                assert sum(w*t**j for t,w in enumerate(vals))%m==0
                c+=1
            if q<=3:
                omitted_packet_sum(p,a,e,q,r)
                c+=1
    return c


def L(p,a,e,q,r,h):
    P=p**q
    m=p**h
    S=sum(psi(b,e,r,p,h+q) for b in weights_raw(a*P,p,h+q))%(m*P)
    assert S%P==0
    return (1-a*P*r)*(S//P)%m


def A_mod(p,a,e,q,r):
    m=p**(3*q+4)
    x=(L(p,a,e,q,r,3*q+4)-L(p,a,e,q-1,r,3*q+4))%m
    assert x%p**(3*q)==0
    return x//p**(3*q)


def generic_diagnostic():
    # These primes have unit eta.  This checks consistency in bounded examples,
    # without treating it as a fourth-digit theorem for that wider setting.
    checks=0
    for p,a,e in ((11,2,0),(11,10,6),(13,3,2),(13,12,8),(17,4,2)):
        for r in (-3,-1,0,2,p-3):
            assert A_mod(p,a,e,2,r)==A_mod(p,a,e,3,r)
            checks+=1
    return checks


def named_anchor(p,expected):
    assert all(p%d for d in range(2,isqrt(p)+1))
    m=p**3
    a=p-1
    r0=pow(a,-1,m)
    half=pow(2,-1,m)
    c2=-r0*(r0-1)*(r0+1)*pow(12,-1,m)%m
    r_exp=r0%(p*p)+p*p*((p-5-r0%(p*p))%(p-1))
    S=M=H2=H4=0
    sample=0
    b=1
    for n in range(1,p):
        inv=pow(n,-1,m)
        H2=(H2+inv*inv)%m
        H4=(H4+pow(inv,4,p*p))%(p*p)
        ti=pow(inv,p*p,m)
        ti2=ti*ti%m
        x=(b*ti-1)%m
        assert x%p==0
        w=ti2*ti2*(1+r0*x+r0*(r0-1)*half*x*x)%m
        if n<=64 or n>=p-8 or n%4093==0:
            assert w==pow(b,r_exp,m)
            sample+=1
        S=(S+w)%m
        M=(M+(n-p*half)**2*w)%m
        if n<p-1:
            b=b*(1-a*inv)%m
    Z=(M-a**3*half*c2*S)%m
    assert H4%p==0 and H2%(p*p)==0 and Z%(p*p)==0
    B=H4//p*5*pow(4,-1,p)%p
    slope=6*B*pow(5,-1,p)%p
    eta_digit=H2//(p*p)
    z=Z//(p*p)
    drift=-eta_digit*z*pow(slope,-1,p)%p
    assert (S,M,Z,z,B,eta_digit,drift)==expected
    assert B and eta_digit and z and drift
    print(f"p={p}: Z/p²={z}, η/p={eta_digit}, slope={slope}, higher digit={drift}; "
          f"{sample} direct exponent cross-checks.",flush=True)
    return sample


def main():
    a=harmonic_diagnostic()
    b=weighted_diagnostic()
    c=generic_diagnostic()
    print(f"{a} harmonic and {b} weighted/omitted checks passed; {c} small full-row diagnostics.",flush=True)
    d=named_anchor(16843,(913880058878,1367937021478,2738427222797,9653,14624,13520,6860))
    d+=named_anchor(2124679,(3556057080431300013,6071920103165356173,7272158235989338130,
                             1610930,534091,500305,1616544))
    print(f"Both exact short-anchor certificates passed with {d} independent direct exponent checks.")


if __name__=="__main__":
    main()

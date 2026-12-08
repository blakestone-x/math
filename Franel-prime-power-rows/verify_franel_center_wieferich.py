"""Exact bounded replay for the ordinary Franel center and Wieferich family."""
from functools import lru_cache
from math import comb, isqrt


def split(n,p):
    s=0
    while n%p==0:
        s,n=s+1,n//p
    return s,n


def rawrow(N,p,h):
    q,a=split(N,p)
    mod=p**h
    u=1
    yield u
    for k in range(1,N):
        s,v=split(k,p)
        u=u*(1-a*p**(q-s)*pow(v,-1,mod))%mod
        yield u
    assert u==(-1 if N%2==0 else 1)%mod


def psi(b,p,e,r,h):
    return pow(b,r+p**(h-1)*((e-r)%(p-1)),p**h)


def L(p,a,e,q,r,h):
    P=p**q
    m=p**h
    S=sum(psi(b,p,e,r,h+q) for b in rawrow(a*P,p,h+q))%(P*m)
    assert S%P==0
    return (1-a*P*r)*(S//P)%m


def A(p,a,e,q,r,h):
    mod=p**(3*q+h)
    z=(L(p,a,e,q,r,3*q+h)-L(p,a,e,q-1,r,3*q+h))%mod
    assert z%p**(3*q)==0
    return z//p**(3*q)


def anchor(p,a,e,r,h):
    m=p**h
    w=[psi(b,p,e,r,h) for b in rawrow(a,p,h)]
    S=sum(w)%m
    M=sum((j-(a-1)*pow(2,-1,m))**2*z for j,z in enumerate(w))%m
    c2=-r*(r-1)*(r+1)*pow(12,-1,m)
    V=(r*pow(2,-1,m)*(3-a*r)*M +
        (r*pow(8,-1,m)*(1-a*a)*(1-a*r)+c2*a*a*(1-3*a*r*pow(2,-1,m)))*S)*pow(a,-3,m)%m
    return S,M,V


@lru_cache(None)
def eta(p):
    H=sum(pow(k,-2,p*p) for k in range(1,p))%(p*p)
    assert H%p==0
    return H//p


def slope_S_M(p,a,e,r,h):
    # First Taylor coefficients of the principal weights; all values exact mod p^h.
    m=p**h
    PS=PM=0
    half=pow(2,-1,m)
    for i,b in enumerate(rawrow(a,p,h)):
        omega=pow(b,p**(h-1),m)
        d=(b*pow(omega,-1,m)-1)%m
        log=(d-d*d*half)%m
        w=psi(b,p,e,r,h)
        PS=(PS+w*log)%m
        PM=(PM+(i-(a-1)*half)**2*w*log)%m
    return PS,PM


def structure_checks():
    n=0
    for p in (7,11,13,17,19,31,73):
        for a in (1,2,3,4,p-1):
            for e in (0,2,p-3):
                r0=pow(a,-1,p**3)
                S,M,V=anchor(p,a,e,r0,3)
                inv24=pow(24,-1,p**3)
                K=(M-(a*a-1)*S*inv24)%p**3
                assert (a**4*V-K)%p**3==0
                PS,PM=slope_S_M(p,a,e,r0,2)
                dK=PM-(a*a-1)*PS*pow(24,-1,p*p)
                rhs=(dK+a*pow(2,-1,p*p)*K+
                     a*(5-a*a)*S*pow(48,-1,p*p))%(p*p)
                # Step p in a symmetric difference: denominator 2p,
                # higher odd powers lose only one p and vanish mod p².
                vp=anchor(p,a,e,r0+p,3)[2]
                vm=anchor(p,a,e,r0-p,3)[2]
                d=(a**4*(vp-vm))%p**3
                assert d%p==0 and (d//p)*pow(2,-1,p*p)%(p*p)==rhs
                n+=2
                for r in (-3,-1,0,1,2):
                    S,M,V=anchor(p,a,e,r,1)
                    x=a*r
                    K=M-(a*a-1)*S*pow(24,-1,p)
                    w=x*(pow(2,-1,p)*(3-x)*K+S*pow(48,-1,p)*(x-1)*(6*x*x+2*x-a*a-3))
                    assert a**4*V%p==w%p
                    n+=1
    return n


def lift(p,a,e,q,z,d,h):
    r=z%p
    for k in range(1,h):
        m=L(p,a,e,q,r,k+1)
        assert m%p**k==0
        r=(r-p**k*(m//p**k)*pow(d,-1,p))%p**(k+1)
    assert L(p,a,e,q,r,h)==0
    return r


def two_double_discs():
    n=0
    p,a,e=19,10,2
    r0=pow(a,-1,p*p)
    S,M,V=anchor(p,a,e,r0,2)
    assert (S%p,M%p)==(18,3) and eta(p)==10 and V==17*p
    for q in (1,2):
        # 2 = row center, 10 = the other simple nonzero residue.
        assert A(p,a,e,q,r0,2)==13*p
        assert A(p,a,e,q,10,1)==0
        n+=2
    d=-a*S%p
    rr=[lift(p,a,e,q,r0,d,8) for q in (0,1,2)]
    for q in (0,1):
        assert (rr[q+1]-rr[q])%p**(3*q+5)==12*p**(3*q+4)
        n+=1
    p,a,e=73,3,2
    r=-pow(18,-1,p*p)
    assert eta(p)==11 and anchor(p,a,e,r,2)[2]==57*p
    for q in (1,2):
        assert A(p,a,e,q,r,2)==52*p
        n+=1
    return n


def wieferich_and_regular():
    n=0
    for p,E,Q,bottom,U,T in (
        (1093,868,487,298662250,864,1019),
        (3511,380,51,30719185532,2089,3199),
    ):
        assert all(p%d for d in range(2,isqrt(p)+1))
        assert (pow(2,p-1,p**3)-1)%p**3==Q*p*p and Q
        assert eta(p)==E
        r0=pow(3,-1,p**7)
        assert A(p,3,2,1,r0,3)==bottom and bottom%(p*p)==0
        assert bottom//p**2*pow(18,-1,p)%p==U
        assert -10*E*Q*pow(81,-1,p)%p==T
        assert 3**4*anchor(p,3,2,r0,3)[2]%p**3==(-20*Q*pow(9,-1,p)%p)*p*p
        rr=[lift(p,3,2,q,r0,-18,6) for q in (0,1)]
        assert (rr[1]-rr[0])%(p**6)==p**5*U
        n+=7
    for p in (7,11,13,17,19,23):
        r0=pow(3,-1,p**8)
        Q=(pow(2,p-1,p*p)-1)%p**2//p
        digit=-10*eta(p)*Q*pow(81,-1,p)%p
        assert Q and eta(p) and digit
        roots=[lift(p,3,2,q,r0,-18,8) for q in (0,1,2)]
        for q in (0,1):
            assert (roots[q+1]-roots[q])%p**(3*q+5)==p**(3*q+4)*digit
            n+=1
    return n


def main():
    a=structure_checks()
    b=two_double_discs()
    c=wieferich_and_regular()
    print(f"{a} structural checks, {b} exact double-disc/row witnesses, {c} Wieferich/regular root checks passed.")


if __name__=="__main__":
    main()

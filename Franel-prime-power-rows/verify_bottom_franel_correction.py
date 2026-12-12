"""Exact replay of the bottom Franel correction and its short-anchor cases."""
from functools import lru_cache
from math import factorial,isqrt,prod


def strip(n,p):
    s=0
    while n%p==0:
        s,n=s+1,n//p
    return s,n


def row(N,p,h):
    q,a=strip(N,p)
    m=p**h
    w=1
    yield w
    for k in range(1,N):
        s,u=strip(k,p)
        assert s<=q
        w=w*(1-a*p**(q-s)*pow(u,-1,m))%m
        yield w
    assert w==(-1 if N%2==0 else 1)%m


def psi(b,e,r,p,h):
    return pow(b,r+p**(h-1)*((e-r)%(p-1)),p**h)


@lru_cache(None)
def eta(p):
    m=p**5
    x=sum(pow(i,-2,m) for i in range(1,p*p) if i%p)%m
    assert x%(p*p)==0
    return x//(p*p)


@lru_cache(None)
def eta4(p):
    m=p*p
    x=sum(pow(i,-4,m) for i in range(1,p))%m
    assert x%p==0
    return x//p


def anchor(p,a,e,r,h=3):
    m=p**h
    half=pow(2,-1,m)
    w=[psi(b,e,r,p,h) for b in row(a,p,h)]
    S=sum(w)
    M=sum((j-(a-1)*half)**2*x for j,x in enumerate(w))
    c2=-r*(r-1)*(r+1)*pow(12,-1,m)
    V=(r*half*(3-a*r)*M+
       (r*pow(8,-1,m)*(1-a*a)*(1-a*r)+c2*a*a*(1-3*a*r*half))*S)*pow(a,-3,m)%m
    return w,V


def L(p,a,e,q,r,d):
    P=p**q
    m=p**d
    N=a*P
    S=sum(psi(b,e,r,p,d+q) for b in row(N,p,d+q))%(P*m)
    assert S%P==0
    return (1-N*r)*(S//P)%m


def A_bottom(p,a,e,r):
    x=(L(p,a,e,1,r,6)-L(p,a,e,0,r,6))%p**6
    assert x%p**3==0
    return x//p**3


def choose(r,n):
    return prod(r-j for j in range(n))//factorial(n)


def cn(r,n,p):
    m=p**3
    return ((-1)**n*choose(r,n+1)+(r-1)*pow(2,-1,m)*(-1)**(n-1)*choose(r,n))%m


def J_packet(p,a,r,j):
    m=p**3
    N=a*p
    H=sum(pow(i,-2,m) for i in range(1,j*p) if i%p)%m
    g=1
    out=0
    c2,c3,c4,c5=[cn(r,n,p) for n in (2,3,4,5)]
    for v in range(1,p):
        k=j*p+v
        inv=pow(k,-1,m)
        y=N*pow(k,-1,p**4)%p**4
        num=(1-pow(1-y,r,p**4))%p**4
        assert num%p==0
        f=(num//p)*pow(a,-1,m)*k%m
        H=(H+inv*inv)%m
        Z=(c2*H*inv*f+c3*inv**3+N*c4*inv**4+N**2*c5*inv**5)%m
        out=(out+g*Z)%m
        g=g*pow(1-y,r,m)%m
    return out


def P4(p,a,r,x):
    c2=-r*(r-1)*(r+1)*pow(12,-1,p)%p
    def C(z):
        return z*(z-a)*(z*z-a*z+a*a)
    ai=pow(a,-1,p)
    return (c2*ai*((x+1)**3-x**3)+r*pow(8*a*a,-1,p)*
            (C(x+1)*(2*(x+1)*ai-1-r)-C(x)*(2*x*ai-1+r)))%p


def packet_test(p,a,e,r):
    m=p**3
    add=3*r*pow(2,-1,m)*cn(r,2,p)*eta(p)
    residues=[(J_packet(p,a,r,j)+add)%m for j in (0,1,2,3,4)]
    assert all(x%(p*p)==0 for x in residues)
    d0,d1,d2,d3,d4=[x//(p*p) for x in residues]
    def interp(j):
        return (d0+(d1-d0)*j+(d2-2*d1+d0)*j*(j-1)//2)%p
    assert interp(3)==d3 and interp(4)==d4
    w,V=anchor(p,a,e,r)
    expected=(a**4*(eta(p)*V+p**2*sum(wj*(eta4(p)*P4(p,a,r,j)+interp(j))
                   for j,wj in enumerate(w))))%m
    assert A_bottom(p,a,e,r)==expected


def full_packets_and_branches():
    n1=n2=0
    for p in (11,13,17,19,23):
        for a in (1,2,3,4,p-1):
            for e in (0,2,p-5,p-3):
                # Seven distinct points determine the bottom normalized polynomial mod p^3.
                for r in range(7):
                    packet_test(p,a,e,r)
                    n1+=1
        a=p-1
        for e in range(2,p-3,2):
            for r in (-5,-3,-2,-1,0,1,2,3,4,7):
                _,V=anchor(p,a,e,r)
                extra=0 if e<=p-7 else eta4(p)*r*(5+r)*pow(4,-1,p)%p
                assert A_bottom(p,a,e,r)==(a**4*eta(p)*V+p**2*extra)%p**3
                n2+=1
    return n1,n2


def lift(p,a,e,q,deriv,precision):
    z=p-1
    for h in range(1,precision):
        v=L(p,a,e,q,z,h+2)
        assert v%p**(h+1)==0
        z=(z-p**h*(v//p**(h+1))*pow(deriv,-1,p))%p**(h+1)
    assert L(p,a,e,q,z,precision+1)==0
    return z


def predecessor_checks():
    count=0
    for p,e,Be,digit in ((37,30,2,33),(59,42,57,22),(67,56,32,46)):
        r0=pow(p-1,-1,p**5)
        deriv=(e-1)*Be*pow(e,-1,p)%p
        z=lift(p,p-1,e,1,deriv,5)
        assert (z-r0)%p**5==p**4*digit
        count+=1
    return count


def named_harmonics():
    count=0
    for p,h4,d2,d4,B5,d2half in ((16843,83574966,13520,4962,14624,6760),
            (2124679,4965374823,500305,2337,534091,1312492)):
        assert all(p%d for d in range(2,isqrt(p)+1))
        assert eta4(p)*p==h4 and eta4(p)==d4!=0
        assert d4*5*pow(4,-1,p)%p==B5!=0
        H2=sum(pow(i,-2,p**3) for i in range(1,p))%p**3
        assert H2==p*p*d2 and d2*pow(2,-1,p)%p==d2half
        assert d4*pow(6*B5*pow(5,-1,p),-1,p)%p==2*pow(3,-1,p)%p
        count+=5
        print(f"p={p}: e=2 bottom digit {d2half}; e=p−5 bottom digit {2*pow(3,-1,p)%p}.",flush=True)
    return count


def main():
    a,b=full_packets_and_branches()
    c=predecessor_checks()
    print(f"{a} general packet reconstructions, {b} shape-cancellation cases, {c} direct root lifts passed.",flush=True)
    d=named_harmonics()
    print(f"{d} exact named-prime harmonic and bottom-root digit checks passed.",flush=True)


if __name__=="__main__":
    main()

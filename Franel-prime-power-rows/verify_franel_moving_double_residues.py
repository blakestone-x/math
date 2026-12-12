"""Exact replay for the nonfixed Franel double-residue test."""
from functools import lru_cache
from math import comb, isqrt


def interp(b,p,e,r,h):
    # Simultaneous exponent lift modulo p^(h-1) and p-1.
    return pow(b,r+p**(h-1)*((e-r)%(p-1)),p**h)


def signed_row(a,p,q,h):
    N,m=a*p**q,p**h
    u=1
    yield u
    for k in range(1,N):
        s,j=0,k
        while j%p==0:
            s,j=s+1,j//p
        u=u*(1-a*p**(q-s)*pow(j,-1,m))%m
        yield u
    assert u==(-1)**(N-1)%m


def L(p,a,e,q,r,h):
    P,m=p**q,p**h
    total=sum(interp(b,p,e,r,h+q) for b in signed_row(a,p,q,h+q))%(P*m)
    assert total%P==0
    return (1-a*P*r)*(total//P)%m


def A(p,a,e,q,r,h):
    d=3*q
    num=(L(p,a,e,q,r,h+d)-L(p,a,e,q-1,r,h+d))%p**(h+d)
    assert num%p**d==0
    return num//p**d


def moments(p,a,e,r,h):
    m=p**h
    inv=lambda n:pow(n,-1,m)
    W=[interp(comb(a-1,j),p,e,r,h) for j in range(a)]
    S=sum(W)%m
    M=sum((j-(a-1)*inv(2))**2*w for j,w in enumerate(W))%m
    K=(M-(a*a-1)*inv(24)*S)%m
    # Independent prebalanced expression for the anchor shape.
    c2=-r*(r-1)*(r+1)*inv(12)
    V=(r*inv(2)*(3-a*r)*M+
       (r*inv(8)*(1-a*a)*(1-a*r)+c2*a*a*(1-3*a*r*inv(2)))*S)*inv(a**3)%m
    return S,K,V


@lru_cache(None)
def harmonic(p,h=1):
    # For the third digit use eta = H2(p^2)/p^2 mod p^3.
    level=1 if h==1 else 2
    P,m=p**level,p**(level+h)
    H=sum(pow(j,-2,m) for j in range(1,P) if j%p)%m
    assert H%P==0
    return H//P



def choose(r,k):
    # All representatives passed in the packet test are nonnegative.
    return comb(r,k) if k <= r else 0


def coeff_g(p,r,j):
    m=p**3
    return ((-1)**j*choose(r,j+1)+(r-1)*pow(2,-1,m)*(-1)**(j-1)*choose(r,j))%m


def J_packet(p,a,r,j):
    m=p**3
    N=a*p
    H=sum(pow(k,-2,m) for k in range(1,j*p) if k%p)%m
    g=1
    out=0
    c2,c3,c4,c5=[coeff_g(p,r,i) for i in (2,3,4,5)]
    ai=pow(a,-1,m)
    for v in range(1,p):
        k=j*p+v
        inv=pow(k,-1,m)
        y=N*pow(k,-1,p**4)%p**4
        num=(1-pow(1-y,r,p**4))%p**4
        assert num%p==0
        f=(num//p)*ai*k%m
        H=(H+inv*inv)%m
        out=(out+g*(c2*H*inv*f+c3*inv**3+N*c4*inv**4+N**2*c5*inv**5))%m
        g=g*pow(1-y,r,m)%m
    return out


def P4(p,a,r,j):
    c2=-r*(r-1)*(r+1)*pow(12,-1,p)%p
    def Q(z):
        return z*(z-a)*(z*z-a*z+a*a)
    ai=pow(a,-1,p)
    return (c2*ai*((j+1)**3-j**3)+r*pow(8*a*a,-1,p)*
            (Q(j+1)*(2*(j+1)*ai-1-r)-Q(j)*(2*j*ai-1+r)))%p


def bottom_scalar(p,a,e,r):
    m=p**3
    eta=harmonic(p,3)
    H4=sum(pow(k,-4,p*p) for k in range(1,p))%(p*p)
    assert H4%p==0
    eta4=H4//p
    add=3*r*pow(2,-1,m)*coeff_g(p,r,2)*eta
    packets=[(J_packet(p,a,r,j)+add)%m for j in range(5)]
    assert all(u%p**2==0 for u in packets)
    d0,d1,d2,d3,d4=[u//p**2 for u in packets]
    def P2(j):
        return (d0+(d1-d0)*j+(d2-2*d1+d0)*j*(j-1)//2)%p
    assert P2(3)==d3 and P2(4)==d4
    W=[pow(comb(a-1,j),e,p) for j in range(a)]
    M4=sum(w*P4(p,a,r,j) for j,w in enumerate(W))%p
    M2=sum(w*P2(j) for j,w in enumerate(W))%p
    E=(eta4*M4+M2)*pow(eta,-1,p)%p
    return E,(d0,d1,d2),eta4,(M4,M2)


def lead_check(p,a,e,r,S0,K0):
    S,K,_=moments(p,a,e,r,1)
    assert (S,K)==(S0,K0) and S!=0
    x=a*r%p
    u=a*a
    tau=K*pow(S,-1,p)%p
    assert x!=0
    assert u%p==(-6*x**3+29*x*x-12*x-6)%p
    assert tau==(18*x*x-8*x-u-5)*pow(24,-1,p)%p
    assert (36*x-8)%p!=0
    return tau


def paired():
    n=0
    for (p,a,e,r,H,S,K,B,D,C,eps,pack,Q4,sums,D1,D2,Z1,Z2,base1) in (
        (101,11,68,24,17,36,37,23,20,21,14,(78,62,53),42,(82,26),52,61,[34,81],[],44),
        (103,13,14,86,101,16,89,29,27,62,102,(80,25,77),23,(70,40),21,16,[],[28,93],48),
    ):
        assert all(p%d for d in range(2,isqrt(p)+1))
        assert 0<=e<p-1 and e%2==0 and r not in (0,1)
        lead_check(p,a,e,r,S,K)
        assert harmonic(p)==H
        assert bottom_scalar(p,a,e,r)==(eps,pack,Q4,sums)
        m=p**3
        v=moments(p,a,e,r,3)[2]
        plus=moments(p,a,e,r+p,3)[2]
        minus=moments(p,a,e,r-p,3)[2]
        b=(plus-minus)%m
        d=(plus+minus-2*v)%m
        assert v%p**2==b%p**2==d%p**2==0
        inv2=pow(2,-1,p)
        assert (v//p**2,b//p**2*inv2%p,d//p**2*inv2%p)==(C,B,D)
        assert A(p,a,e,1,r,3)==p*p*base1
        for q,Z,disc in ((1,Z1,D1),(2,Z2,D2)):
            Ct=(C+(eps if q==1 else 0))%p
            poly=lambda z:(Ct+B*z+D*z*z)%p
            assert (B*B-4*D*Ct)%p==disc!=0
            assert pow(disc,(p-1)//2,p)==(1 if Z else p-1)
            assert [z for z in range(p) if poly(z)==0]==Z
            assert all((B+2*D*z)%p for z in Z)
            critical=-B*pow(2*D,-1,p)%p
            assert -poly(critical)*pow(D,-1,p)%p==disc*pow(4*D*D,-1,p)%p
            for z in (0,1,2,*Z):
                y=A(p,a,e,q,r+p*z,3)
                assert y==p*p*(a**4*H*poly(z)%p)
                n+=1
            n+=p+5
        n+=11
    return n


def exclusions():
    n=0
    for p,a,e,r,S,K,H,v,a1 in (
        (29,12,8,3*pow(12,-1,29**3),23,10,18,24,26),
        (149,11,12,-pow(66,-1,149**3),90,0,91,54,32),
    ):
        tau=lead_check(p,a,e,r,S,K)
        A0,B0,V=moments(p,a,e,r,2)
        assert V==p*v and v%p
        assert harmonic(p)==H
        assert a**4*H*v%p==a1
        if p==29:
            assert (a*r)%p==3 and (57-a*a)%p==0 and (57-a*a)%p**2
            assert tau==19*pow(6,-1,p)%p
            assert A0*(57-a*a)*pow(8*a**4,-1,p*p)%(p*p)==V
        for q in ((1,2) if p==29 else (1,)):
            for z in (0,1,p-1):
                assert A(p,a,e,q,r+p*z,2)==p*a1
                n+=1
        n+=6
    return n


def main():
    a,b=paired(),exclusions()
    print(f"{a} opposite-outcome checks and {b} nonlift checks passed.")


if __name__=="__main__":
    main()

"""Exact bounded replay for Franel harmonic and anchor strata; Python stdlib."""
from fractions import Fraction
from functools import lru_cache
from math import comb, factorial, prod


def split(n,p):
    s=0
    while n%p==0:
        s,n=s+1,n//p
    return s,n


def rawrow(N,p,h):
    q,a=split(N,p)
    m=p**h
    b=1
    yield b
    for k in range(1,N):
        s,u=split(k,p)
        b=b*(1-a*p**(q-s)*pow(u,-1,m))%m
        yield b
    assert b==(-1 if N%2==0 else 1)%m


def psi(w,p,e,r,h):
    return pow(w,r+p**(h-1)*((e-r)%(p-1)),p**h)


@lru_cache(None)
def bern_list(h):
    B=[Fraction(1)]
    for n in range(1,h+1):
        B.append(-sum(comb(n+1,k)*B[k] for k in range(n))/(n+1))
    return B


def modrat(x,m):
    x=Fraction(x)
    return x.numerator*pow(x.denominator,-1,m)%m


@lru_cache(None)
def eta_short(p,h):
    m=p**(h+1)
    # All desired powers from the same prime row.
    sums=[0]*(h+2)
    for n in range(1,p):
        u=pow(n,-1,m)
        x=u*u%m
        for j in range(h+2):
            sums[j]=(sums[j]+x)%m
            x=x*u%m
    B=bern_list(h+1)
    total=0
    for j in range(h+2):
        c=(-1)**j*(j+1)*B[j]*Fraction(p)**(j-1)
        total+=modrat(c*sums[j],p**h)
    return total%p**h


def harmonic_checks():
    n=0
    for p in (7,11,13,17,19,23):
        for h in range(1,7):
            k=(h+1)//2
            P=p**k
            m=p**(h+k)
            whole=sum(pow(i,-2,m) for i in range(1,P) if i%p)%m
            assert whole%P==0 and whole//P==eta_short(p,h)
            n+=1
    return n


def anchor(p,a,e,r,h):
    m=p**h
    half=pow(2,-1,m)
    W=[psi(w,p,e,r,h) for w in rawrow(a,p,h)]
    S=sum(W)%m
    M=sum((j-(a-1)*half)**2*w for j,w in enumerate(W))%m
    c2=-r*(r-1)*(r+1)*pow(12,-1,m)
    V=(r*half*(3-a*r)*M+
          (r*pow(8,-1,m)*(1-a*a)*(1-a*r)+c2*a*a*(1-3*a*r*half))*S)*pow(a,-3,m)%m
    return W,S,M,V


def L(p,a,e,q,r,h):
    P=p**q
    m=p**h
    S=sum(psi(b,p,e,r,h+q) for b in rawrow(a*P,p,h+q))%(P*m)
    assert S%P==0
    return (1-a*P*r)*(S//P)%m


def lift(p,a,e,q,res,deriv,d,h):
    r=res%p
    for k in range(1,h):
        x=L(p,a,e,q,r,k+d+1)
        assert x%p**(k+d)==0
        r=(r-p**k*(x//p**(k+d))*pow(deriv,-1,p))%p**(k+1)
    assert L(p,a,e,q,r,h+d)==0
    return r


def adjacent(p,e,C,eta,l,mu,z,dlo,dhi):
    # Integer modular Bernoulli recurrence, valid below p−1.
    B=[1]
    for m in range(1,e+3):
        c,v=1,1
        for j in range(1,m):
            c=c*(m+2-j)*pow(j,-1,p)%p
            v+=c*B[j]
        B.append(-v*pow(m+1,-1,p)%p)
    assert B[e]==B[e+2]==0
    m=p**3
    S1=S2=T1=T2=0
    for k,b in enumerate(rawrow(p-1,p,3),1):
        ti=pow(k,-p*p,m)
        char=pow(ti,-e,m)
        x=b*ti%m
        d=x-1
        log=(d-d*d*pow(2,-1,m))%m
        T1=(T1+char*log)%m
        T2=(T2+char*log*log*pow(2,-1,m))%m
        S1=(S1+char*x)%m
        S2=(S2+char*x*x)%m
    assert ((S2-2*S1)*pow(2,-1,m)%m,(S1-T2)%m)==(T2,T1)
    assert (T1,T2)==(p*p*l,p*p*mu) and -l*pow(mu,-1,p)%p==z
    def f(r):
        return sum(c*pow(r,i,p) for i,c in enumerate(C))%p
    for r in range(7):
        assert anchor(p,p-1,e,r,3)[3]==p*p*f(r)
    assert [r for r in range(p) if f(r)==0]==[0] and C[1]!=0
    assert eta_short(p,1)==eta
    D=lambda x: ((1+2*x)*(l+mu*x)+mu*x*(1+x))%p
    assert -eta*f(-1)*pow(D(-1),-1,p)%p==dlo
    assert -eta*f(z)*pow(D(z),-1,p)%p==dhi
    return 13+p


def trivial_shapes_and_roots():
    n=0
    for p in (7,11,13,17,19,23,29):
        a=p-1
        r0=pow(a,-1,p*p)
        assert a**4*anchor(p,a,0,r0,2)[3]%(p*p)==p*pow(6,-1,p)
        roots=(1+p*4*pow(5,-1,p),-1-3*p,
               -2*pow(3,-1,p*p)+28*p*pow(15,-1,p))
        for r in roots:
            assert anchor(p,a,0,r,2)[3]==0
        n+=4
    for p in (7,11,13):
        for a in range(2,p):
            e=0
            s=3 if a<p-1 else 4
            c=eta_short(p,1)*(a*a-1)*pow(24*a,-1,p)%p if a<p-1 else eta_short(p,1)*pow(6,-1,p)%p
            assert c!=0
            z=pow(a,-1,p)
            d=-a*a%p
            r0=lift(p,a,e,0,z,d,0,s+1)
            r1=lift(p,a,e,1,z,d,0,s+1)
            assert (r1-r0)%p**(s+1)==p**s*c
            n+=1
    return n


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
        z=(c2*H*inv*f+c3*inv**3+N*c4*inv**4+N**2*c5*inv**5)%m
        out=(out+g*z)%m
        g=g*pow(1-y,r,m)%m
    return out


def P4(p,a,r,x):
    c2=-r*(r-1)*(r+1)*pow(12,-1,p)%p
    def C(z):
        return z*(z-a)*(z*z-a*z+a*a)
    ai=pow(a,-1,p)
    return (c2*ai*((x+1)**3-x**3)+r*pow(8*a*a,-1,p)*
            (C(x+1)*(2*(x+1)*ai-1-r)-C(x)*(2*x*ai-1+r)))%p


def A1_from_short(p,a,e,r):
    m=p**3
    eta=eta_short(p,3)
    theta=sum(pow(i,-4,p*p) for i in range(1,p))%(p*p)//p
    add=3*r*pow(2,-1,m)*cn(r,2,p)*eta
    vals=[(J_packet(p,a,r,j)+add)%m for j in (0,1,2)]
    assert all(v%(p*p)==0 for v in vals)
    u,v,w=[z//(p*p) for z in vals]
    W,_,_,V=anchor(p,a,e,r,3)
    corr=sum(Wj*(theta*P4(p,a,r,j)+u+(v-u)*j+(w-2*v+u)*j*(j-1)//2)
             for j,Wj in enumerate(W))
    return a**4*(eta*V+p*p*corr)%m


def bottom_diagnostic():
    n=0
    for p in (11,13,17,19):
        a=p-1
        e=p-3
        for r in range(7):
            assert L(p,a,e,1,r,6)==(L(p,a,e,0,r,6)+p**3*A1_from_short(p,a,e,r))%p**6
            n+=1
    for p,u in ((16843,13520),(2124679,500305)):
        assert p%2==1
        # For the first derivative law, only the short H2/p up to p² is needed.
        h=sum(pow(k,-2,p**3) for k in range(1,p))%p**3
        assert h==p*p*u
        print(f"p={p}, e=0, a=p−1: ordinary drift digit {u*pow(6,-1,p)%p} (order 3q+5).",flush=True)
        n+=1
    return n


def main():
    h=harmonic_checks()
    a=adjacent(491,336,(0,39,489,114,370,149,314),22,172,57,376,30,406)
    a+=adjacent(587,90,(0,311,510,492,417,536,568),144,476,435,482,462,146)
    b=trivial_shapes_and_roots()
    print(f"{h} finite harmonic comparisons, {a} adjacent-irregular checks, {b} trivial-class shape/root checks.",flush=True)
    c=bottom_diagnostic()
    print(f"{c} bottom/short named-prime checks passed.",flush=True)


if __name__=="__main__":
    main()

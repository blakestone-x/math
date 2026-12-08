"""Exact bounded replay of the neighboring-Bernoulli Franel result (stdlib)."""
from functools import lru_cache
from math import comb,isqrt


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


def corrected(p,a,e,q,r,h):
    P=p**q
    N=a*P
    m=p**h
    U=sum(psi(b,e,r,p,h+q) for b in row(N,p,h+q))%(P*m)
    assert U%P==0
    return (1-N*r)*(U//P)%m


def increment(p,a,e,q,r,h):
    m=p**(3*q+h)
    x=(corrected(p,a,e,q,r,3*q+h)-corrected(p,a,e,q-1,r,3*q+h))%m
    assert x%p**(3*q)==0
    return x//p**(3*q)


def anchor(p,a,e,r,h):
    m=p**h
    inv2=pow(2,-1,m)
    weights=[psi(b,e,r,p,h) for b in row(a,p,h)]
    S=sum(weights)
    M=sum((i-(a-1)*inv2)**2*x for i,x in enumerate(weights))%m
    c2=-r*(r-1)*(r+1)*pow(12,-1,m)%m
    V=(r*inv2*(3-a*r)*M+
       (r*pow(8,-1,m)*(1-a*a)*(1-a*r)+c2*a*a*(1-3*a*r*inv2))*S)*pow(a,-3,m)%m
    return S%m,M,V


@lru_cache(None)
def eta(p,h):
    assert h in (1,2,3)
    s=1 if h<3 else 2
    K=p**s
    M=p**(s+h)
    x=sum(pow(k,-2,M) for k in range(1,K) if k%p)%M
    assert x%K==0
    return x//K


@lru_cache(None)
def bernoulli(m,p):
    assert m+1<p
    b=[1]
    for n in range(1,m+1):
        b.append(-pow(n+1,-1,p)*sum(comb(n+1,k)*b[k] for k in range(n))%p)
    return b[-1]


def shifted_checks():
    c2=c3=0
    for p in (7,11,13,17,19,23,29,31):
        for a in (1,2,3,4,p-1):
            for e in (0,2,p-3):
                for r in (-3,-2,-1,0,1,2,3,7):
                    want=a**4*eta(p,2)*anchor(p,a,e,r,2)[2]%p**2
                    assert increment(p,a,e,1,r,2)==want
                    c2+=1
                    if p<=19:
                        want3=a**4*eta(p,3)*anchor(p,a,e,r,3)[2]%p**3
                        assert increment(p,a,e,2,r,3)==want3
                        c3+=1
    for p,a,e in ((7,3,2),(7,6,4),(11,2,2)):
        for r in (-3,-2,0,1,2,3,8):
            assert increment(p,a,e,3,r,3)==a**4*eta(p,3)*anchor(p,a,e,r,3)[2]%p**3
            c3+=1
    # Explicit bottom-step limitation, not merely a failure to prove it.
    assert (eta(7,3)*anchor(7,1,0,-3,3)[2]%343,increment(7,1,0,1,-3,3))==(43,190)
    return c2,c3+1


def moment_checks():
    count=0
    for p in (7,11,13,17,19,23,29,31,37,59,67):
        for e in range(2,p-3,2):
            a=p-1
            m=e+2
            B=bernoulli(m,p)
            l=-(e-1)*bernoulli(e,p)*pow(e,-1,p)%p
            for r in (-3,-1,0,1,2,3):
                S,M,V=anchor(p,a,e,r,2)
                assert S%p==M%p==V%p==0
                assert S//p==l*r%p
                assert M//p==B*pow(m,-1,p)*(2-(m-1)*r)%p
                poly=(-B*pow(2*m,-1,p)*r*(r+3)*(2-(e+1)*r)+
                      l*pow(12,-1,p)*r*r*(r*r-1)*(1+3*r*pow(2,-1,p)))%p
                assert V//p==poly
                count+=6
    return count


def lift(p,a,e,q,z,den,deriv,precision):
    r=z%p
    for h in range(1,precision):
        val=corrected(p,a,e,q,r,h+den+1)
        assert val%p**(h+den)==0
        r=(r-p**h*(val//p**(h+den))*pow(deriv,-1,p))%p**(h+1)
    assert corrected(p,a,e,q,r,precision+den)==0
    return r


def regular_root_checks():
    count=0
    for p,e in ((7,2),(11,2),(11,4),(11,6),(13,4),(17,2)):
        a=p-1
        m=e+2
        B=bernoulli(e,p)
        deriv=(e-1)*B*pow(e,-1,p)%p
        b=bernoulli(m,p)
        z=-eta(p,1)*b*(m+1)*pow(m*deriv,-1,p)%p
        assert z!=0 and Bernoulli_drift_digit(e,p)==z
        roots=[lift(p,a,e,q,-1,1,deriv,7) for q in range(3)]
        assert roots[0]==pow(a,-1,p**7)
        assert (roots[1]-roots[0])%p**4==p**3*z
        assert (roots[2]-roots[1])%p**7==p**6*z
        count+=5
    return count


def Bernoulli_drift_digit(e,p):
    B=bernoulli(e,p)
    return (-2*e*(e+3)*bernoulli(p-3,p)*bernoulli(e+2,p)*
            pow(3*(e-1)*(e+2)*B,-1,p))%p


def rare_neighbors():
    count=0
    for p,e,numer,digit in ((37,30,28,33),(59,42,57,22),(67,56,6,46)):
        a=p-1
        l=-(e-1)*bernoulli(e,p)*pow(e,-1,p)%p
        r0=pow(a,-1,p**3)
        _,M,V=anchor(p,a,e,r0,3)
        assert bernoulli(e+2,p)==0 and M%p**2==V%p**2==0
        assert a**4*(V//p**2)%p==(M//p**2-l*pow(12,-1,p))%p==numer
        assert eta(p,1)*numer*pow(l,-1,p)%p==digit
        count+=4
    # Previously known three-root ordinary branch p=37,e=32; direct bottom drift.
    p,e,a=37,32,36
    m=p**3
    l=b=0
    for k,w in enumerate(row(a,p,3),1):
        te=pow(k,-p*p,m)
        d=(w*te-1)%m
        z=(d-d*d*pow(2,-1,m))%m
        c=pow(te,-e,m)
        l=(l+c*z)%m
        b=(b+c*z*z*pow(2,-1,m))%m
    assert l//p**2==21 and b//p**2==17 and l%p**2==b%p**2==0
    for z,v in ((-1,21),(14,15)):
        der=((21+17*z)*(1+2*z)+17*z*(1+z))%p
        roots=[lift(p,a,e,q,z,2,der,3) for q in (0,1)]
        assert (roots[1]-roots[0])%p**3==v*p**2
        count+=1
    return count+1


def named_prime_digits():
    for p,old,new in ((16843,13520,6760),(2124679,500305,1312492)):
        assert all(p%d for d in range(2,isqrt(p)+1))
        x=eta(p,2)
        assert x%p==0 and x//p==old
        assert old*pow(2,-1,p)%p==new
        print(f"p={p}, e=2: (η*/p)/2 ≡ {new} (mod p).",flush=True)
    return 6


def main():
    a,b=shifted_checks()
    c=moment_checks()
    d=regular_root_checks()
    e=rare_neighbors()
    f=named_prime_digits()
    print(f"{a} bottom, {b} higher/limit-scope, {c} moment, {d} regular root, {e} rare-neighbor, {f} named-prime checks passed.")


if __name__=="__main__":
    main()

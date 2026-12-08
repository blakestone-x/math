"""Exact modular replay of the higher ordinary Franel fifth digit."""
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



def kernel(p,e,r,y,h,v):
    m=p**h
    P=p**v
    big=m*P**3
    y%=big
    psi=interp(1-y,p,e,r,h+3*v)
    num=(1-psi)%big
    assert num%P==0
    f=(num//P)*pow(y//P,-1,big//P)%(big//P)
    g=((1+(r-1)*y*pow(2,-1,big))*f-r)%(big//P)
    assert g%P**2==0
    G=g//P**2*pow(y//P,-2,m)%m
    c2=-r*(r-1)*(r+1)*pow(12,-1,m)
    return (c2*(f-r)+r*pow(2,-1,m)*((1-y)*G-c2))%m


def V_kernel(p,a,e,r,level,h=4):
    m=p**h
    N=a*p**level
    out=-r*(r-1)*(r+1)*pow(12,-1,m)*(1-3*r*pow(2,-1,m))
    for j,b in enumerate(signed_row(a,p,level,h),1):
        if j==N:
            break
        i,u=0,j
        while u%p==0:
            i,u=i+1,u//p
        v=level-i
        B=m*p**(3*v)
        y=a*p**v*pow(u,-1,B)%B
        out=(out+interp(b,p,e,r,h)*kernel(p,e,r,y,h,v))%m
    return out%m



def H(p,k,K,h):
    m=p**h
    return sum(pow(j,-k,m) for j in range(1,K) if j%p)%m


def div_H(p,k,K,div,h):
    # Compute the numerator to h+v_p(div) digits before dividing.
    d,u=0,div
    while u%p==0:
        d,u=d+1,u//p
    x=H(p,k,K,h+d)
    assert x%p**d==0
    return x//p**d*pow(u,-1,p**h)%p**h


@lru_cache(None)
def eta5(p):
    m=p**5
    theta=div_H(p,4,p,p,1)
    return (div_H(p,2,p*p,p*p,5)-p**4*theta)%m


def harmonic_precision():
    n=0
    for p in (11,13,17,19):
        m=p**5
        E=eta5(p)
        E1=div_H(p,2,p**3,p**3,5)
        th=div_H(p,4,p*p,p*p,3)
        xi=div_H(p,6,p,p,1)
        assert E==E1
        for K in (p,2*p,p*p,2*p*p,p**3):
            assert div_H(p,6,K,K,1)==xi
            H2=div_H(p,2,K,K,5)
            H1=div_H(p,1,K,K*K,5)
            assert H2==(E+th*K*K+xi*K**4)%m
            assert -H1%m==(E*pow(2,-1,m)+th*K*K*pow(4,-1,m)+xi*K**4*pow(6,-1,m))%m
            n+=3
        n+=1
    return n


def coarse_moments():
    n=0
    for p,a,e,r in ((11,1,2,2),(11,10,2,3),(13,12,8,2),(13,7,2,5),(17,9,6,-1)):
        Q=p**3
        S=sum(pow(comb(a-1,j),e,p) for j in range(a))%p
        t0=p*p*S*(1-a*r)%Q
        case3=[t0,-t0*pow(2,-1,Q)%Q,t0*pow(6,-1,Q)%Q]
        for q in (3,4):
            M=[0]*5
            for t,b in enumerate(signed_row(a,p,q-1,3)):
                w=interp(b,p,e,r,3)
                for j in range(5):
                    M[j]=(M[j]+w*pow(t,j,Q))%Q
            assert all(x%(p*p)==0 for x in M)
            if q==3:
                assert M[:3]==case3
            else:
                assert M==[0]*5
            n+=5
    return n


def shrinking():
    n=0
    for p,a,e,lev,R in (
        (11,3,2,2,(0,1,2,3,5)),
        (11,10,2,3,(2,3)),
        (13,12,8,3,(2,5)),
        (11,2,4,4,(2,5)),
        (17,9,6,2,(3,5)),
    ):
        for r in R:
            short=V_kernel(p,a,e,r,1,5)
            assert V_kernel(p,a,e,r,lev,5)==short
            n+=1
    return n


def literal_high():
    n=0
    for p,a,e,q,R in (
        (11,1,2,3,(2,3)),(11,3,2,3,(2,3,5)),(11,10,2,3,(2,3,7)),
        (11,10,8,3,(1,5)),(13,12,8,3,(2,5)),(13,7,2,3,(2,3)),
        (11,1,2,4,(2,)),(11,3,2,4,(2,5)),(17,4,6,3,(2,3)),
    ):
        eta=eta5(p)
        for r in R:
            assert A(p,a,e,q,r,5)==a**4*eta*V_kernel(p,a,e,r,1,5)%p**5
            n+=1
    return n


def stationary_algebra():
    # Diagnostic polynomials only, not asserted Franel examples.
    # r1 itself has valuation-two derivative and valuation-four value in a
    # representative nontrivial case. Check the moving critical value directly.
    n=0
    for p in (11,13,17):
        for D,E,C4,G in ((1,1,0,2),(2,3,1,4),(3,0,0,1),(4,4,1,3),(1,2,2,5)):
            m=p**5
            def f(t):
                return (p**4*C4+p**2*E*t+D*t*t+G*t**3)%m
            def derivative(t):
                return p**2*E+2*D*t+3*G*t*t
            z0=-E*pow(2*D,-1,p)%p
            crit=p*p*z0
            assert derivative(crit)%p**3==0
            assert f(crit)%p**4==0
            D2=(E*E-4*D*C4)%p
            assert f(crit)//p**4==(C4-E*E*pow(4*D,-1,p))%p
            assert -f(crit)//p**4*pow(D,-1,p)%p==D2*pow(4*D*D,-1,p)%p
            roots=[]
            for z in range(p):
                val=f(p*p*z)
                assert val%p**4==0 and val//p**4==(D*z*z+E*z+C4)%p
                if val==0:
                    roots.append(z)
                n+=1
            assert len(roots)==(1 if D2==0 else 2 if pow(D2,(p-1)//2,p)==1 else 0)
            n+=5
    return n


def main():
    a,b,c,d,e=harmonic_precision(),coarse_moments(),shrinking(),literal_high(),stationary_algebra()
    print(f"{a} harmonic-precision, {b} coarse-moment, {c} shrinking, {d} literal higher-row, and {e} stationary tests passed.")


if __name__=="__main__":
    main()

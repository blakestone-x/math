"""Exact modular replay for the ordinary Franel fourth-digit transfer."""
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


def J(p,a,e,r):
    W=[pow(comb(a-1,t),e,p) for t in range(a)]
    S=sum(W)
    d=sum(W[j-1]*j*(j-a)*kernel(p,e,r,a*pow(j,-1,p)%p,1,0)
          for j in range(1,a))
    quartic=r*r*(r-1)*(r+1)*(2*r-1)*(2*r+1)*pow(360,-1,p)
    return (a*r*pow(2,-1,p)*d+a*a*S*(1-3*a*r*pow(2,-1,p))*quartic)%p


def harmonic_residual(p):
    m=p**3
    eta=harmonic(p,3)
    H4=sum(pow(j,-4,p*p) for j in range(1,p))%(p*p)
    assert H4%p==0
    theta=H4//p
    B=C=D=T=T1=T2=0
    for j in range(1,p):
        inv=pow(j,-1,m)
        B=(B+inv**2)%m
        C=(C+inv**3)%m
        D=(D+inv**4)%m
        T=(T+B*inv)%m
        T1=(T1+(eta-2*C)*inv-B*inv**2)%m
        T2=(T2+3*D*inv-(eta-2*C)*inv**2+B*inv**3)%m
    center=(T+3*eta*pow(2,-1,m))%m
    assert center%p**2==0 and T1%p==0
    Lam=(center//p**2-T1//p*pow(2,-1,p)+T2*pow(6,-1,p)+5*theta*pow(24,-1,p))%p
    assert Lam==0


def certify_residual():
    n=0
    for p in (11,13,17,19,23,29,31,37,41,43,47,53,59,61,73):
        harmonic_residual(p)
        eta=harmonic(p,4)
        # Check the calibration by literal unit products at N=p and p².
        R1=1
        for j in range(1,p):
            R1=R1*(1+p*pow(j,-1,p**4))%p**4
        assert R1==(1-p**3*eta)%p**4
        R2=1
        N=p*p
        for j in range(1,N):
            if j%p:
                R2=R2*(1+N*pow(j,-1,p**10))%p**10
        assert R2==(1-p**6*eta)%p**10
        assert A(p,1,2,2,2,4)==(eta*(1-p**3*eta))%p**4
        n+=4
    return n


def short_fourth():
    n=0
    for p,a,e in (
        (11,1,0),(11,3,2),(11,4,4),(11,7,2),(13,7,2),(17,9,6),(19,16,2),
        (29,12,8),(101,11,68),(103,13,14),(103,7,52),(149,5,38),(179,11,90),
    ):
        eta=harmonic(p)
        m=p**4
        for r in range(8):
            S,K,V=moments(p,a,e,r,4)
            j=J(p,a,e,r)
            assert V_kernel(p,a,e,r,0)==V
            assert V_kernel(p,a,e,r,1)==(V+p**3*eta*j)%m
            if (p,a,e) in ((103,7,52),(179,11,90)):
                assert j==0
            if (p,a,e)==(149,5,38):
                assert j==6*r*r*(5-5*r)*pow(25,-1,p)%p
            n+=2
    for p,a,e in ((11,3,2),(13,7,2),(17,9,6)):
        for r in (2,3,4):
            assert V_kernel(p,a,e,r,3)==V_kernel(p,a,e,r,1)
            n+=1
    return n


def literal_levels():
    n=0
    cases=(
        (11,3,2,2,(0,1,2,3,4,5)),(11,4,8,2,(1,2,3,5)),
        (11,7,2,2,(0,1,2,3,5)),(13,7,2,2,(1,2,3,4,5)),
        (17,9,6,2,(1,2,3,4)),(19,16,2,2,(1,2,3)),
        (11,3,2,3,(2,3,5)),(13,7,2,3,(2,3,5)),
        (101,11,68,2,(24,)),(103,13,14,2,(86,)),
        (103,7,52,2,(7,)),(149,5,38,2,(2,)),
    )
    for p,a,e,q,R in cases:
        eta=harmonic(p,4)
        m=p**4
        for r in R:
            V=V_kernel(p,a,e,r,1)
            assert A(p,a,e,q,r,4)==a**4*eta*V%m
            n+=1
    return n


def main():
    a,b,c=certify_residual(),short_fourth(),literal_levels()
    print(f"{a} residual/Vandermonde, {b} short-kernel, and {c} literal higher-row checks passed.")


if __name__=="__main__":
    main()

"""Exact replay of the ordinary anchor shape and named-prime root constants."""
from functools import lru_cache
from math import comb, isqrt


def prime(p):
    return p>1 and all(p%d for d in range(2,isqrt(p)+1))


def strip(n,p):
    s=0
    while n%p==0:
        s,n=s+1,n//p
    return s,n


def psi(b,e,r,p,h):
    modulus=p**h
    exponent=r+p**(h-1)*((e-r)%(p-1))
    return pow(b,exponent,modulus)


def row(N,p,h):
    m=p**h
    q,a=strip(N,p)
    w=1
    yield w
    for k in range(1,N):
        s,u=strip(k,p)
        assert s<=q
        w=w*(1-a*p**(q-s)*pow(u,-1,m))%m
        yield w
    assert w==(-1 if N%2==0 else 1)%m


def anchor_direct(p,a,e,h,r):
    mod=p**h
    inv2=pow(2,-1,mod)
    c2=-r*(r-1)*(r+1)*pow(12,-1,mod)
    w=[psi(b,e,r,p,h) for b in row(a,p,h)]
    moment=sum((i-(a-1)*inv2)**2*x for i,x in enumerate(w))
    S=sum(w)
    return pow(a,-3,mod)*(r*inv2*(3-a*r)*moment+
            (r*pow(8,-1,mod)*(1-a*a)*(1-a*r)+c2*a*a*(1-3*a*r*inv2))*S)%mod


def K(J,j,p,e,r,h):
    q,a=strip(J,p)
    s,u=strip(j,p)
    d=q-s
    m=p**(h+3*d)
    unit=a*pow(u,-1,m)%m
    y=p**d*unit%m
    x=(1-psi(1-y,e,r,p,h+3*d))%m
    assert x%p**d==0
    mid=p**(h+2*d)
    f=(x//p**d)*pow(unit,-1,mid)%mid
    g=((1+(r-1)*y*pow(2,-1,mid))*f-r)%mid
    assert g%p**(2*d)==0
    mod=p**h
    G=(g//p**(2*d))*pow(unit,-2,mod)%mod
    c2=-r*(r-1)*(r+1)*pow(12,-1,mod)
    return (c2*(f-r)+r*pow(2,-1,mod)*((1-y)*G-c2))%mod


def V(p,a,e,h,r):
    J=a*p**(h-1)
    mod=p**h
    c2=-r*(r-1)*(r+1)*pow(12,-1,mod)
    val=c2*(1-3*r*pow(2,-1,mod))
    for j,b in enumerate(row(J,p,h),1):
        if j<J:
            val+=psi(b,e,r,p,h)*K(J,j,p,e,r,h)
    return val%mod


@lru_cache(None)
def eta_short(p):
    m=p**3
    x=sum(pow(k,-2,m) for k in range(1,p))%m
    assert x%p==0
    return x//p


def corrected(p,a,e,q,r,h):
    P=p**q
    N=a*P
    m=p**h
    S=sum(psi(w,e,r,p,h+q) for w in row(N,p,h+q))%(m*P)
    assert S%P==0
    return (1-N*r)*(S//P)%m  # L normalization


def L_increment(p,a,e,q,r):
    m=p**(3*q+2)
    x=(corrected(p,a,e,q,r,3*q+2)-corrected(p,a,e,q-1,r,3*q+2))%m
    assert x%p**(3*q)==0
    return x//p**(3*q)


def Bernoulli_digit(n,p):
    B=[1]
    for j in range(1,n+1):
        B.append(-pow(j+1,-1,p)*sum(comb(j+1,i)*b for i,b in enumerate(B))%p)
    return B[-1]


def small_shape_and_increment_checks():
    A=C=D=0
    for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73):
        a,e=p-1,p-3
        r0=3*pow(a,-1,p**2)%p**2
        sigma=(r0+56*pow(3,-1,p)*p*Bernoulli_digit(e,p))%p**2
        assert sigma%p==p-3 and V(p,a,e,2,sigma)==0
        assert V(p,a,e,2,sigma+1)%p!=0
        assert V(p,a,e,2,0)==0
        for r in (r0,e,e+p-1,sigma,3):
            assert V(p,a,e,2,r)==anchor_direct(p,a,e,2,r)
            A+=1
        D+=4
    for p in (7,11,13,17,19):
        for a,e in ((1,0),(2,2),(3,4),(p-1,p-3)):
            for r in (-2,-1,0,1,2,3,e+p-1):
                assert V(p,a,e,3,r)==anchor_direct(p,a,e,3,r)
                assert L_increment(p,a,e,2,r)==a**4*eta_short(p)*anchor_direct(p,a,e,2,r)%p**2
                A+=1
                C+=1
    for p,a,e in ((7,2,2),(7,6,4),(11,3,2)):
        for r in (-2,0,1,2,3,9):
            assert L_increment(p,a,e,3,r)==a**4*eta_short(p)*anchor_direct(p,a,e,2,r)%p**2
            C+=1
    return A,C,D


def regular_drift_checks():
    count=0
    for p in (5,7,11):
        a,e=p-1,p-3
        B=Bernoulli_digit(e,p)
        deriv=4*B*pow(3,-1,p)%p
        assert eta_short(p)%p==2*B*pow(3,-1,p)%p
        roots=[]
        for q in (0,1,2):
            r=p-1
            for h in range(1,6):
                x=corrected(p,a,e,q,r,h+2)
                assert x%p**(h+1)==0
                r=(r-p**h*(x//p**(h+1))*pow(deriv,-1,p))%p**(h+1)
                assert corrected(p,a,e,q,r,h+2)==0
            roots.append(r)
            count+=10
        assert roots[0]==pow(a,-1,p**6)
        assert (roots[1]-roots[0])%p**3==p**2*pow(2,-1,p)
        assert (roots[2]-roots[1])%p**6==p**5*pow(2,-1,p)
        count+=4
    return count


def exact_anchor(p,expected):
    assert prime(p)
    mod=p**3
    inv2=pow(2,-1,mod)
    Taylor1=Taylor2=S1=S2=0
    for k,b in enumerate(row(p-1,p,3),1):
        assert b%p==k
        ti=pow(k,-p*p,mod)
        w=ti*ti%mod   # Teichmüller character e=p-3 ≡ -2
        x=b*ti%mod
        assert x%p==1
        d=x-1
        log=(d-d*d*inv2)%mod
        Taylor1=(Taylor1+w*log)%mod
        Taylor2=(Taylor2+w*log*log*inv2)%mod
        S1=(S1+w*x)%mod
        S2=(S2+w*x*x)%mod
    assert (S2-2*S1)*inv2%mod==Taylor2 and (S1-Taylor2)%mod==Taylor1
    raw1,raw2,l,m,s,u,b_rho,b_sigma=expected
    assert (Taylor1,Taylor2)==(raw1,raw2)
    assert Taylor1%p**2==Taylor2%p**2==0 and (Taylor1//p**2,Taylor2//p**2)==(l,m)
    assert -l*pow(m,-1,p)%p==s and s not in (0,p-1,p-3)
    h=eta_short(p)
    assert h%p==0 and h//p==u
    assert u*pow(m-l,-1,p)%p==b_rho
    assert -u*(s+3)*pow(2*m*(s+1),-1,p)%p==b_sigma
    print(f"p={p}: anchor ({l}, {m}), third residue {s}; travel digits ({b_rho}, {b_sigma}).",flush=True)
    return 10


def main():
    a,c,d=small_shape_and_increment_checks()
    print(f"{a} anchor-shape, {c} direct increment, {d} uniform residue checks passed.",flush=True)
    print(f"{regular_drift_checks()} regular-prime drift and residue checks passed.",flush=True)
    e=exact_anchor(16843,(3582678690221,3237715725037,12629,11413,11749,13520,8632,9484))
    e+=exact_anchor(2124679,(6384027070022904831,654843193602980501,1414191,145061,957964,500305,226500,596348))
    print(f"{e} named-prime anchor and drift checks passed.",flush=True)


if __name__=="__main__":
    main()

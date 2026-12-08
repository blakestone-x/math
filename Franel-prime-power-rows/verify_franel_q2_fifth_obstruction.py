"""Exact modular check of the q=2 Franel fifth-digit correction."""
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


def theta2(p):
    return div_H(p,4,p*p,p*p,2)


def cn(p,r,j,h):
    m=p**h
    return ((-1)**j*comb(r,j+1)+(r-1)*pow(2,-1,m)*(-1)**(j-1)*comb(r,j))%m


def d_coeff(p,r,h):
    m=p**h
    c2,c3,c4=(cn(p,r,i,h) for i in (2,3,4))
    rq=r*pow(4,-1,m)
    return ((c2*r+rq*c2)%m,(-c2*comb(r,2)+rq*(c3-2*c2))%m,
            (c2*comb(r,3)+rq*(c4-2*c3+2*c2))%m)


def omitted_R(p,a,r,t):
    m=p**4
    N=a*p**2
    c2,c3,c4=(cn(p,r,i,4) for i in (2,3,4))
    B=sum(pow(k,-2,m) for k in range(1,p*t) if k%p)%m
    ratio=1
    ratios={}
    for v in range(p-1,0,-1):
        k=p*t+v
        ratio=ratio*pow(1-N*pow(k,-1,m),-r,m)%m
        ratios[v]=ratio
    J0=0
    for v in range(1,p):
        k=p*t+v
        ik=pow(k,-1,m)
        y=N*pow(k,-1,p**6)%p**6
        fy=(1-pow(1-y,r,p**6))%p**6
        assert fy%p**2==0
        f=(fy//p**2)*pow(y//p**2,-1,m)%m
        B=(B+ik**2)%m
        J0+=ratios[v]*(c2*B*ik*f+c3*ik**3+N*c4*ik**4)
    d0,d1,_=d_coeff(p,r,4)
    u=t+1
    return (3*r*c2*eta5(p)*pow(2,-1,m)+theta2(p)*(p**2*d0*u*u+p**3*a*d1*u)+J0)%m


def polynomial_R(p,a,r):
    m=p**4
    u0,u1,u2,u3=[omitted_R(p,a,r,t) for t in range(4)]
    d1=u1-u0
    d2=u2-2*u1+u0
    d3=u3-3*u2+3*u1-u0
    coef=(u0,(d1-d2*pow(2,-1,m)+d3*pow(3,-1,m))%m,
           (d2*pow(2,-1,m)-d3*pow(2,-1,m))%m,d3*pow(6,-1,m)%m)
    assert coef[0]%p**2==coef[1]%p**2==coef[2]%p**2==coef[3]%p**3==0
    for t in (4,p+1):
        assert sum(c*t**i for i,c in enumerate(coef))%m==omitted_R(p,a,r,t)
    return coef


def coarse_probe(p,a,r,t,j):
    m=p**3
    g=1
    ans=0
    for v in range(p):
        ans=(ans+g*(p*t+v)**j)%m
        if v+1<p:
            g=g*pow(1-a*p*pow(p*t+v+1,-1,m),r,m)%m
    return ans


def scalar(p,a,r):
    m=p**3
    R=polynomial_R(p,a,r)
    C=[]
    for j in range(4):
        v0,v1=[coarse_probe(p,a,r,t,j) for t in (0,1)]
        assert v0%p==0 and (v1-v0)%p**2==0
        for t in (2,p+1):
            assert coarse_probe(p,a,r,t,j)==(v0+t*(v1-v0))%m
        C.append((v0+(a-1)*pow(2,-1,m)*(v1-v0))%m)
    G=sum(z*c for z,c in zip(R,C))%p**5
    assert G%p**4==0
    return G//p**4, R, C


def P4(p,a,r,j):
    i=pow(a,-1,p)
    c2=cn(p,r,2,1)
    Z=lambda x:x*(x-a)*(x*x-a*x+a*a)
    return (c2*i*((j+1)**3-j**3)+r*pow(8*a*a,-1,p)*
            (Z(j+1)*(2*(j+1)*i-1-r)-Z(j)*(2*j*i-1+r)))%p


def U4(p,e,r,y):
    f=(1-interp(1-y,p,e,r,1))*pow(y,-1,p)%p
    G=((1+(r-1)*y*pow(2,-1,p))*f-r)*pow(y,-2,p)%p
    return (cn(p,r,2,1)*f+r*pow(4,-1,p)*(1-2*y+2*y*y-y**3)*G)%p


def correction(p,a,e,r):
    W=[pow(comb(a-1,j),e,p) for j in range(a)]
    d0,d1,d2=d_coeff(p,r,1)
    quartic=(a*a*cn(p,r,2,1)+sum(W[j-1]*j*j*U4(p,e,r,a*pow(j,-1,p)%p)
                                   for j in range(1,a)))%p
    assert quartic==sum(W[j]*P4(p,a,r,j) for j in range(a))%p
    macro=(quartic-sum(w*(d0*(j+1)**2+a*d1*(j+1)+a*a*d2) for j,w in enumerate(W)))%p
    g,R,C=scalar(p,a,r)
    m=p**3
    S=sum(interp(comb(a-1,j),p,e,r,3) for j in range(a))%m
    coarse=[0]*4
    for t,b in enumerate(signed_row(a,p,1,3)):
        w=interp(b,p,e,r,3)
        for j in range(4):
            coarse[j]=(coarse[j]+w*t**j)%m
    assert coarse==[S*c%m for c in C]
    theta=theta2(p)%p
    return a**4*(theta*macro+S*g)%p,macro,g


def exact_case(p,a,e,r,expected):
    corr,macro,g=correction(p,a,e,r)
    if expected is not None:
        assert corr==expected
    m=p**5
    V=V_kernel(p,a,e,r,1,5)
    left=(A(p,a,e,2,r,5)-a**4*eta5(p)*V)%m
    assert left==p**4*corr
    return corr,macro,g


def main():
    a=exact_case(11,3,2,2,4)
    b=exact_case(11,10,2,3,0)   # a=p-1 endpoint, without assuming alternation
    c=exact_case(149,5,38,2,126)
    d=exact_case(103,7,52,2,0)
    assert c[1]==6*2*(5-5*2)*pow(5,-3,149)%149
    assert d[1]==0
    print("Four exact q=2 replays passed (including the legal endpoint).")
    print("(increment correction, macro polynomial, scalar):",a,b,c,d)


if __name__=="__main__":
    main()

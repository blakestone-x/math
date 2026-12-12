"""Exact modular diagnostics for alternating ordinary Franel anchors."""
from functools import lru_cache
from math import comb, isqrt, prod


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


def principal_ell(z,p):
    """Return log(<z>)/p modulo p²."""
    m=p**3
    w=pow(z,p*p,m)
    y=(z*pow(w,-1,m)-1)%m
    assert y%p==0
    return ((y-y*y*pow(2,-1,m))%m)//p


def weighted_moments(p,a):
    m=p*p
    G1=G2=T1=T2=0
    for j in range(a):
        C=comb(a-1,j)
        c=(-1)**j*C
        d=c*((j-(a-1)//2)**2-(a*a-1)*pow(24,-1,m))
        ell=principal_ell(C,p)
        G1+=c*ell
        G2+=c*ell*ell
        T1+=d*ell
        T2+=d*ell*ell
    return tuple(v%m for v in (G1,G2,T1,T2))


def factor_parity(n):
    v=set()
    d=2
    while d*d<=n:
        while n%d==0:
            n//=d
            v.symmetric_difference_update([d])
        d+=1
    if n>1:
        v.add(n)
    return v


def square_class():
    n=0
    for a in range(3,24,2):
        D=[j*(a-j) for j in range(1,(a+1)//2)]
        P=sorted(set().union(*(factor_parity(d) for d in D)))
        masks=[sum(1<<P.index(z) for z in factor_parity(d)) for d in D]
        assign=any(all((s&m).bit_count()%2 for m in masks) for s in range(1<<len(P)))
        obstruction=False
        for s in range(1,1<<len(D)):
            if s.bit_count()%2==0:
                continue
            t=prod(d for i,d in enumerate(D) if (s>>i)&1)
            obstruction|=isqrt(t)**2==t
        assert assign!=obstruction
        if a in (3,7,11,19,23):
            assert assign
        if a==13:
            assert not assign
        n+=1
    for p in (11,13,19,23,47,71,103,127,151,223,367):
        e=(p+1)//2
        if p%4!=3:
            continue
        assert all(pow(comb(6,j),e-1,p)==(-1)**j%p for j in range(7))==(p%120 in (7,103))
        n+=1
    return n


def new_alternating():
    n=0
    a=7
    for p,H,g,t,poly,roots,digit in (
        (103,101,65,81,(12,70,68,1),[34,38,66],13),
        (223,120,161,178,(214,96,148,1),[42],219),
        (967,637,719,469,(823,794,644,1),[],830),
    ):
        assert all(p%d for d in range(2,isqrt(p)+1))
        e=(p+1)//2
        ci=[(-1)**j*comb(6,j) for j in range(7)]
        assert [pow(comb(6,j),e,p) for j in range(7)]==[c%p for c in ci]
        assert all(sum(c*j**i for j,c in enumerate(ci))==0 for i in range(6))
        eta=harmonic(p,3)
        assert harmonic(p)==eta%p==H
        G1,G2,T1,T2=weighted_moments(p,a)
        assert (G1%p,T1%p)==(g,t)
        ll=lambda j:principal_ell(j,p)
        assert (-52*ll(2)+18*ll(3)+10*ll(5))%p==g
        assert (56*ll(2)-54*ll(3)+10*ll(5))%p==t
        r0=pow(a,-1,p**7)
        for r in (0,1,2,3,4,5,6,r0):
            S,K,V=moments(p,a,e,r,3)
            assert S%p==K%p==0
            b=r-1
            assert S//p==(b*G1+p*b*b*G2*pow(2,-1,p*p))%(p*p)
            assert K//p==(b*T1+p*b*b*T2*pow(2,-1,p*p))%(p*p)
            assert A(p,a,e,1,r,3)==(a**4*eta*V)%p**3
            n+=3
        P=lambda x:sum(c*x**i for i,c in enumerate(poly))%p
        B=lambda x:((3-x)*t*pow(2,-1,p)+(x-1)*(6*x*x+2*x-a*a-3)*g*pow(48,-1,p))%p
        assert all(P(x)*g*pow(8,-1,p)%p==B(x) for x in range(p))
        assert [x for x in range(p) if P(x)==0]==roots
        assert all((3*x*x+2*poly[2]*x+poly[1])%p for x in roots)
        assert 0 not in roots and a not in roots
        S,K,V=moments(p,a,e,r0,3)
        assert K%p==0 and K//p%p!=0
        sig=S//p%p
        assert H*(K//p)*pow(a*sig,-1,p)%p==digit
        assert L(p,a,e,1,1,6)==0
        assert L(p,a,e,1,r0+digit*p**3,5)==0
        n+=p+15
    return n


def double_residue():
    p,a=13,7
    n=0
    H=harmonic(p)
    assert H==12
    for e,S0,linear,quad,split in ((2,1,10,2,8),(4,9,11,5,3)):
        S,K,V=moments(p,a,e,0,3)
        assert S%p==S0 and K%p==V==0
        Vplus=moments(p,a,e,p,3)[2]
        Vminus=moments(p,a,e,-p,3)[2]
        ds=(Vplus-Vminus)%p**3
        ss=(Vplus+Vminus)%p**3
        assert ds%p==0 and ds//p*pow(2,-1,p*p)%(p*p)==p*linear
        assert ss%p**2==0 and ss//p**2*pow(2,-1,p)%p==quad
        assert [z for z in range(p) if z*(linear+quad*z)%p==0]==[0,split]
        assert [r for r in range(p) if moments(p,a,e,r,1)[2]==0]==[0,2,8]
        for q in (1,2):
            for z in range(p):
                assert A(p,a,e,q,p*z,3)==p*p*(a**4*H*(linear*z+quad*z*z)%p)
                n+=1
        n+=5
    return n


def alternating_split():
    p,a,e=127,7,64
    G1,_,T1,_=weighted_moments(p,a)
    assert (G1%p,T1%p,harmonic(p))==(6,96,117)
    monic=lambda x:(x**3+84*x*x+54*x+116)%p
    assert all(monic(x)==(x-7)*(x*x+91*x+56)%p for x in range(p))
    assert all((x*x+91*x+56)%p for x in range(p))
    assert all(pow(comb(6,j),e-1,p)==(-1)**j%p for j in range(7))
    assert moments(p,a,e,1,4)==(0,0,0)
    plus=moments(p,a,e,1+p,4)[2]
    minus=moments(p,a,e,1-p,4)[2]
    d=(plus-minus)%p**4
    c=(plus+minus)%p**4
    assert d%p**3==c%p**3==0
    assert d//p**3*pow(2,-1,p)%p==75 and c//p**3*pow(2,-1,p)%p==93
    assert [z for z in range(p) if z*(75+93*z)%p==0]==[0,118]
    for z in (0,1,2,118,119):
        assert A(p,a,e,1,1+p*z,4)==p**3*(a**4*117*(75*z+93*z*z)%p)
    r0=pow(a,-1,p**6)
    sig,K,_=moments(p,a,e,r0,2)
    assert K%p==sig%p==0 and K//p!=0
    assert 117*(K//p)*pow(a*(sig//p),-1,p)%p==86
    assert L(p,a,e,1,r0+86*p**3,5)==0
    return 2*p+15


def six_entry():
    p,a,e=1619,6,592
    m=p**3
    r0=pow(a,-1,p**7)
    assert all(p%d for d in range(2,isqrt(p)+1))
    U,Z=[interp(b,p,e,r0,3) for b in (5,10)]
    assert (U,Z)==(2787958958,3065770263)
    S,K,V=moments(p,a,e,r0,3)
    assert S==(2*(1+U+Z))%m==3220139126
    assert K==((115+19*U-29*Z)*pow(12,-1,m))%m==1286*p*p
    assert a**4*V%m==K
    assert harmonic(p)==1086 and S%p==1553
    assert A(p,a,e,1,r0,3)==1533*p*p
    d=pow(a*S,-1,p)
    assert 1533*d%p==499 and 1086*1286*d%p==1134
    assert L(p,a,e,1,r0+499*p**5,6)==0
    return 9


def main():
    a,b,c,d,e=square_class(),new_alternating(),double_residue(),alternating_split(),six_entry()
    print(f"{a} square-class checks, {b} alternating/named checks, {c+d} double-disc checks, {e} six-entry witnesses passed.")


if __name__=="__main__":
    main()

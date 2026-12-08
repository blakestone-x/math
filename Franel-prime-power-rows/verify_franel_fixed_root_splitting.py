"""Exact replay for the Franel fixed-root and eleven-entry results."""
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


def cubic(p,a,tau):
    u=a*a
    return (6,-4,(-u-5-24*tau)%p,(u+3+72*tau)%p)


def vals(p,P,x):
    A,B,C,D=P
    return ((A*x**3+B*x*x+C*x+D)%p,
            (3*A*x*x+2*B*x+C)%p,(6*A*x+2*B)%p)


def leading_patterns():
    n=0
    for p in (11,13,17,19,23,29,31,37,43,47,53,59,61,71):
        iv=lambda k:pow(k,-1,p)
        z=2*iv(9)%p
        for a in range(7,p,2):
            for tau in range(p):
                P=cubic(p,a,tau)
                v0,v1,vz=vals(p,P,0),vals(p,P,a),vals(p,P,z)
                assert (v0[:2]==(0,0))==((a*a+6)%p==0 and tau==iv(24))
                assert (v1[:2]==(0,0))==((3*a**3-14*a*a+6*a+3)%p==0
                            and tau==(17*a*a-8*a-5)*iv(24)%p)
                if v1==(0,0,0):
                    assert (p,a)==(19,15)
                    assert 3*(a-3)==36 and pow(36,(p-1)//2,p)==1
                    assert any(
                        pow(comb(a-1,j),(p-1)//2,p)!=(-1)**j%p for j in range(a))
                assert (vz==(0,0,0))==(a*a%p==-1774*iv(243)%p and tau==343*iv(5832)%p)
                assert ((v0[0],v1[0])==(0,0))==(tau==-(a*a+3)*iv(72)%p
                            and (4*a*a-3*a-3)%p==0)
                if (v0[0],v1[0])==(0,0):
                    w=(2*iv(3)-a)%p
                    assert w not in (0,a)
                    assert all(vals(p,P,x)[0]==0 and vals(p,P,x)[1]!=0 for x in (0,a,w))
                n+=1
    # The excluded p=47 fourth-order candidate is the even anchor 42.
    assert vals(47,cubic(47,42,(17*42**2-8*42-5)*pow(24,-1,47)%47),42)==(0,0,0)
    return n+1


def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0


def factorial_logs():
    tests=0
    for p in (13,17,31,101,179,491):
        m=p*p
        for a in range(7,min(p,34),2):
            n=a-1
            U=((5*n-2)*n*pow(24,-1,m))%m
            G=sum(2*(-1)**(k-1)*comb(n-1,k-1)*principal_ell(k,p)
                  for k in range(1,n+1))
            T=sum(2*(-1)**(k-1)*(U*comb(n-1,k-1)-n*(n-1)*choose(n-3,k-2))*
                  principal_ell(k,p) for k in range(1,n+1))
            g,_,t,_=weighted_moments(p,a)
            assert (G%m,T%m)==(g,t)
            tests+=2
    return tests


def eleven():
    a=11
    residues=[z for z in range(840) if z%24==11 and z%5 in (1,4) and z%7 in (1,2,4)]
    assert residues==[11,179,491,611,659,779]
    n=1
    for p in (13,17,31,41,59,71,179,491,659):
        v=(p-1)&-(p-1)
        m=(p-1)//v
        e=m+1
        wx=[pow(b,m,p) for b in (2,3,5,7)]
        ok=all(pow(comb(10,j),e-1,p)==(-1)**j%p for j in range(11))
        assert ok == (wx==[p-1,1,1,p-1])
        if p%4==3:
            assert ok == (p%840 in residues)
        g,_,t,_=weighted_moments(p,a)
        lam=lambda k:principal_ell(k,p)
        assert g%p==(-824*lam(2)-144*lam(3)+250*lam(5)+168*lam(7))%p
        assert t%p==(1340*lam(2)+1800*lam(3)-1300*lam(5)-420*lam(7))%p
        n+=4
    for p,e,H,g,t,res,digit in ((179,90,12,1,33,[],36),(491,246,22,288,13,[192],249)):
        assert all(p%d for d in range(2,isqrt(p)+1))
        assert harmonic(p)==H
        G,_,T,_=weighted_moments(p,a)
        assert (G%p,T%p)==(g,t)
        tau=t*pow(g,-1,p)%p
        P=cubic(p,a,tau)
        assert [x for x in range(p) if vals(p,P,x)[0]==0]==res
        assert not {0,a}.intersection(res) and all(vals(p,P,x)[1] for x in res)
        ai=pow(a,-1,p**5)
        S,K,V=moments(p,a,e,ai,3)
        assert S%p==K%p==0 and K//p%p
        assert H*K//p*pow(a*(S//p),-1,p)%p==digit
        assert A(p,a,e,1,ai,2)==p*(H*(K//p)%p)
        assert L(p,a,e,1,ai+digit*p**3,5)==0
        assert L(p,a,e,1,1,6)==0
        n+=p+10
    return n


def nonalternating():
    p,a,e=149,11,12
    r=-pow(6*a,-1,p**3)
    r0=pow(a,-1,p**6)
    H=harmonic(p)
    S,K,_=moments(p,a,e,r0,2)
    assert H==91 and S%p==90 and K==121*p
    assert 6*a*a+19==5*p and r%p==79
    assert moments(p,a,e,r,2)[2]==54*p
    assert a**4*H*54%p==32
    assert [z for z in range(p) if moments(p,a,e,z,1)[2]==0]==sorted([0,r%p,r0%p])
    for z in (0,1,2,p-1):
        assert A(p,a,e,1,r+p*z,2)==32*p
    assert H*(K//p)*pow(a*S,-1,p)%p==79
    assert A(p,a,e,1,r0,2)==134*p
    assert L(p,a,e,1,r0+79*p**4,5)==0
    return p+12


def main():
    a,b,c,d=leading_patterns(),factorial_logs(),eleven(),nonalternating()
    print(f"{a} multiplicity, {b} factorial log, {c} alternating eleven-entry, {d} nonalternating disc checks passed.")


if __name__=="__main__":
    main()

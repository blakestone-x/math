"""Exact five-adic ordinary Franel classification replay; Python stdlib."""
from fractions import Fraction
from functools import lru_cache
from math import comb

P=5


def strip(n):
    s=0
    while n%5==0:
        s,n=s+1,n//5
    return s,n


def weights(N,h):
    a=N
    q,a=strip(N)
    m=5**h
    w=1
    yield w
    for k in range(1,N):
        s,u=strip(k)
        w=w*(1-a*5**(q-s)*pow(u,-1,m))%m
        yield w
    assert w==(-1 if N%2==0 else 1)%m


def psi(w,e,r,h):
    return pow(w,r+5**(h-1)*((e-r)%4),5**h)


def L(a,e,q,r,h,literal=False):
    P=5**q
    N=a*P
    m=5**h
    assert N<=12500
    ww=((-1)**k*comb(N-1,k) for k in range(N)) if literal else weights(N,h+q)
    S=sum(psi(w,e,r,h+q) for w in ww)%(P*m)
    assert S%P==0
    return (1-N*r)*(S//P)%m


def A(a,e,q,r,h,literal=False):
    m=5**(3*q+h)
    F=(L(a,e,q,r,3*q+h,literal)-L(a,e,q-1,r,3*q+h,literal))%m
    assert F%5**(3*q)==0
    return F//5**(3*q)


@lru_cache(None)
def eta(h):
    m=5**(2*h)
    x=sum(pow(k,-2,m) for k in range(1,5**h) if k%5)%m
    assert x%5**h==0
    return x//5**h


def K(J,j,e,r,h):
    q,a=strip(J)
    s,u=strip(j)
    d=q-s
    m=5**(h+3*d)
    unit=a*pow(u,-1,m)%m
    y=5**d*unit%m
    x=(1-psi(1-y,e,r,h+3*d))%m
    assert x%5**d==0
    mid=5**(h+2*d)
    f=(x//5**d)*pow(unit,-1,mid)%mid
    g=((1+(r-1)*y*pow(2,-1,mid))*f-r)%mid
    assert g%5**(2*d)==0
    mod=5**h
    G=(g//5**(2*d))*pow(unit,-2,mod)%mod
    c=-r*(r-1)*(r+1)*pow(12,-1,mod)
    return (c*(f-r)+r*pow(2,-1,mod)*((1-y)*G-c))%mod


def V(a,e,h,r):
    J=a*5**(h-1)
    assert J<=125
    m=5**h
    c=-r*(r-1)*(r+1)*pow(12,-1,m)
    ans=c*(1-3*r*pow(2,-1,m))
    for j,b in enumerate(weights(J,h),1):
        if j<J:
            ans+=psi(b,e,r,h)*K(J,j,e,r,h)
    return ans%m


def add(*args):
    out=[0]*max(map(len,args))
    for x in args:
        for j,c in enumerate(x):
            out[j]=(out[j]+c)%5
    return out


def mul(*args):
    out=[1]
    for x in args:
        z=[0]*(len(out)+len(x)-1)
        for i,a in enumerate(out):
            for j,b in enumerate(x):
                z[i+j]=(z[i+j]+a*b)%5
        out=z
    return out


def canon(x):
    x=list(x)
    while len(x)>1 and x[-1]==0:
        x.pop()
    return x


def table():
    # Scalar, roots (with multiplicity) and the residual polynomial in ascending order.
    b={
      (1,0):((1,(0,1,-1),(4,3,1)),(3,(0,1,-1,-1),(1,))),
      (2,0):((4,(0,),(2,3,2,4,1)),(1,(0,),(2,2,3,1))),
      (3,0):((4,(0,),(2,2,2,1,1)),(4,(0,),(3,2,2,1))),
      (3,2):((3,(0,0,2),(3,3,1)),(3,(0,2),(2,4,1))),
      (4,0):((1,(0,1,-1),(4,2,1)),(2,(0,-1,1,1),(1,))),
      (4,2):((2,(0,2),(1,)),(2,(0,2),(1,))),
    }
    b[1,2]=b[1,0];b[2,2]=b[2,0]
    n=0
    for (a,e),pair in b.items():
        W=[pow(comb(a-1,j),e,5) for j in range(a)]
        S=sum(W)%5
        M=sum(w*(j-(a-1)*pow(2,-1,5))**2 for j,w in enumerate(W))%5
        r=[0,1]
        c2=mul([-pow(12,-1,5)],r,[-1,1],[1,1])
        one=mul([pow(2,-1,5)*M],r,[3,-a])
        two=mul([pow(8,-1,5)*(1-a*a)*S],r,[1,-a])
        three=mul([a*a*S],c2,[1,-3*a*pow(2,-1,5)])
        general=mul([4*a],add(one,two,three))
        ex=[0,-a**5*S,0,0,0,a**5*S]
        for k,(scalar,roots,rest) in enumerate(pair):
            target=mul([scalar],*([-z,1] for z in roots),rest)
            assert canon(target)==canon(add(general,ex) if k==0 else general)
            assert all(sum(c*z**i for i,c in enumerate(rest))%5 for z in range(5))
            n+=6
    return n


def finite_residues():
    n=0
    assert A(3,2,1,625,8,True)==156250
    n+=1
    for a,e,r,top,tail in ((3,2,2,15,15),(4,2,2,15,15),(4,0,-1,10,5),(4,0,1,20,15)):
        assert A(a,e,1,r,2,True)==top
        for q in (2,3):
            assert A(a,e,q,r,2,True)==tail
        assert a**4*eta(2)*V(a,e,2,r)%25==tail
        n+=4
    for a,e,precision,bottom,tail,until in ((3,2,3,5,75,5),(4,0,2,5,20,3)):
        m=5**precision
        r=pow(a,-1,m)
        assert A(a,e,1,r,2,True)==bottom
        for q in range(2,until+1):
            assert A(a,e,q,r,precision,q<=3)==tail
        assert a**4*eta(precision)*V(a,e,precision,r)%m==tail
        n+=until+1
    return n


def lift(a,e,q,deriv,b,precision):
    r=pow(a,-1,5)
    for h in range(1,precision):
        x=L(a,e,q,r,h+b+1)
        assert x%5**(h+b)==0
        r=(r-5**h*(x//5**(h+b))*pow(deriv,-1,5))%5**(h+1)
    assert L(a,e,q,r,precision+b)==0
    return r


def direct_root_replay():
    n=0
    cases=((2,0,1,0,3,4,3,4),(2,2,1,0,3,4,3,4),(3,0,1,0,3,1,3,1),
           (3,2,2,0,4,2,5,1),(4,0,4,0,4,1,4,4),(4,2,3,1,2,3,2,3))
    for a,e,d,b,v0,u0,M,u in cases:
        roots=[lift(a,e,q,d,b,12) for q in (0,1,2,3)]
        assert (roots[1]-roots[0])%5**(v0+1)==u0*5**v0
        for q in (1,2):
            v=3*q+M
            assert (roots[q+1]-roots[q])%5**(v+1)==u*5**v
        n+=3
    for e in (0,2):
        for q in range(4):
            assert L(1,e,q,1,6,True)==0
            n+=1
    return n


def main():
    a=table();b=finite_residues();c=direct_root_replay()
    print(f"{a} exact polynomial/no-root checks, {b} finite witnesses, and {c} direct root displacement checks passed.")


if __name__=="__main__":
    main()

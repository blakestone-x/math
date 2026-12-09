"""Exact root and primitive-prime certificates for the two odd quadratic rows."""
from math import isqrt

def prime(x):
    return x>=2 and all(x%y for y in range(2,isqrt(x)+1))

def lift(p,a,e,q,kmax):
    M=p**(kmax+2); n=a*p**q-1; c=1
    wcache={x:pow(x,p**(kmax+1),M) for x in range(1,p)}
    terms=[]
    for k in range((n+1)//2):
        w=wcache[c%p]
        terms.append((pow(w,e,M),c*pow(w,-1,M)%M))
        if k+1 < (n+1)//2:
            u,v=n-k,k+1
            while v%p==0:
                assert u%p==0
                u//=p;v//=p
            c=c*u*pow(v,-1,M)%M
    def val(x):
        return 2*sum(w*pow(b,x,M) for w,b in terms)%M
    B,D,x={43:(28,5,3),79:(4,7,22)}[p]
    slope=(B+2*D*x)%p
    for j in range(1,kmax):
        h=val(x); assert h%p**(j+2)==0
        x+=p**j*(-(h//p**(j+2))*pow(slope,-1,p)%p)
    assert val(x)==0
    return x

def main():
    for p,a,e,ells in [(43,32,21,[31,1361,57329,2464733,109401587]),
                       (79,8,39,[7,557,43691,3451297,311600603])]:
        P=p*p; N=a*P
        assert P>57*a and N+2<2**16 and P>2*a
        rr=[lift(p,a,e,q,5) for q in range(3)]
        assert rr=={43:[70025546,119927820,89158611],
                    79:[997132492,2560794423,1625992479]}[p]
        rr+=2*[rr[-1]]
        for q,(ell,x) in enumerate(zip(ells,rr)):
            P=p**q; N=a*P; n=N-1; h=N-ell
            assert prime(ell) and ell> N//2 and (p*(p-1))%ell
            assert (q==0 and h==1 or q>0 and 0<h<P) and h%2
            assert x>(n+3)//4
            print(f"p={p} q={q}: ell={ell}, nonzero root={x} mod p^5, integer cutoff={(n+3)//4}")
if __name__=="__main__":
    main()

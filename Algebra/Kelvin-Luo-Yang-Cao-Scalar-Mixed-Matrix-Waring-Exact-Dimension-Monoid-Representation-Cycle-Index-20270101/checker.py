from itertools import product
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from math import prod
import sympy as sp

# Polynomials stored low to high coefficients, monic where needed.
@lru_cache(None)
def irreducibles(q,n):
    x=sp.Symbol('x'); out=[]
    for d in range(1,n+1):
        for a in product(range(q),repeat=d):
            f=tuple(a)+(1,)
            if sp.Poly.from_list(list(reversed(f)),x,modulus=q).is_irreducible:
                out.append(f)
    return tuple(out)

def pmul(a,b,g,q):
    d=len(g)-1; c=[0]*(2*d-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j]=(c[i+j]+u*v)%q
    for i in range(2*d-2,d-1,-1):
        v=c[i]
        for j in range(d): c[i-d+j]=(c[i-d+j]-v*g[j])%q
    return tuple(c[:d])

def ppow(a,k,g,q):
    d=len(g)-1; r=(1,)+(0,)*(d-1)
    while k:
        if k&1:r=pmul(r,a,g,q)
        a=pmul(a,a,g,q);k//=2
    return r

def peval(f,a,g,q):
    d=len(g)-1;r=(0,)*d
    for c in reversed(f):
        r=pmul(r,a,g,q);r=((r[0]+c)%q,)+r[1:]
    return r

def xmod(g,q):
    d=len(g)-1
    return ((-g[0])%q,) if d==1 else (0,1)+(0,)*(d-2)

def imagepoly(g,k,q,fs):
    a=ppow(xmod(g,q),k,g,q)
    return next(f for f in fs if (len(g)-1)%(len(f)-1)==0 and not any(peval(f,a,g,q)))

def reflected(f,a,q):
    # (-1)^d f(a-x)
    import math
    d=len(f)-1
    return tuple(sum(f[i]*math.comb(i,j)*a**(i-j)*(-1)**(d+j) for i in range(j,d+1))%q for j in range(d+1))

@lru_cache(None)
def parts(n,cap=None):
    if n==0:return ((),)
    cap=min(n,n if cap is None else cap)
    return tuple((j,)+p for j in range(cap,0,-1) for p in parts(n-j,j))

@lru_cache(None)
def central(q,d,lam):
    c=Fraction(q**(d*sum(sum(x>=j for x in lam)**2 for j in range(1,max(lam,default=0)+1))))
    for m in Counter(lam).values():
        for j in range(1,m+1):c*=1-Fraction(1,q**(d*j))
    assert c.denominator==1
    return c.numerator

def split(lam,D,repeat):
    return tuple(sorted([(s-i)//D+1 for s in lam for i in range(1,min(s,D)+1)]*repeat,reverse=True))

def localweights(q,n,k):
    fs=tuple(f for f in irreducibles(q,n) if f!=(0,1)); tabs={f:{():Fraction(1)} for f in fs}
    D=1; kk=k
    while kk%q==0: D*=q;kk//=q # q prime in exact diagnostic
    for g in fs:
        f=imagepoly(g,k,q,fs);e=len(g)-1;d=len(f)-1
        old=tabs[f];new=defaultdict(Fraction)
        for a,wt in old.items():
            for m in range((n-d*sum(a))//e+1):
                for b in parts(m):
                    z=tuple(sorted(a+split(b,D,e//d),reverse=True))
                    new[z]+=wt/Fraction(central(q,e,b))
        tabs[f]=dict(new)
    return tabs

def countseries(q,n,k,l,a,tabs):
    A=tabs[k];B=tabs[l]; coeff=[Fraction(1)]+[Fraction(0)]*n
    for f,local in A.items():
        h=reflected(f,a,q)
        if h==(0,1):continue
        d=len(f)-1; factor=defaultdict(Fraction)
        for lam,r in local.items():
            if lam in B[h]:factor[d*sum(lam)]+=central(q,d,lam)*r*B[h][lam]
        coeff=[sum(coeff[i-j]*v for j,v in factor.items() if j<=i) for i in range(n+1)]
    out=coeff[n]*prod(q**n-q**i for i in range(n))
    assert out.denominator==1
    return out.numerator

def mmul(A,B,n,q):
    return tuple(sum(A[i*n+k]*B[k*n+j] for k in range(n))%q for i in range(n) for j in range(n))

def inv(A,n,q):
    R=[list(A[i*n:(i+1)*n]) for i in range(n)]
    for j in range(n):
        i=next((i for i in range(j,n) if R[i][j]),None)
        if i is None:return False
        R[i],R[j]=R[j],R[i]; p=pow(R[j][j],-1,q)
        for i in range(j+1,n):
            t=R[i][j]*p%q
            R[i]=[(a-t*b)%q for a,b in zip(R[i],R[j])]
    return True

def brute_powers(q,n,ks):
    C={k:Counter() for k in ks}; mx=max(ks)
    for A in product(range(q),repeat=n*n):
        if not inv(A,n,q):continue
        B=A
        for k in range(1,mx+1):
            if k in C:C[k][B]+=1
            if k<mx:B=mmul(A,B,n,q)
    return C

def brute_count(q,n,k,l,a,C):
    return sum(v*C[l].get(tuple(((a if i//n==i%n else 0)-x)%q for i,x in enumerate(A)),0) for A,v in C[k].items())

@lru_cache(None)
def field_powers(q,d,k):
    g=next(f for f in irreducibles(q,d) if len(f)==d+1)
    return frozenset(ppow(a,k,g,q) for a in product(range(q),repeat=d) if any(a))

def field_ok(q,d,k,l,a):
    H=field_powers(q,d,k);K=field_powers(q,d,l)
    return any(tuple(((a if i==0 else 0)-x)%q for i,x in enumerate(b)) in K for b in H)

def monoid_ok(q,n,k,l,a):
    D=[d for d in range(1,n+1) if field_ok(q,d,k,l,a)]; yes=[True]+[False]*n
    for i in range(1,n+1):yes[i]=any(i>=d and yes[i-d] for d in D)
    return yes[n]

def v2(k):return (k&-k).bit_length()-1

def main():
    checks=zero=0
    for q,n,ks in [(2,1,[1,2,3,4,6,7]),(2,2,[1,2,3,4,6,7]),(2,3,[1,2,3,4,6,7]),(2,4,[1,2,3,4,6,7]),(3,1,[1,2,3,4,6,8]),(3,2,[1,2,3,4,6,8]),(3,3,[1,2,3,4,6,8]),(5,1,[1,2,3,4,5,8]),(5,2,[1,2,3,4,5,8])]:
        C=brute_powers(q,n,ks);tabs={k:localweights(q,n,k) for k in ks}
        for k,l,a in product(ks,ks,range(q)):
            exact=brute_count(q,n,k,l,a,C)
            formula=countseries(q,n,k,l,a,tabs)
            assert exact==formula,(q,n,k,l,a,exact,formula)
            assert bool(exact)==monoid_ok(q,n,k,l,a),(q,n,k,l,a,exact)
            checks+=1
            if a==0:
                bound=(q==2 or pow(q,n,2**(min(v2(k),v2(l))+1))==1)
                assert bool(exact)==bound
                zero+=1
        print(f'q={q}, n={n}: GL={sum(C[ks[0]].values())}, checks={len(ks)**2*q}',flush=True)
    for n in [5,7,9]:
        k=2**n-1
        assert not field_ok(2,n,k,k,1)
        assert field_ok(2,2,k,k,1) and field_ok(2,n-2,k,k,1)
        assert monoid_ok(2,n,k,k,1)
    print(f'PASS {checks} ordered mixed-exponent scalar count/monoid comparisons; {zero} zero-modulus comparisons; 3 strict single-field counterexamples')
if __name__=='__main__':main()

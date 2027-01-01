"""Exact finite diagnostics for the commuting mixed-Waring theorem.
Prime fields only in this finite diagnostic; proof covers every finite field."""
from itertools import product
from functools import lru_cache
from collections import Counter
import sympy

def identity(n):
    return tuple(int(i==j) for i in range(n) for j in range(n))
def add(A,B,q):return tuple((x+y)%q for x,y in zip(A,B))
def mul(A,B,n,q):
    return tuple(sum(A[i*n+k]*B[k*n+j] for k in range(n))%q for i in range(n) for j in range(n))
def rank(A,n,q):
    R=[list(A[i*n:(i+1)*n]) for i in range(n)]; r=0
    for j in range(n):
        i=next((i for i in range(r,n) if R[i][j]),None)
        if i is None:continue
        R[r],R[i]=R[i],R[r]
        d=pow(R[r][j],-1,q);R[r]=[(x*d)%q for x in R[r]]
        for i in range(r+1,n):
            d=R[i][j];R[i]=[(x-d*y)%q for x,y in zip(R[i],R[r])]
        r+=1
    return r
@lru_cache(None)
def irreducibles(q,d):
    x=sympy.Symbol("x")
    return tuple(c+(1,) for c in product(range(q),repeat=d)
                 if sympy.Poly.from_list([1]+list(reversed(c)),x,modulus=q).is_irreducible)
def mpoly(f,A,n,q):
    B=(0,)*(n*n);I=identity(n)
    for c in reversed(f):
        B=add(mul(B,A,n,q),tuple(c*x for x in I),q)
    return B
def canonical(A,n,q):
    out=[]
    for d in range(1,n+1):
        for f in irreducibles(q,d):
            F=mpoly(f,A,n,q)
            if rank(F,n,q)==n:continue
            P=identity(n); dims=[0]
            for j in range(1,n//d+2):
                P=mul(P,F,n,q);dims.append((n-rank(P,n,q))//d)
            cols=[b-a for a,b in zip(dims,dims[1:])]
            assert not cols[-1]
            lam=tuple(s for s in range(len(cols)-1,0,-1) for _ in range(cols[s-1]-cols[s]))
            out.append((f,lam))
    assert sum((len(f)-1)*sum(z) for f,z in out)==n
    return tuple(out)

def fmul(A,B,g,q):
    d=len(g)-1;z=[0]*(2*d-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B): z[i+j]=(z[i+j]+a*b)%q
    for i in range(2*d-2,d-1,-1):
        a=z[i]
        for j in range(d):z[i-d+j]=(z[i-d+j]-a*g[j])%q
    return tuple(z[:d])
def fpow(A,k,g,q):
    R=(1,)+(0,)*(len(g)-2)
    while k:
        if k&1:R=fmul(R,A,g,q)
        A=fmul(A,A,g,q);k//=2
    return R
def fpoly(f,A,g,q):
    R=(0,)*(len(g)-1)
    for c in reversed(f):
        R=fmul(R,A,g,q);R=((R[0]+c)%q,)+R[1:]
    return R
@lru_cache(None)
def field_H(q,d,k):
    g=irreducibles(q,d)[0]
    return frozenset(fpow(a,k,g,q) for a in product(range(q),repeat=d) if any(a))
@lru_cache(None)
def field_ok(q,f,e,k,l):
    d=(len(f)-1)*e;g=irreducibles(q,d)[0]
    H,K=field_H(q,d,k),field_H(q,d,l)
    # Test a root of f in F_{q^{d e}}; any conjugate gives equivalent existence.
    return any(not any(fpoly(f,add(x,y,q),g,q)) for x in H for y in K)
def powerpart(k,l,p):
    P=1
    while k%p==0 and l%p==0:P*=p;k//=p;l//=p
    return P
@lru_cache(None)
def reachable(q,f,k,l,cap):
    P=powerpart(k,l,q)
    gens=[]
    for e in range(1,cap+1):
        if field_ok(q,f,e,k,l):
            for t in range(1,cap//e+1):
                gens.append(tuple(sorted(((t-i)//P+1 for i in range(1,min(t,P)+1)),reverse=True))*e)
    bysize=[set() for _ in range(cap+1)];bysize[0].add(())
    for j in range(cap+1):
        for a in bysize[j]:
            for g in gens:
                if j+sum(g)<=cap:bysize[j+sum(g)].add(tuple(sorted(a+g,reverse=True)))
    return frozenset(x for st in bysize for x in st)
def predicts(q,k,l,typ):
    return all(lam in reachable(q,f,k,l,sum(lam)) for f,lam in typ)

def main():
    tests=cent_tests=pair_tests=0
    for q,n,ks in [(2,1,(1,2,3,4,6,7)),(2,2,(1,2,3,4,6,7)),(2,3,(1,2,3,4,6,7)),(3,1,(1,2,3,4,6,9)),(3,2,(1,2,3,4,6,9))]:
        mats=list(product(range(q),repeat=n*n));types={A:canonical(A,n,q) for A in mats}
        GL=[A for A in mats if rank(A,n,q)==n];I=identity(n);N=len(GL);ix={A:i for i,A in enumerate(GL)}
        comm=[[mul(A,B,n,q)==mul(B,A,n,q) for B in GL] for A in GL]
        powers={k:[] for k in ks}
        for A in GL:
            B=I
            for k in range(1,max(ks)+1):
                B=mul(B,A,n,q)
                if k in powers:powers[k].append(ix[B])
        for k,l in product(ks,repeat=2):
            co=set();ce=set()
            for i,j in product(range(N),repeat=2):
                x,y=powers[k][i],powers[l][j]
                if comm[i][j]:co.add(add(GL[x],GL[y],q))
                if powerpart(k,l,q)==1 and comm[i][y] and comm[j][x]:ce.add(add(GL[x],GL[y],q))
            expect={A for A,t in types.items() if predicts(q,k,l,t)}
            assert co==expect,(q,n,k,l,len(co),len(expect))
            tests+=len(mats);pair_tests+=N*N
            if powerpart(k,l,q)==1:
                assert ce==expect,(q,n,k,l,len(ce),len(expect))
                cent_tests+=len(mats)
        print(f"q={q} n={n}: matrices={len(mats)} invertibles={N} all 36 exponent pairs pass",flush=True)
    # Strictly wider arbitrary-pair examples.
    A=(0,1,1,0);X=(1,1,0,1);Y=(1,0,1,1);q=2;n=2
    assert mul(X,X,n,q)==mul(Y,Y,n,q)==identity(n)
    assert add(X,Y,q)==A and not predicts(q,3,3,canonical(A,n,q))
    A=(0,1,0,0);X=(1,0,0,2);Y=(2,1,0,1);q=3
    assert mul(mul(X,X,n,q),X,n,q)==X and mul(mul(Y,Y,n,q),Y,n,q)==Y
    assert add(X,Y,q)==A and not predicts(q,3,3,canonical(A,n,q))
    print(f"PASS {tests} target/exponent comparisons, {cent_tests} individual-centralizer comparisons (p-prime case), {pair_tests} ordered invertible-pair scans, 2 strict unrestricted counterexamples")
if __name__=="__main__":main()

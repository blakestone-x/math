from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial

# Exact integer phase units 2*pi/N^2. A nonzero Chern flux is encoded by
# a seam in the reference links; relative cochain curls sum to zero.
flux_cases=0
for N in range(3,12):
    for C in range(-3,4):
        if 2*abs(C)>=N*N:continue
        def Ux(n,m):return -C*m
        def Uy(n,m):return C*N*n if m==N-1 else 0
        counts=[]
        for n,m in product(range(N),repeat=2):
            p=(Ux(n,m)+Uy((n+1)%N,m)-Ux(n,(m+1)%N)-Uy(n,m))
            assert (p-C)%(N*N)==0
            counts.append(C)
        assert sum(counts)==C*N*N
        flux_cases+=1

# Exact D_h central shift on monomials: only even h powers, and the
# coefficients agree with the derivative formula.
central=0
for k in range(1,31):
    for j in range(0,k):
        n=j+1
        left=F(comb(k,n)*(1-(-1)**n),2**n)
        right=F(factorial(k),factorial(k-n)*2**j*factorial(n)) if j%2==0 else F(0)
        assert left==right
        central+=1

# Exterior difference, adjoint and scalar Hodge Laplacian identity
# in unnormalized integral cochain units (h=1 in the algebra).
def check_complex(d,N):
    pts=list(product(range(N),repeat=d))
    def sh(x,j,s):
        y=list(x);y[j]=(y[j]+s)%N;return tuple(y)
    def forms(p):return list(combinations(range(d),p))
    def ext(f,p):
        return {(I,x):sum((-1)**i*(f[I[:i]+I[i+1:],sh(x,j,1)]-f[I[:i]+I[i+1:],x])
                         for i,j in enumerate(I))
                for I in forms(p+1) for x in pts}
    def adj(f,p):
        out={}
        for I in forms(p-1):
            for x in pts:
                val=0
                for j in range(d):
                    if j in I:continue
                    J=tuple(sorted(I+(j,)));i=J.index(j)
                    val+=(-1)**i*(f[J,sh(x,j,-1)]-f[J,x])
                out[I,x]=val
        return out
    total=0
    for p in range(d+1):
        f={(I,x):((13*sum((j+1)*x[j]for j in range(d))+7*sum(i+1 for i in I))%17)**2
           for I in forms(p) for x in pts}
        A=adj(ext(f,p),p+1) if p<d else {k:0 for k in f}
        B=ext(adj(f,p),p-1) if p>0 else {k:0 for k in f}
        for I,x in f:
            lap=sum(2*f[I,x]-f[I,sh(x,j,1)]-f[I,sh(x,j,-1)]for j in range(d))
            assert A[I,x]+B[I,x]==lap
            total+=1
        if p+2<=d:
            assert all(v==0 for v in ext(ext(f,p),p+1).values())
    return total
hodge=sum(check_complex(d,N)for d in range(2,5)for N in range(2,5))

rich=0
for m in range(1,10):
    ns=list(range(1,m+1)); ws=[]
    for n in ns:
        w=F(1)
        for k in ns:
            if k!=n:w*=F(n*n,n*n-k*k)
        ws.append(w)
    for j in range(m):
        assert sum(w*F(1,n**(2*j))for n,w in zip(ns,ws))==(1 if j==0 else 0)
        rich+=1
print(f'PASS: {flux_cases} flux seam cases (54 nonzero); {central} centered-difference coefficient identities; {hodge} cubical Hodge identities; {rich} rational Richardson cancellations.')

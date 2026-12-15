"""Exact unbounded exclusions over the fibers left by the rational sieve."""
from itertools import combinations
from math import gcd, prod, comb
from flint import fmpz, fmpz_poly as Z, nmod_poly as F
import sys
import masks as M

if not __debug__: raise RuntimeError("Enable assertions")
PRIMES=[p for p in range(149,500) if fmpz(p).is_prime()]
EXTRA=([16,11],[130,135])

def cusp(R,p):
    # Echelon columns over Q at the chosen endpoint.
    i=next(i for i,r in enumerate(R) if r[0])
    a=R[i]; b,c=[a[0]*r-r[0]*a for j,r in enumerate(R) if i!=j]
    k=next(i for i in range(1,30) if b[i] or c[i])
    if not (a[0]%p and (b[k]*c[k+1]-c[k]*b[k+1])%p):return 0
    return k

def sample(rev,k):
    if k in M.CENTERS[rev]:
        m,L=M.special[rev,k]
    else:
        m,L=0,[]
        for i in range(3):
            a=k-2*(2-i if rev else i)
            W=[fmpz(a)**j<<(603-j) for j in range(604)]
            vals=[sum(u*v for u,v in zip(row,W)) for row in M.Q]
            L.append([0]*i+(vals[::-1] if rev else vals)+[0]*(2-i))
    d=29-m
    rows=[Z(r[m:]) for r in L]
    assert any(r[0] for r in rows)
    for p in PRIMES:
        h=cusp(rows,p)
        if not h:continue
        # Class {0,0} covered by the consecutive leading orders.
        V=[F([int(x%p) for x in row],p) for row in rows]
        if not all(r.degree()<=d for r in V):raise AssertionError
        def rank2(x,y):
            return any(x[i]*y[j]!=x[j]*y[i] for i,j in combinations(range(3),2))
        W=[r[d] for r in V]
        if not rank2(W,[r[d-1] for r in V]):continue
        if not all(rank2(W,[r(y) for r in V]) for y in range(p)):continue
        bad=False
        for b in range(p):
            for c in range(int(b==0),p):
                K=F([c,b,1],p)
                L=[r%K for r in V]
                if not rank2([r[0] for r in L],[r[1] for r in L]):
                    bad=True;break
            if bad:break
        if not bad:
            print("parameter",rev,k,"base",m,"prime",p,"orders",0,h,h+1,flush=True)
            return
    raise AssertionError((rev,k))

def top_wedge():
    # Up to degree 8 in v, coefficient polynomials in the row coordinate.
    R=[Z([q[603-i] for i in range(9)]) for q in M.Q]+[Z()]
    S=[Z()]
    for f in M.Q:
        h=f(M.T-1)
        S.append(Z([h[603-i] for i in range(9)]))
    return [(i,j,R[i]*S[j]-R[j]*S[i]) for i,j in combinations(range(29),2)]

def norm(a,d,top):
    B=[Z() for i in range(9)]
    for i,j,H in top:
        F0=Z()
        for r in range(j-i):
            F0[27+j-i-1-2*r]=a**(i+r)*d**(27-i-r)
        for j0 in range(9):B[j0]+=H[j0]*F0
    W=Z([M.A[27-i]*a**(27-i)*d**i for i in range(28)])
    assert B[0]==M.A*W and B[0].degree()==54
    fac=B[0].factor()[1]
    R=prod(h for h,m in fac)
    for h,m in fac:
        assert m<=8
        for j in range(m):assert not B[j]%h**(m-j)
    for p in PRIMES:
        if not M.setup(p):continue
        red,X=M.red,M.X
        R0=red(R)
        if R0.degree()!=R.degree() or R0.gcd(R0.derivative())!=1:continue
        if red(B[0]).degree()!=54 or not red(B[0])[0]:continue
        if M.finite_boundary([[[int(v(t)) for v in row] for row in M.U] for t in range(p)]) is None:continue
        c=a*pow(d,-1,p)%p
        # Require that every simultaneous symbol residue is rational.
        if any(f.degree()!=1 for f,m in M.symbol.gcd(red(W)).factor()[1]):continue
        directions=[]
        for beta,m in red(B[0]).roots():
            if M.symbol(beta) or red(W)(beta):continue
            H=F([int(red(B[j])(X+beta)[m-j]) for j in range(m+1)],p)
            if H.degree()!=m or not H[0] or H.gcd(H.derivative())!=1:break
            directions.append((int(beta),m))
        else:
            for b in range(p):
                tests=[]
                for row in M.U:
                    u,v=0*X,0*X
                    for f in row[::-1]:u,v=f-c*v,u-b*v
                    tests.append((u,v))
                D=X**p-X
                for (x,y),(r,s) in combinations(tests,2):
                    D=D.gcd(x*s-y*r)
                if D!=1:break
            else:
                print("constant",a,d,"prime",p,"directions",sorted(directions),flush=True)
                return
    raise AssertionError((a,d))

if __name__=='__main__':
    M.read(sys.argv[1])
    for rev in (0,1):
        for k in M.CENTERS[rev]+EXTRA[rev]:sample(rev,k)
    top=top_wedge()
    for a,d in ((-1,1),(1,1),(-1,4),(1,4),(1,16)):norm(a,d,top)

"""Exact finite checks for the Franel rank and character note. Standard Python."""
from math import comb, isqrt

F = [sum(comb(n,j)**3 for j in range(n+1)) for n in range(313)]

def hankel(p,mod):
    N = (p+1)//2
    return [[F[i+j]%mod for j in range(N)] for i in range(N)]

def mul(A,B,p):
    cols = list(zip(*B))
    return [[sum(x*y for x,y in zip(row,col))%p for col in cols] for row in A]

def scale(A,c,p):
    return [[x*c%p for x in row] for row in A]

def check_actions(p):
    H = hankel(p,p)
    N = len(H)
    m = N-1
    eye = [[int(i==j) for j in range(N)] for i in range(N)]
    # Rows hold the images of the basis monomials, not columns.
    T = [[pow(-8,i,p)*int(j==m-i) for j in range(N)] for i in range(N)]
    U = [[sum((-1)**a*8**(i-a)*comb(i,a)*comb(m-i,j-a)
              for a in range(max(0,j-(m-i)),min(i,j)+1))%p
          for j in range(N)] for i in range(N)]
    assert mul(T,T,p)==scale(eye,pow(-8,m,p),p)
    assert mul(U,U,p)==eye
    assert mul(T,U,p)==scale(mul(U,T,p),(-1)**m,p)
    assert mul(mul(T,H,p),list(zip(*T)),p)==H
    assert mul(mul(U,H,p),list(zip(*U)),p)==scale(H,pow(-3,m,p),p)

def rank_disc(M,p):
    # Symmetric pivoting. If only an off-diagonal is nonzero,
    # replacing one basis vector by a sum makes a diagonal nonzero.
    A = [row[:] for row in M]
    N = len(A)
    disc = 1
    for k in range(N):
        t = next((i for i in range(k,N) if A[i][i]),None)
        if t is None:
            edge = next(((i,j) for i in range(k,N) for j in range(i+1,N)
                         if A[i][j]),None)
            if edge is None:
                return k,disc
            t,j = edge
            A[t] = [(u+v)%p for u,v in zip(A[t],A[j])]
            for row in A:
                row[t] = (row[t]+row[j])%p
        A[k],A[t] = A[t],A[k]
        for row in A:
            row[t],row[k] = row[k],row[t]
        disc = disc*A[k][k]%p
        inv = pow(A[k][k],-1,p)
        for i in range(k+1,N):
            u = A[i][k]*inv%p
            for j in range(k+1,N):
                A[i][j] = (A[i][j]-u*A[k][j])%p
    return N,disc

for p in (5,7,11,13,17,19,23,53,73,163):
    check_actions(p)
print("PASS: two substitutions, squares, commutation and both Gram identities at 10 primes.")

total = 0
first_extra = first_converse = None
for p in list(range(5,164,2))+[313]:
    if any(p%d==0 for d in range(2,isqrt(p)+1)):
        continue
    total += 1
    N = (p+1)//2
    r,D = rank_disc(hankel(p,p),p)
    assert D
    a = p%24
    if a==1:
        if p==73: assert (r,D)==(37,7) and pow(D,36,p)==p-1
        if p==313: assert (r,D)==(157,25) and pow(D,156,p)==1
    else:
        assert r%2==0
        if a==23: assert r%4==0
        signed = D*(-1)**(r//2) if a==11 else D
        assert pow(signed,(p-1)//2,p)==1
    if a in (5,13,17):
        assert (N-r)%2==1
        if N-r>1 and not first_extra:
            first_extra = p
    elif r<N and not first_converse:
        first_converse = p
assert (first_extra,first_converse)==(53,163)
print("PASS: rank and quotient determinant on",total,"primes (5 through 163, plus 313).")
print("PASS: first larger target nullity 53; first non-target singularity 163 (primes > 3).")
print("PASS: class 1 full determinants 7 mod 73 (nonsquare), 25 mod 313 (square).")

def det(A):
    if not A:
        return 1
    return sum((-1)**j*x*det([row[:j]+row[j+1:] for row in A[1:]])
               for j,x in enumerate(A[0]))

for p,r,d,S,unit in (
    (53,24,38,[[52,47,21],[47,37,3],[21,3,12]],19),
    (163,80,95,[[54,145],[145,40]],10)
):
    # Unit elimination in Z/p^2. No rank or valuation inferred from rounding.
    M = p*p
    A = hankel(p,M)
    N = len(A)
    prod = 1
    for k in range(r):
        pivot = A[k][k]
        assert pivot%p
        prod = prod*pivot%p
        for i in range(k+1,N):
            v = A[i][k]*pow(pivot,-1,M)%M
            for j in range(k,N):
                A[i][j] = (A[i][j]-v*A[k][j])%M
    assert prod==d
    assert [row[r:] for row in A[r:]]==scale(S,p,M)
    assert d*det(S)%p==unit
    print("PASS: p=%d, size=%d, rank=%d, valuation=%d, normalized unit=%d"%(p,N,r,N-r,unit))

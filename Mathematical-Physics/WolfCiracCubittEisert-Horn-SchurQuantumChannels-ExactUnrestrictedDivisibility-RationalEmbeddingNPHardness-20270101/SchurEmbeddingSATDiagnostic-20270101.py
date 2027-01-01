# Exact symbolic checks for the sign/nullspace certificates, and a high-precision
# diagnostic for the padded rational-correlation construction.
from itertools import product
from fractions import Fraction
import sympy as s
import mpmath as mp
mp.mp.dps=70
N=1024
m=mp.pi*mp.sqrt(N+1)
# fixed rational m0 satisfying (11)
m0=Fraction(str(mp.nint(m*10**10)/10**10))
mr=mp.mpf(m0.numerator)/m0.denominator
e=1/(100*mr)
assert (N+mp.mpf('.5'))*mp.pi**2 < mr**2 < (N+mp.mpf('1.5'))*mp.pi**2
delta=e/(2*(N+1))
assert mp.sqrt(N+1)*mp.exp(-mr/2)<delta/4
for name,clauses,expect in [
 ('yes',[(0,1,2),(1,2,3)],True),
 ('no',[(0,1,2),(0,1,3),(0,2,3),(1,2,3)],False)]:
    # original 4 vars plus ref
    A=s.zeros(len(clauses),5)
    for i,cl in enumerate(clauses):
        for j in cl: A[i,j]+=1
        A[i,4]=1
    B=s.Matrix.vstack(*(v.T for v in A.T.columnspace()))
    P=s.eye(5)-B.T*(B*B.T).inv()*B
    assert P*P==P and P.T==P and A*P==s.zeros(A.rows,5)
    sols=[z for z in product((-1,1),repeat=5) if A*s.Matrix(z)==s.zeros(A.rows,1)]
    assert bool(sols)==expect
    if sols: assert P*s.Matrix(sols[0])==s.Matrix(sols[0])
    else: assert min(max(abs(t) for t in A*s.Matrix(z)) for z in product((-1,1),repeat=5))>=2
    # Symmetric free-variable block permits exact padded correlation spectral reduction.
    # Ordering: anchor, special, the five original item coordinates, normalized sum of free coords.
    h=N-5
    R=mp.matrix([[mr*mp.mpf(str(P[i,j]))+ (e if i==j else 0) for j in range(5)] for i in range(5)])
    G=mp.matrix(8)
    for i in range(8): G[i,i]=1
    G[0,1]=G[1,0]=mp.exp(-mr/2)
    for i in range(5):
        G[0,i+2]=G[i+2,0]=mp.exp(-R[i,i]/2)
        G[1,i+2]=G[i+2,1]=-mp.exp(-(mr+R[i,i])/2)
        for j in range(i):
            G[i+2,j+2]=G[j+2,i+2]=mp.exp(R[i,j]-(R[i,i]+R[j,j])/2)
    G[0,7]=G[7,0]=mp.sqrt(h)*mp.exp(-(mr+e)/2)
    G[1,7]=G[7,1]=-mp.sqrt(h)*mp.exp(-(2*mr+e)/2)
    for i in range(5):
        G[i+2,7]=G[7,i+2]=mp.sqrt(h)*mp.exp(-(R[i,i]+mr+e)/2)
    G[7,7]=1+(h-1)*mp.exp(-(mr+e))
    vals=mp.eigsy(G,eigvals_only=True)
    fullmin=min(vals[0],1-mp.exp(-(mr+e)))
    assert fullmin>delta/4
    print(f'{name}: sign solutions={len(sols)}, projection rank={P.rank()}, padded C min={mp.nstr(fullmin,14)}, proven lower={mp.nstr(delta/4,14)}')
print('both exact projection and sign tests passed')


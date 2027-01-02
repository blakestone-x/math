# Exact upper bound for the target-wise TV window coefficient.
# No floating arithmetic. See section 7.2, equation (17).
from fractions import Fraction as F
M=512
J=1000
Q=1<<64
A=0
for i in range(M+1):
    v=min(i,M-i)
    g=3*v*M-2*v*v
    den=J*M+i
    s=(Q*M+den-1)//den
    for j in range(1,J+1):
        d=(j*M+i)**2
        s+=(Q*M*M+d-1)//d
    w=1 if i in (0,M) else 2
    A+=w*g*s
C=F(A,2*M**3*Q)+F(4,M*M)
assert C==F(175114139990546672625131997,309485009821345068724781056)
assert C<F(566,1000)
print("PASS upper rational coefficient",C)

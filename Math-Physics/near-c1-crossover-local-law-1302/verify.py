"""Symbolic finite checks for the crossover law. Requires SymPy."""
import sympy as S
from math import factorial as fac, comb
from fractions import Fraction as F
from math import gcd

# Compare coefficient via gamma moments with exp(-x)L_K(x).
for K in range(61):
    for j in range(61):
        by_gamma = F((-1)**j*fac(K+j),fac(K)*fac(j)**2)
        by_poly = sum(F((-1)**j*comb(K,h),fac(h)*fac(j-h))
                      for h in range(min(K,j)+1))
        assert by_gamma==by_poly
print('PASS: 3721 gamma / Laguerre coefficient comparisons.')

def check(f):
    assert S.simplify(f)==0, f

# Write e=X^(-1/2). The two logarithmic expansions isolate normalization.
e,s,u,v,a,d,w=S.symbols('e s u v a d w',positive=True)
K=2*S.pi*s/e**2
theta=S.symbols('theta',real=True)
st=s-theta*e/(2*S.pi)
check(K*(2*S.pi*a*(u-2)/(d*d*w))-4*S.pi**2*(a/e**2)*(u-2)*s/(d*d*w))
log_shift=(K+1)*(-S.log(1-theta*e/(2*S.pi*s)))-theta/e
check(S.series(log_shift,e,0,1).removeO()-theta**2/(4*S.pi*s))
log_gamma=K*(S.log(1+v*e)-v*e)
check(S.series(log_gamma,e,0,1).removeO()+S.pi*s*v**2)
check(s/(e*S.sqrt(2*S.pi*K))-S.sqrt(s)/(2*S.pi))
check(S.sqrt(s)/(S.sqrt(s)/(2*S.pi))-2*S.pi)
print('PASS: scaled kernel argument, tilt and local Gaussian normalization.')

x,y,R=S.symbols('x y R',positive=True)
def mat(x,y):
    return S.Matrix([[y/R**2,-S.I*x],[-S.I*x,y*R**2]])
L=x*x+y*y
A=mat(x,y)
J=S.Matrix([[0,1],[1,0]])
check(A.det()-L)
for t in A.inv()-J*mat(-x/L,y/L)*J:
    check(t)
print('PASS: raw theta Poisson matrix and determinant.')

# Recover c_d(r) recursively by summing over all dth roots,
# rather than by the Mobius divisor expression being tested.
def divisors(n):
    return [d for d in range(1,n+1) if not n%d]
count=0
for Q in range(2,49):
    for r in range(Q):
        C={}
        for k in divisors(Q):
            C[k]=(k if r%k==0 else 0)-sum(C[i] for i in divisors(k) if i<k)
        for j in range(6):
            e=2*j+1
            lhs=sum(F(C[k],k**e) for k in C)
            rhs=0
            for h in divisors(gcd(r,Q)):
                z=F(1,h**(2*j))
                for p in divisors(Q//h):
                    if len(divisors(p))==2: z*=1-F(1,p**e)
                rhs+=z
            assert lhs==rhs and lhs>0
            count+=1
print('PASS:',count,'positive cusp moment identities, Q=2 through 48.')

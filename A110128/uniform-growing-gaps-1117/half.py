"""Independent exact half-gap moments and uniform first-coefficient algebra."""
from itertools import permutations
from fractions import Fraction as Q
from math import comb,factorial,prod
import sympy as S

def ff(n,k):return prod(range(n-k+1,n+1))
checks=0
for m in range(1,5):
    n=2*m
    P={}
    for p in permutations(range(n)):
        g=[p[i+m]-p[i] for i in range(m)]
        k=g.count(m),g.count(-m)
        P[k]=P.get(k,0)+1
    for i in range(m+1):
        for j in range(m+1-i):
            e=Q(sum(c*comb(a,i)*comb(b,j) for (a,b),c in P.items()),factorial(n))
            assert e==Q(ff(m,i+j)**2,factorial(i)*factorial(j)*ff(n,2*(i+j)))
            checks+=1

a,b,c,d,x,k,j=S.symbols('a b c d x k j')
K=2*a*a*b*b-((a+2*c)*b*b+(b+2*d)*a*a)/2
P=((a*a-(a+2*c)*x)*(b*b-(b+2*d)*x))/((1-x)*(1-2*x)*(1-3*x))
lam2=a*a*b*b/(1-x)**2
assert S.expand(S.series(P-lam2,x,0,2).removeO()-2*K*x)==0
assert S.expand(S.series(P-lam2+2*c*d*x/((1-x)*(1-2*x)),x,0,2).removeO()-2*(K+c*d)*x)==0
j,k=S.symbols('j k',integer=True,nonnegative=True)
logq1=S.summation(1,(j,0,k-1))
logq2=S.summation(((2*j+1)**2-(2*j)**2)/2,(j,0,k-1))
assert S.simplify(logq2+logq1**2/2-k*(k+1)/2-k*(k-1))==0
print(f'{checks} exact half-gap mixed factorial moments; symbolic uniform moment coefficients and half-gap cancellation verified.')

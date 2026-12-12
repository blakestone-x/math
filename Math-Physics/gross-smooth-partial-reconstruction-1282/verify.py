"""Exact checks of the reflected inverse, prefix formula and delayed examples."""
from math import comb, factorial
import sympy as s

y, x, B, A = s.symbols('y x B A')
d = y*(1-y)
def flip(f):
    return f.subs(y,1-y)
def check(f):
    assert s.cancel(f)==0, f
def integral(f):
    return sum(c/(i+1) for (i,),c in s.Poly(f,y).terms())
def basis(n,k):
    return comb(n,k)*y**k*(1-y)**(n-k)

# Symbolic family, B > -4, odd amplitude A. The logarithmic part
# has nonzero endpoint contribution 2B; the odd part cancels from E.
g = s.log(1+B*d)+A*d*(1-2*y)
gp = g.diff(y)
E = (1+B*d)**2
assert s.simplify(g+flip(g)-2*s.log(1+B*d))==0
c = gp.subs(y,0)-gp.subs(y,1)
check(c-2*B)
ratios = [x,y,(1-x)/(1-x*y),(1-y)/(1-x*y),1-x*y]
h = s.cancel(E*sum(g.subs(y,u).diff(x).subs(x,0) for u in ratios))
check(h-E*(c+d*flip(gp)))
check(h.subs(y,0)-c)
check(h.subs(y,1)-c)
check((flip(h)-h)/d-E.diff(y))
check((flip(h)/E-c)/d-gp)
print('PASS: symbolic logarithmic plus odd family, endpoint constant and reflected inverse.')

# Reconstruct h exactly in this degree-bounded family via the rational Hilbert matrix.
R = [integral(y**j*h) for j in range(9)]
L = s.degree(h,y)+1
matrix = s.Matrix(L,L,lambda i,j: s.Rational(1,i+j+1))
coeff = matrix.inv()*s.Matrix(R[:L])
check(sum(a*y**i for i,a in enumerate(coeff))-h)
print(f'PASS: {L} moments invert the full polynomial density in this family.')

# Check prefix weights on every monomial of degree <= 8.
count = 0
for n in range(1,13):
    for j in range(9):
        H = []
        for k in range(n+1):
            v = (n+1)*comb(n,k)*sum((-1)**r*comb(n-k,r)*s.Rational(1,k+r+j+1)
                                     for r in range(n-k+1))
            assert v == (n+1)*integral(basis(n,k)*y**j)
            H.append(v)
            count += 1
        D = sum(H[k]*basis(n,k) for k in range(n+1))
        deriv = n*sum(basis(n-1,k)*integral(basis(n+1,k+1)*(y**j).diff(y))
                      for k in range(n))
        check(D.diff(y)-deriv)
        corrected = D-y*(D.subs(y,1)-D.subs(y,0))
        assert corrected.subs(y,0)==corrected.subs(y,1)
        assert s.Poly(s.cancel((flip(corrected)-corrected)/d), y).is_univariate
print(f'PASS: {count} exact moment weights, 108 differentiated polynomials and endpoint repairs.')

for m in range(1,16,2):
    phi = s.expand(d**(m+1))
    odd = phi.diff(y,m)
    check(odd+flip(odd))
    assert odd.subs(y,0)==odd.subs(y,1)==0
    h0 = s.expand(d*flip(odd.diff(y)))
    for p in range(1,m+1):
        exact = 0 if p<m else -factorial(m+1)*integral(phi)
        assert integral(y**(p-1)*h0)==exact
    assert exact < 0
print('PASS: polynomial surrogates with first detection m=1,3,5,7,9,11,13,15.')

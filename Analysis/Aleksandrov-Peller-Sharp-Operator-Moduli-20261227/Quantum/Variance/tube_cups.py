"""Exact multiplication checks for the degree-one obstruction in Section 17."""
from sympy import Matrix, Poly, expand, symbols

t, a, b, c = symbols('t a b c')
poly = Poly((1+c*t)**2 * (1+a*t+b*t*t)**5, t)
f2, f3, f4 = [poly.nth(j) for j in (2,3,4)]
for j, value in enumerate([1,a,b+c**2,a*c**2]):
    assert Poly(poly.nth(j)-value, a, b, c, modulus=2).is_zero
assert Poly((a**2+b)*a+a*b-a**3, a,b,modulus=2).is_zero
print('mod 2 coefficients and annihilation OK')
sub = -f2.subs(b,0)/5
assert expand(f2.subs(b,sub)) == 0
cols = []
for j, f in [(3,f3),(4,f4)]:
    g = expand(f.subs(b,sub))
    print('degree',j,g)
    for k in range(7-j):
        h = Poly(a**k*c**(6-j-k)*g, a, c)
        cols.append([h.coeff_monomial(a**i*c**(6-i)) for i in range(7)])
mat = Matrix(cols).T
print('determinant',mat.det())
assert mat.det() != 0
solution = mat.inv()[:,6]
assert mat*solution == Matrix([0]*6+[1])
print('a^6 certificate',*solution)

import sympy as s
r=s.symbols("r",positive=True)
u=s.atan(r)
v=s.pi/2-u
A=(u+r*r*v-r)/2
g=r*v
R=g*g/(2*A)
assert s.simplify(s.diff(A,r)-r*s.diff(g,r))==0
assert s.simplify(2*A-r*g-u+r)==0
assert s.simplify(g/(2*A)-1/r-(r-u)/(2*A*r))==0
assert s.simplify(s.limit((s.pi/2-R)/r,r,0))==s.Rational(2,3)
assert s.simplify(s.limit(A/(s.pi/2-R)**2,r,0))==9*s.pi/16
print("Three exact identities, transition slope, and quadratic limiting coefficient verified.")

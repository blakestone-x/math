import sympy as S
x,y,z,t=S.symbols('x y z t')
v=S.Matrix([x,y,z])
p=x*x+y*y+z*z
s=1-p*t
I=S.eye(3)
F=s*I+t*v*v.T
G=I-t*v*v.T
zero=lambda expr:S.expand(expr)==0
assert all(zero(a) for a in F*G-s*I)
assert all(zero(a) for a in F.adjugate()-s*G)
assert zero(F.det()-s*s)
assert zero(G.det()-s)
assert zero((1-2*s)*S.trace(F)+4*F.det()-1)
assert zero(S.trace(F)-2*(F*G)[0,0]-1)
assert zero((S.trace(G)-G.det())/2-1)

print("PASS exact matrix identities and three unit-ideal certificates")

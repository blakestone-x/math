import sympy as S
r=S.symbols("r")
z=3*(1+r)/(4*(1+r*r))
p=r**3+3*r**2-11*r+3
for e in (64*z**3-80*z**2+17*z+3,
          z*z-2*z*z*r+3*(z*r)**2-2*z*r):
    num=S.fraction(S.factor(e))[0]
    assert S.rem(num,p,r)==0
v=S.Matrix([1,S.sqrt(2),S.sqrt(2),1])/S.sqrt(6)
G=S.eye(4)-v*v.T
assert S.simplify(G*G-G)==S.zeros(4)
k=S.simplify(G[0,1]*G[1,2]*G[2,3]+
             G[0,2]*G[2,1]*G[1,3])
assert S.simplify(k*G[3,0])>0
assert S.simplify(abs(k)*(S.sqrt(G[0,0]*G[3,3])+
                         abs(G[0,3])))==S.Rational(1,27)
print('exact prior-equation and rank-three Gram checks passed')

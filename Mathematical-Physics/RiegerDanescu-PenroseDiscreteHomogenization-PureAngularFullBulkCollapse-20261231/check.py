import sympy as S
c=(S.sqrt(5)-1)/4
s=S.sqrt(10+2*S.sqrt(5))/4
d=-(S.sqrt(5)+1)/4
h=S.sqrt(10-2*S.sqrt(5))/4
v=[S.sqrt(S.Rational(2,5))*S.Matrix(x) for x in [(1,0),(c,s),(d,h),(d,-h),(c,-s)]]
simp=lambda M:M.applyfunc(S.simplify)
assert simp(sum((x*x.T for x in v),S.zeros(2))-S.eye(2))==S.zeros(2)
J=S.Matrix([[0,-1],[1,0]])
count=0
for E in [S.diag(1,0),S.diag(0,1),S.Matrix([[0,1],[1,0]])]:
    d=[S.simplify(5*(x.T*E*x)[0]-S.trace(E)/2) for x in v]
    assert simp(sum((a*x*x.T for a,x in zip(d,v)),S.zeros(2))-E)==S.zeros(2)
    f=simp(sum(((x.T*E*x)[0]*x*x.T for x in v),S.zeros(2)))
    assert simp(f-(S.trace(E)*S.eye(2)+2*E)/10)==S.zeros(2)
    for i,x in enumerate(v):
        assert S.simplify((d[i]*x).dot(J*x))==0
        count+=1
print(f'3 exact strain-frame identities and {count} zero-transverse stretch identities PASS')
# Rigidity check of four axial forms plus one adjacent corner form: fixed vertex 0,
# coordinates at vertices 1,2,3. Generic cos/sin and unit edge directions.
a,b=S.symbols('a b', real=True, nonzero=True)
e=S.Matrix([1,0]);f=S.Matrix([a,b])
ux=S.symbols('x1 y1 x2 y2 x3 y3')
U=[S.zeros(2,1),S.Matrix(ux[:2]),S.Matrix(ux[2:4]),S.Matrix(ux[4:])]
eqs=[(U[1]-U[0]).dot(e),(U[2]-U[1]).dot(f),(U[2]-U[3]).dot(e),(U[3]-U[0]).dot(f)]
kk=(U[1]-U[0]).dot(f)+(U[3]-U[0]).dot(e)
pure=(U[1]-U[0]).dot(f-a*e)+(U[3]-U[0]).dot(e-a*f)
for corner in [kk,pure]:
    mat=S.linear_eq_to_matrix(eqs+[corner],ux)[0]
    # delete variable y1 (fix rotation). Every combination of 5 equations on
    # the five remaining relative-displacement variables must be nonsingular.
    det=S.factor(mat[:,[0,2,3,4,5]].det())
    assert S.simplify(det**2-b**4)==0,det
print('both exact local rigidity minors (det^2 = sin^4(theta)) PASS')

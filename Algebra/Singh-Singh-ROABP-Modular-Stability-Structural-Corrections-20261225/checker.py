"""Small exact source-obstruction replay. Requires SymPy. Finite illustrations, not universal proof."""
import sympy as S
x=S.symbols('x1:8')
I=S.eye(2)
E11=S.Matrix([[1,0],[0,0]])
E12=S.Matrix([[0,1],[0,0]])
E21=S.Matrix([[0,0],[1,0]])
E22=S.Matrix([[0,0],[0,1]])
e1=S.Matrix([[1],[0]]);e2=S.Matrix([[0],[1]])
W=x[0]*E12*x[1]*E21
assert W==x[0]*x[1]*E11 and (e1.T*W*e2)[0]==0 and (e1.T*E12*e2)[0]==1
for n in range(4,8):
    A=[x[0]*E11,I+x[1]*E12,I-x[2]*E12]+[x[i]*I for i in range(3,n-1)]+[x[n-1]*E22]
    M=I
    for a in A: M=M*a
    F=(x[1]-x[2])*S.prod(x[i] for i in range(n) if i not in [1,2])
    assert S.simplify(M-F*E12)==S.zeros(2)
    assert F!=0 and M[0,0]==M[1,1]==0
for w in range(2,7):
    eye=S.eye(w); s=eye[:,0]; t=eye[:,-1]
    basis=[eye[:,i]*eye[:,j].T for i in range(w) for j in range(w)]
    K=S.Matrix([[(s.T*A*B*t)[0] for B in basis] for A in basis])
    T=S.Matrix([[S.trace(A*B) for B in basis] for A in basis])
    P=eye[:,0]*eye[:,0].T
    H=S.Matrix([[(s.T*A*P*B*t)[0] for B in basis] for A in basis])
    G=S.Matrix([[S.trace(A*P*B) for B in basis] for A in basis])
    assert K.rank()==w and T.rank()==w*w and H.rank()==1 and G.rank()==w
print('PASS: ordered/full scalar example; four radical all-variable examples; five sizes of all four exact pairing ranks')

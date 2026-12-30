import sympy as s
from itertools import permutations
from math import prod
I=s.I; rt=s.sqrt(2)
def blocks(config):
    a=[]; q=[]; ev=[]
    for x,y in config:
        if y==0:
            a.append(s.Matrix([[x]]));q.append(s.ones(1));ev.append(x)
        else:
            a.append(s.Matrix([[x,-y],[y,x]]))
            q.append(s.Matrix([[1,1],[-I,I]])/rt);ev.extend([x+I*y,x-I*y])
    return s.diag(*a),s.diag(*q),ev
count=0
for a,b in [
    ([(1,2),(3,0)],[(2,3),(-1,0)]),
    ([(0,1),(1,0)],[(-1,1),(-3,0)]),
    ([(1,2),(3,4)],[(2,0),(3,0),(-2,1)]),
    ([(0,1),(2,1),(3,0)],[(5,0),(1,1),(2,3)])]:
    A,Q,al=blocks(a);B,R,be=blocks(b);n=A.rows
    assert s.simplify(Q*s.diag(*al)*Q.H)==A and s.simplify(R*s.diag(*be)*R.H)==B
    for p in permutations(range(n)):
        P=s.zeros(n)
        for i,j in enumerate(p):P[i,j]=1
        V=Q*P*R.H;X=s.re(V);Y=s.im(V)
        assert s.simplify(X.T*X+Y.T*Y)==s.eye(n)
        assert s.simplify(X*X.T+Y*Y.T)==s.eye(n)
        exact=s.re(sum(al[i]*be[j] for i,j in enumerate(p)))
        assert s.simplify(s.trace(A*X*B*X.T)+s.trace(A*Y*B*Y.T)-exact)==0
        O=X.row_join(-Y).col_join(Y.row_join(X))
        assert s.simplify(O.T*O)==s.eye(2*n)
        assert s.simplify(s.trace(s.diag(A,A)*O*s.diag(B,B)*O.T)-2*exact)==0
        count+=1
print(count,'exact complex assignment rank-two Kraus and doubled-real lifts PASS')

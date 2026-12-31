"""Exact rational diagnostic for the exhibited kernel construction."""
from itertools import combinations
import sympy as s

for n,r in [(3,4),(4,3),(4,4),(3,5)]:
    d=n+r-1
    nodes=list(range(1,d+1))
    K=s.Matrix([[t**a for t in nodes] for a in range(r-1)])
    L=s.Matrix([[t**((r-1)*b) for t in nodes] for b in range(n-1)])
    U=s.Matrix.hstack(*K.nullspace()).T
    V=s.Matrix.hstack(*L.nullspace()).T
    assert U.shape==(n,d) and V.shape==(r,d)
    assert U*K.T==s.zeros(n,r-1) and V*L.T==s.zeros(r,n-1)
    assert all(U[:,list(J)].det()!=0 for J in combinations(range(d),n))
    assert all(V[:,list(J)].det()!=0 for J in combinations(range(d),r))
    products=s.Matrix([[K[a,i]*L[b,i] for i in range(d)]
                         for a in range(r-1) for b in range(n-1)])
    assert products.rank()==d
    tensors=s.Matrix.hstack(*[s.kronecker_product(U[:,i],V[:,i]) for i in range(d)])
    assert tensors.rank()==d
    X=n+d; Y=r+d
    # Linear constraints for S: rows f_i on the W block and the P_i markers;
    # each acts on x_i and q_i in the domain.
    rows=[]
    for i in range(d):
        x=s.Matrix.vstack(U[:,i],s.zeros(d,1))
        q=s.eye(X)[:,n+i]
        f=s.Matrix.vstack(V[:,i],s.zeros(d,1))
        e=s.eye(Y)[:,r+i]
        for v in (x,q):
            for w in (f,e):
                rows.append(s.kronecker_product(v,w).T)
    constraints=s.Matrix.vstack(*rows)
    dimS=X*Y-constraints.rank()
    zeroW=[s.kronecker_product(s.eye(X)[:,i],s.eye(Y)[:,j]).T
           for i in range(n) for j in range(r)]
    dimS0=X*Y-constraints.col_join(s.Matrix.vstack(*zeroW)).rank()
    assert dimS-dimS0==(n-1)*(r-1)
    print(f"n={n} r={r}: full spark; product rank {d}; dimS={dimS}; dimS0={dimS0}; codim={dimS-dimS0}")

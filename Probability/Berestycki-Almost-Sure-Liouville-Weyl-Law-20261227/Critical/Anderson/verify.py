"""Exact finite checks for the spectral Hessian test and crossing projections."""
import sympy as s

x1, x2, r = s.symbols('x1 x2 r', real=True)
assert s.expand((x1**2+x2**2)**2-(x1**2-x2**2)**2-(2*x1*x2)**2) == 0
for n in range(2, 10):
    d = s.diag(*[j*(j+1) for j in range(n)])
    m = s.Matrix(n, n, lambda i, j: s.Rational((i+j+3)**2, 1+i*j))
    for k in range(1, n):
        sums = sum(2*m[i,j]**2/(d[i,i]-d[j,j])
                   for i in range(k) for j in range(n) if j != i)
        off = sum(2*m[i,j]**2/(d[i,i]-d[j,j])
                  for i in range(k) for j in range(k, n))
        assert sums == off <= 2*m[k-1,k]**2/(d[k-1,k-1]-d[k,k])
    # Pencil B-tH with one negative direction and n-1 positive-type crossings.
    C = s.eye(n) + s.Matrix(n, n, lambda i,j: (i+1)*(j+1))
    J = s.diag(*([1]*(n-1)+[-1]))
    H = C.T*J*C
    B = C.T*J*d*C
    W = C.inv()[:,:n-1]
    Q = W*W.T*H
    assert W.T*H*W == s.eye(n-1)
    assert Q*Q == Q and H*Q == Q.T*H
    assert B*W == H*W*d[:n-1,:n-1]
    Jinv = s.diag(*[J[j,j]/(d[j,j]-r) for j in range(n)])
    assert ((B-r*H)*C.inv()).applyfunc(s.expand) == C.T*J*(d-r*s.eye(n))
    assert (J*(d-r*s.eye(n))*Jinv).applyfunc(s.cancel) == s.eye(n)
    print("size", n, "partial sums", n-1, "positive-type crossings", Q.rank())

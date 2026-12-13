"""Whole real endpoint check with gamma weakened to 1 (Python 3 + SymPy).
Directly assemble vertex and integral variables, then restrict to the constraints.
These finite checks are redundant with the Fourier proof in theorem.md.
"""
import sympy as S

# Velocities in each local radial basis are (A,sqrt(3)B) and (a,sqrt(3)b).
# Normal integrals are unscaled. Use sqrt(3) times the total form.
U = S.symbols('u:36')
A, B, a, b, mo, mi_or_ms = [U[6*j:6*j+6] for j in range(6)]
for x in (0,1):
    zero = (S.Integer(0),)*6
    mi, ms = (zero,mi_or_ms) if x==0 else (mi_or_ms,zero)
    Q = S.Integer(0)
    constraints = [sum(a) if x==0 else sum(mi)]
    for j in range(6):
        # All endpoint normal values divided by sqrt(3).
        u, v = (A[j-1]-B[j-1])/2, (A[j]+B[j])/2
        f, g = (a[j-1]+b[j-1])/2, (a[j]-b[j])/2
        # Outer free interpolation + endpoint term + penalty at gamma=1.
        Q += -3*(u**2+v**2)-12*u*v
        Q += S.Rational(3,2)*(A[j]**2-3*B[j]**2)
        Q += (mo[j]-3*(u+v))**2
        # The surviving straight edge, length sqrt(3).
        if x==0:
            constraints.append(f-g)
            r,t = B[j],b[j]
        else:
            constraints.append(B[j]-b[j])
            r,t = f,g
        Q += 3*(r-t)**2+4*(mi_or_ms[j]-S.Rational(3,2)*(r+t))**2
        constraints.append(mo[j]-mi[j]+ms[j]-ms[j-1])
    H = S.hessian(Q,U)/2
    C = S.Matrix(constraints).jacobian(U)
    assert C.rank()==13
    basis = S.Matrix.hstack(*C.nullspace())
    L = basis.T*H*basis
    pivots = 0
    while not L.is_zero_matrix:
        assert min(L.diagonal())>=0
        k = next(j for j in range(L.rows) if L[j,j]>0)
        L = L-L[:,k]*L[k,:]/L[k,k]
        L.row_del(k)
        L.col_del(k)
        pivots += 1
    assert pivots==20 and L.rows==3
    print("x=%d: 36 scalar data, 13 independent constraints, 20 positive pivots, 3 null directions" % x)

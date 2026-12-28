"""Exact tests of the trace polynomial, construction and cone identity."""
from sympy import I, Matrix, Rational, diag, expand, eye, symbols, zeros, kronecker_product


def verify_matrix(m, d):
    h, s = d-1, min(d-1, m-d)
    q = min(m-d, (m-1)//2)
    K = (m+1)*h+q
    assert K+1 == min(m*d, (m+1)*d - (m+2)//2)
    c, mu = Rational(8, 33), Rational(31, 33)
    assert mu**2 == 1-2*c**2
    a, r = c**-4, c**-2
    D = diag(2*eye(h), r)
    E = [r*eye(K)[:, i*h:(i+1)*h] for i in range(m)]
    U, W = eye(K)[:, m*h:(m+1)*h], eye(K)[:, (m+1)*h:]
    M = (mu*U).row_join(zeros(K, 1))
    f, B, C = ([zeros(K, 1) for _ in E], [zeros(d) for _ in E], [zeros(d) for _ in E])
    j = 0
    for i in range(h):
        C[j][i, h] = C[j][h, i] = 1
        f[j] = mu*U[:, i]+E[-1][:, i]
        f[-1] += E[j][:, i]
        if i < s:
            C[j+1][i, h], C[j+1][h, i] = -I, I
            f[j+1] = r*W[:, i]
            f[j] -= I*f[j+1]
            f[-1] -= I*E[j+1][:, i]
            B[j], B[j+1] = -a*C[j]/(2*h), -a*C[j+1]/(2*h)
            j += 2
        else:
            B[j] = -a*C[j]/h
            j += 1
    for i in range(s, q):
        f[j], f[j+1] = r*W[:, i], I*r*W[:, i]
        j += 2
    assert j in (m-2, m-1)
    C[-1], B[-1] = -eye(d), -diag((a/h+2)*eye(h), a)
    assert sum((e.row_join(v)*k for e, v, k in zip(E, f, C)), zeros(K, d)) == M
    # An arbitrary complex matrix with independent real variables.
    R = Matrix(d, d, lambda i, j: symbols(f'x{i}_{j}', real=True)+I*symbols(f'y{i}_{j}', real=True))
    rho, u, w = R[h, h], R[h, :h], R[:h, h]
    norm2 = lambda X: (X.H*X).trace()
    lhs = -(R.H*D*R)[:h, :h].trace() + sum((R.H*b*R*k).trace() for b, k in zip(B, C))
    rhs = (a*norm2(R[:h, :h]-rho*eye(h))/h + (a-r)*norm2(u) + (a/h+2)*norm2(w)
           - 2*a/h*sum((w[i]*u[i].conjugate()).as_real_imag()[0] for i in range(s, h)))
    assert expand(lhs-rhs) == 0
    assert a > r and (s == h or (a-r)*(a/h+2) > (a/h)**2)
    print("trace polynomial", m, d, "K", K, "paired", s, "single", h-s, "OK")


def verify_cone():
    from sympy import sin, cos, pi
    vectors = [Matrix([cos(i*pi/6), sin(i*pi/6)]) for i in range(6)]
    P = [v*v.T for v in vectors]
    assert sum(P, zeros(2)) == 3*eye(2)
    assert P[0]-2*P[1]+2*P[2]-P[3] == zeros(2)
    A = Matrix.hstack(*(kronecker_product(p, p).reshape(16, 1) for p in P))
    assert A.rank() == 5 and A*Matrix([(-1)**j for j in range(6)]) == zeros(16, 1)
    print("alternating quartics and four-label weights OK")


if __name__ == '__main__':
    for pair in [(3, 2), (3, 3), (4, 2), (5, 4), (7, 5), (8, 3), (9, 3)]:
        verify_matrix(*pair)
    verify_cone()


def determinant_tests():
    p, q, r, s = symbols("p q r s", real=True)
    V = Matrix([[p, r], [q, s]])
    T, S = [u*u.T for u in (V[:, 0], V[:, 1])]
    a = T[:, 0] + S[:, 1]
    form = a*a.T - a[0]*T - a[1]*S
    core = Matrix([[-r*s, p*s], [p*s, -p*q]])
    assert (form - V*core*V.T).applyfunc(expand) == zeros(2)
    assert expand(core.det() + p*s*V.det()) == 0
    for sign in (-1, 1):
        example = form.subs({p: 1, s: 1, q: sign*2, r: sign*2})
        assert (-sign*example).is_positive_definite
    # Test the transverse derivative at zero with a non-normal Jordan block.
    for d in (2, 3, 4):
        e = eye(d)
        U = e[:, :2]
        direction = -U[:, 1] - I*U[:, 0]
        N = I*e + direction*(e[0, :] - I*e[1, :])
        # Use u_1=e_1 and u_2=e_0 in zero-based coordinates here.
        assert N*U[:, 0] == -U[:, 1]
        assert (N-I*e)**2 == zeros(d)
        columns = []
        for j in range(d):
            for k in range(d):
                for phase in (1, I):
                    X = phase*e[:, j]*e[k, :]
                    result = (X+X.H).col_join(N*X+(N*X).H)
                    raw = result.reshape(2*d*d, 1)
                    re, im = raw.as_real_imag()
                    columns.append(re.col_join(im))
        assert Matrix.hstack(*columns).rank() == 2*d*d
    print("determinant sign factorization and transverse derivatives OK")


if __name__ == '__main__':
    determinant_tests()

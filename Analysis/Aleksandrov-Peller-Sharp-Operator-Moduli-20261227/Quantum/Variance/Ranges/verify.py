"""Finite exact checks for the counterexamples and six-level differential."""
from sympy import I, Matrix, Rational, diag, eye, expand, kronecker_product, sqrt, zeros


def threshold(beta, r, d):
    if d == 1:
        return 1 + r // beta
    if beta == 1:
        return r*d + 1
    return min(r*d, (r+1)*(d-1) + (r+beta-1)//beta)


def residual(beta, r, d, p):
    # Quaternions in the basis 1,i,j,k.  Realify the right-module span
    # by appending right products by the units.  Omit positive normalization.
    table = [[1, 2, 3, 4], [2, -1, 4, -3], [3, -4, -1, 2], [4, 3, -2, -1]]
    s = min(d-1, p)
    q = p-s
    slots = zeros(beta*p, r-1)
    for b in range(beta):
        for i in range(q):
            slots[(s+i)*beta+b, b*q+i] = 1
    for i in range(s):
        slots[i*beta, q+i] = 1
    for col in range(r-1):
        if not any(slots[:, col]):
            slots[0, col] = 1

    # Full field span implies the existence of the left coefficients
    # expressing the rows of T by the adjoints of the normalized columns.
    mult = []
    for j in range(beta):
        m = zeros(beta)
        for i in range(beta):
            h = table[i][j]
            m[abs(h)-1, i] = 1 if h > 0 else -1
        mult.append(kronecker_product(eye(p), m)*slots)
    assert Matrix.hstack(*mult).rank() == beta*p
    # H* w = T w = 0 together with Re(f_i^* w) = 0
    t = eye(beta*p)[:beta*s, :]
    assert t.col_join(slots.T).rank() == beta*p


def isometric_examples():
    for beta in (1, 2, 4):
        count = mixed = 0
        for d in range(1, 7):
            for r in range(1, 11):
                for k in range(d, threshold(beta, r, d)):
                    count += 1
                    if d == 1:
                        assert beta*k <= r
                    elif beta == 1 or k <= r*(d-1):
                        width = d if beta == 1 else d-1
                        frames = [[(i*width+j) % k for j in range(width)] for i in range(r)]
                        assert all(len(set(f)) == width for f in frames)
                        assert set().union(*frames) == set(range(k))
                    else:
                        residual(beta, r, d, k-r*(d-1))
                        mixed += 1
        print("real dimension", beta, "lower examples", count, "residual cases", mixed)


def clean(a):
    return a.applyfunc(expand)


def six_level():
    kron = kronecker_product
    rho, c = sqrt(2)/2, sqrt(6)/2
    spin = [Matrix([[0, 1], [1, 0]]), Matrix([[0, -I], [I, 0]]), diag(1, -1)]
    up = eye(2)[:, 0]
    z = kron(up, eye(2)) - rho*kron(eye(2), up)
    fourth = zeros(2).row_join(z.H).col_join(
        z.row_join(kron(spin[0], eye(2)) + kron(eye(2), spin[0])))
    tests = [diag(b, 3*kron(b, eye(2))) for b in spin] + [fourth]
    for a, b in [(1, 0), (0, 1), (Rational(3, 5), 4*I/5), ((1+I)/2, (1-I)/2)]:
        x = Matrix([a, b])
        y = Matrix([-b, a]).conjugate()
        frame = x.col_join(zeros(4, 1)).row_join(
            zeros(2, 1).col_join((kron(x, y)+rho*kron(y, x))/c))
        assert clean(frame.H*frame) == eye(2)
        projection = eye(6) - frame*frame.H
        readings = []
        columns = []
        for test in tests:
            compression = clean(frame.H*test*frame)
            readings.append(compression[0, 0])
            assert compression == readings[-1]*eye(2)
            for multiplier in spin:
                v = clean(projection*test*frame*multiplier).reshape(12, 1)
                re, im = v.as_real_imag()
                columns.append(re.col_join(im))
        assert readings[-1] == 0 and expand(sum(t*t for t in readings)) == 1
        # A nonzero exact real minor certifies surjectivity of the differential.
        jac = Matrix.hstack(*columns)
        assert jac.rank() == 12
        print("six levels", readings, "real rank 12")


if __name__ == "__main__":
    from runpy import run_path
    from pathlib import Path
    run_path(str(Path(__file__).with_name("eight_check.py")))
    run_path(str(Path(__file__).with_name("high_check.py")), run_name="__main__")
    run_path(str(Path(__file__).with_name("matrix_check.py")), run_name="__main__")
    isometric_examples()
    six_level()

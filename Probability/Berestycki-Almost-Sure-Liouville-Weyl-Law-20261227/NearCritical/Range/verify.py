"""Exact checks of the equilibrium kernel, occupation factors, and secular equation."""
from sympy import Matrix, Rational, eye, ones, symbols, zeros


def grid(n):
    size = n*n
    # Torus graph Laplacian with each directed rate initially equal to one.
    A = zeros(size)
    for i in range(size):
        x, y = divmod(i, n)
        for u, v in ((x+1, y), (x-1, y), (x, y+1), (x, y-1)):
            j = n*(u % n) + (v % n)
            A[i, i] += 1
            A[i, j] -= 1
    J = ones(size)/size
    # Any positive rational stand-in for the log-time factor is admissible.
    T = Rational(n+1, 2)
    D = 2*((A+J).inv()-J)/T
    weights = Matrix([Rational((i+1)**2+1, i+2) for i in range(size)])
    mass = Matrix.diag(*weights)
    Pi = eye(size) - ones(size, 1)*weights.T/sum(weights)
    kernel = Pi * D * Pi.T
    green = kernel * mass
    op = T * mass.inv() * A / 2
    assert op * green == green * op == Pi
    assert kernel == kernel.T and green * ones(size, 1) == zeros(size, 1)
    assert sum(kernel[i, i]*weights[i] for i in range(size)) == green.trace()
    print("periodic grid", n, "weighted Green identity at", size, "sites")


def clusters(n):
    # Work with pi times the limiting inverse.
    X = symbols("X")
    r = Matrix([Rational(1, j*j+1) for j in range(1, n+1)])
    m = Matrix.diag(*r)
    Pi = eye(n) - ones(n, 1)*r.T/sum(r)
    inverse = Pi * m * Pi
    assert Pi*Pi == Pi
    assert m*inverse == inverse.T*m
    assert inverse.trace() == sum(r) - r.dot(r)/sum(r)
    polynomial = inverse.charpoly(X).as_expr()
    product = (X*eye(n)-m).det()
    predicted = X*product*sum(rj/(X-rj) for rj in r)/sum(r)
    assert (polynomial - predicted).cancel() == 0
    # Split each cluster into two unequal sites. Intra-cluster differences
    # contribute n extra zero eigenvalues to the limiting inverse.
    w = Matrix([q*rj for rj in r for q in (Rational(1, 3), Rational(2, 3))])
    replicate = Matrix(2*n, n, lambda i, j: int(i//2 == j))
    center = eye(2*n) - ones(2*n, 1)*w.T/sum(w)
    full = center * replicate * replicate.T * Matrix.diag(*w) * center
    assert full * replicate == replicate * inverse
    assert (full.charpoly(X).as_expr() - X**n*polynomial).expand() == 0
    print("clusters", n, "centering, site splitting and secular polynomial verified")


if __name__ == "__main__":
    for n in range(3, 7):
        grid(n)
    for n in range(2, 10):
        clusters(n)

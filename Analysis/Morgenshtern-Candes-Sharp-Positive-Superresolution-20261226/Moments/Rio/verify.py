"""Exact witnesses and kernel identities. No third-party dependencies."""
from fractions import Fraction as Q
from math import prod, factorial, comb
from itertools import product


def require(test):
    if not test:
        raise ArithmeticError("verification failed")


def monotone_cost(left, right, p):
    """Couple equal total masses in order, on a line."""
    a, b = list(left), list(right)
    value, i, j = 0, 0, 0
    while i < len(a) and j < len(b):
        x, u = a[i]
        y, v = b[j]
        m = min(u, v)
        a[i] = x, u-m
        b[j] = y, v-m
        value += m*abs(x-y)**p
        i += int(u == m)
        j += int(v == m)
    require(i == len(a) and j == len(b))
    return value


def check_line(p, N):
    nodes = [Q(i, N) for i in range(p)]
    weights = [prod((1-y)/(x-y) for y in nodes if y != x) for x in nodes]
    mass = Q(2)/(1+sum(map(abs, weights)))
    sigma = [(x, -mass*w) for x, w in zip(nodes, weights)] + [(Q(1), mass)]
    mu = [(x, m) for x, m in sigma if m > 0]
    nu = [(x, -m) for x, m in sigma if m < 0]
    require(sum(m for x, m in mu) == sum(m for x, m in nu) == 1)
    for j in range(p):
        require(sum(w*x**j for x, w in sigma) == 0)
    # Polynomial interpolation remainder at one. Equality via t**p / p!.
    z = mass*prod(1-x for x in nodes)/factorial(p)
    require(z == sum(w*x**p for x, w in sigma)/factorial(p))
    cost = monotone_cost(mu, nu, p)
    floor = mass*(1-max(nodes))**p
    require(cost >= floor)
    if p == 10:
        require(floor > 10*2**18*z)
        print("p, N =", p, N)
        print("positive law =", [(str(x), str(m)) for x, m in mu])
        print("negative law =", [(str(x), str(m)) for x, m in nu])
        print("Z_10 =", z)
        print("W_10^10 =", cost)
        print("integer part of ratio =", cost // z, "> 2621440")
        taylor = sum(abs(w)*x**p for x, w in sigma)/factorial(p)
        if N >= 10**12:
            require(floor > 10*2**18*taylor)
            print("Taylor upper bound alone gives a contradiction.")
    return cost / z


def kernel_checks():
    # For e=e_1 compute P_j recursively on variables x=x_1 and
    # v=1-sum_{i>1} x_i^2. Polynomial keys are powers of x and v.
    checked = 0
    for m in range(33):
        l = 2*(m+1)
        P = {(0, 0): 1}
        for j in range(1, m+2):
            # P_j=(v-x^2)P'_{j-1} - 2(l-j+1)x P_{j-1}.
            T = {}
            for (a, b), w in P.items():
                if a:
                    T[a-1, b+1] = T.get((a-1, b+1), 0) + w*a
                T[a+1, b] = T.get((a+1, b), 0) - w*(a+2*(l-j+1))
            P = T
            require(P[j, 0] == (-1)**j*factorial(2*l)//factorial(2*l-j))
            require(all(a+2*b == j for a, b in P))
            for d in [1, 2, 7, 111, 10**7]:
                ratio = prod(1+Q(d, 2*(l-i)) for i in range(j))
                lhs = factorial(j)*abs(P[j, 0])*ratio
                p0 = max(m, 1)
                require(lhs <= (32*p0*(p0+d))**j)
                checked += 1
    return checked


def envelope_checks():
    # Dual pair from a power cost transform of a finite potential.
    # Includes contacts before adding positive slack and very disparate gaps.
    count = 0
    sites = [Q(i, 8) for i in range(-8, 9)]
    for p in range(1, 13):
        A = {x: 2*x**3-3*x+1 for x in sites}
        B = {y: max(A[x]-abs(x-y)**p for x in sites)+Q(1, 2**40)
             for y in sites}
        L = {x: max(A[u]-2**p*abs(x-u)**p for u in sites) for x in sites}
        U = {x: min(B[u]+2**p*abs(x-u)**p for u in sites) for x in sites}
        for x, y in product(sites, repeat=2):
            delta = U[y]-L[y]
            require(delta >= Q(1, 2**40))
            if (8*abs(x-y))**p <= delta:
                mid = (U[y]+L[y])/2
                require(A[x]+delta/4 <= mid <= B[x]-delta/4)
                count += 1
    return count


if __name__ == "__main__":
    for p in range(2, 21):
        for N in [1000, 10**12, 10**15]:
            check_line(p, N)
    print("PASS 57 exact line pairs")
    print("PASS", kernel_checks(), "kernel checks")
    print("PASS", envelope_checks(), "local insertion checks")

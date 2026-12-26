#!/usr/bin/env python3
"""Exact coefficient checks for the inverse rate theorem.

Run python3 jet_check.py [order [display_order]], standard library only.

In X = alpha*(s-sigma), use
  W(X) = w(X/alpha) = 1 + 2 X + sum_{j>=2} a_j X^j
  Lhat(X) = alpha L(sigma+X/alpha) = 1 + X + sum_{j>=2} l_j X^j.
Compute Lhat using the forward graph and logarithm of substitution. Check it
independently with the reversed graph and Abel equation of inverse.tex.
All calculations are in truncated polynomial rings over the rationals.
The program checks finite identities. The analytic estimates and the
argument for all orders are in the paper.
"""

from fractions import Fraction as F
import sys


# Sparse multivariate polynomials. The tuple (2, 2, 4) denotes a_2^2 a_4.
# Empty dictionary is zero. Only the first argument of accum is mutated.
ONE = {(): F(1)}


def variable(index):
    return {(index,): F(1)}


def accum(out, poly, factor=1):
    for key, coeff in poly.items():
        value = out.get(key, 0) + coeff * factor
        if value:
            out[key] = value
        else:
            out.pop(key, None)
    return out


def scaled(poly, factor):
    return accum({}, poly, factor)


def mul(a, b):
    if not a or not b:
        return {}
    if len(a) == 1 and () in a:
        return scaled(b, a[()])
    if len(b) == 1 and () in b:
        return scaled(a, b[()])
    out = {}
    for m, c in a.items():
        for n, d in b.items():
            key = tuple(sorted(m+n))
            value = out.get(key, 0) + c*d
            if value:
                out[key] = value
            else:
                out.pop(key, None)
    return out


def zeros(last):
    return [{} for _ in range(last+1)]


def convolution(a, b, n, start=0, stop=None):
    """Coefficient n of a*b, using first-factor degrees start through stop."""
    if stop is None:
        stop = n
    out = {}
    for j in range(start, stop+1):
        accum(out, mul(a[j], b[n-j]))
    return out


def reciprocal(a):
    if a[0] != ONE:
        raise ValueError("reciprocal requires constant 1")
    b = [ONE]
    for n in range(1, len(a)):
        b.append(scaled(convolution(a, b, n, 1), -1))
    return b


def reflect(a):
    return [scaled(c, (-1)**i) for i, c in enumerate(a)]


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def graph(w, last, reverse=False):
    """Invariant increment H(X)=X P(X) for T(X)=X+H(X).

    D[i][n] is coefficient n of (1+P)^i. The forward algorithm divides
    H(T)=H W(T) by H, using ((1+P)^i - 1)/P = sum_{k<i}(1+P)^k.
    The backward algorithm uses the undivided equation in degree n+2.
    The final, higher coefficient of P is arbitrary and is varied below.
    """
    order = len(w)-1
    upper = order+2
    p = zeros(order+1)
    wt = zeros(order)
    d = [zeros(upper-i) for i in range(upper+1)]
    for row in d:
        row[0] = ONE
    for n in range(1, order+2):
        if n > order:
            p[n] = last
        else:
            # Degree n of W(T)-1 uses P only through degree n-1.
            for j in range(1, n+1):
                accum(wt[n], mul(w[j], d[j][n-j]))
            if not reverse:
                rhs = dict(wt[n])
                for i in range(1, n):
                    quotient = {}
                    for j in range(i+1):
                        accum(quotient, d[j][n-i])
                    accum(rhs, mul(p[i], quotient), -1)
                p[n] = scaled(rhs, F(1, n+1))
            elif n == 1:
                p[n] = ONE
            else:
                # Terms linear in P_n on the left have coefficients
                # 2 and n+1. On the right the coefficient is 2.
                rhs = convolution(p, wt, n+1, 1, n-1)
                accum(rhs, convolution(p, p, n, 1, n-1), -1)
                for i in range(2, n):
                    accum(rhs, mul(p[i], d[i+1][n+1-i]), -1)
                p[n] = scaled(rhs, F(1, n+1))

        for j in range(1, upper-n+1):
            term = convolution(p, d[j-1], n, 1)
            d[j][n] = accum(term, d[j-1][n])

    check(p[1] == ONE, "graph normalization")
    for n in range(1, order+1):
        lhs = {}
        for i in range(1, n+1):
            accum(lhs, mul(p[i], d[i+1][n+1-i]))
        rhs = convolution(p, wt, n+1, 1, n)
        check(lhs == rhs, "undivided graph equation at degree %d" % (n+2))
    return p, d


def forward_rate(w, last):
    """V = log(f -> f composed with T) applied to X. Then Lhat=H/V."""
    order = len(w)-1
    p, d = graph(w, last)
    upper = order+2
    v = zeros(upper)
    f = zeros(upper)
    f[1] = ONE
    for k in range(1, upper):
        # f <- f(T)-f, which raises its order by at least one.
        h = zeros(upper)
        for i in range(k, upper):
            for j in range(i+1, upper+1):
                accum(h[j], mul(f[i], d[i][j-i]))
        f = h
        factor = F((-1)**(k-1), k)
        for j in range(k+1, upper+1):
            accum(v[j], f[j], factor)
    check(v[2] == ONE, "infinitesimal generator normalization")
    rate = []
    for n in range(order+1):
        rate.append(accum(dict(p[n+1]), convolution(v, rate, n+2, 3), -1))
    return rate, p


def reverse_rate(w, last):
    """Solve Abel's equation in Y=-X for U(Y)=1/W(-Y).

    For S=Y(1+P), use Theta=-1/Y + gamma log Y + sum b_i Y^i.
    Its unit increment has pole contribution P/(Y(1+P)).
    """
    order = len(w)-1
    wr = reflect(w)
    u = reciprocal(wr)
    p, d = graph(u, last, reverse=True)
    inv = reciprocal(d[1])
    gamma = inv[2]
    b = zeros(order)
    r = []
    for n in range(order+1):
        if n:
            log_n = {}
            for i in range(1, n+1):
                accum(log_n, mul(p[i], inv[n-i]), F(i, n))
            delta = accum(dict(inv[n+1]), mul(gamma, log_n), -1)
            for i in range(1, n-1):
                accum(delta, mul(b[i], d[i][n-i]), -1)
            if n == 1:
                check(not delta, "logarithmic term")
            else:
                b[n-1] = scaled(delta, F(1, n-1))
        # Rbar = Y P(Y) Theta'(Y).
        value = accum(dict(p[n+1]), mul(gamma, p[n]))
        for i in range(1, n):
            accum(value, mul(b[i], p[n-i]), i)
        r.append(value)
    rate = [convolution(wr, r, n) for n in range(order+1)]
    return reflect(rate), p


def substitute(poly, arguments):
    out = {}
    for monomial, coeff in poly.items():
        term = ONE
        for index in monomial:
            term = mul(term, arguments[index])
        accum(out, term, coeff)
    return out


def reconstruct(rate):
    """Check the diagonal and invert with generic indeterminates l_j."""
    answer = [ONE, scaled(ONE, 2)]
    for n in range(2, len(rate)):
        lower = accum(dict(rate[n]), variable(n), F(-1, 2))
        check(all(max(key, default=0) < n for key in lower),
              "unexpected diagonal or higher term at degree %d" % n)
        value = scaled(variable(n), 2)
        answer.append(accum(value, substitute(lower, answer), -2))
        check(substitute(rate[n], answer) == variable(n),
              "forward composition of inverse")
        check(substitute(answer[n], rate) == variable(n),
              "inverse composition of forward map")
    return answer


def display(poly, letter):
    terms = []
    for key in sorted(poly, key=lambda k: (sum(i-1 for i in k), k), reverse=True):
        coeff = poly[key]
        sign = "-" if coeff < 0 else "+"
        factors = []
        if abs(coeff) != 1 or not key:
            factors.append(str(abs(coeff)))
        for i in sorted(set(key)):
            exponent = key.count(i)
            factors.append(letter + str(i) + ("^%d" % exponent if exponent > 1 else ""))
        factor = "*".join(factors)
        if terms:
            terms.append(" %s %s" % (sign, factor))
        else:
            terms.append(("-" if coeff < 0 else "") + factor)
    return "".join(terms) or "0"


def run(order, show):
    check(2 <= show <= order, "require 2 <= display_order <= order")
    w = [ONE, scaled(ONE, 2)] + [variable(i) for i in range(2, order+1)]
    # Distinct free coefficients at the unused highest graph order ensure
    # their disappearance is checked as a formal polynomial identity.
    rate, p = forward_rate(w, variable(order+1))
    other, g = reverse_rate(w, variable(order+2))
    for n in range(1, order+1):
        # H(-Y)=W(-Y)G(Y) relates the two independently computed graphs.
        check(scaled(p[n], (-1)**(n+1)) == convolution(reflect(w), g, n),
              "graph reversal at degree %d" % n)
    check(rate == other, "independent forward and reverse expansions disagree")
    check(rate[:2] == [ONE, ONE], "normalization of rate")
    inverse = reconstruct(rate)

    # The time-one map X/(1-X) of dX/dt=X^2 has W=(1+X)/(1-X).
    for n in range(2, order+1):
        value = sum(coeff * 2**len(monomial) for monomial, coeff in rate[n].items())
        check(value == 1, "quadratic flow test at degree %d" % n)

    print("Exact formal check through degree %d over Q[a2,...,a%d]" % (order, order))
    print("Forward substitution logarithm and reversed Abel equation agree.")
    print("Both invariant graphs and graph reversal verified.")
    print("Lhat(0) = 1, Lhat'(0) = 1. Quadratic flow test passed.")
    print("For each j=2,...,%d, l_j - a_j/2 uses only a_i with i<j." % order)
    print("Both compositions with the triangular inverse are identities.")
    print("Finite check only. See inverse.tex for the all-orders proof.")
    print()
    print("X = alpha*(s-sigma)")
    print("W(X) = w(X/alpha) = 1 + 2*X + sum a_j*X^j")
    print("Lhat(X) = alpha*L(sigma+X/alpha) = 1 + X + sum l_j*X^j")
    print("Both sums begin at j=2. The symbol l denotes lowercase L.")
    print("Q(r) = W(alpha*(s_d(r)-sigma))/m, with s_d the inverse of r_d.")
    print()
    for i in range(2, show+1):
        print("l%d = %s" % (i, display(rate[i], "a")))
    print()
    for i in range(2, show+1):
        print("a%d = %s" % (i, display(inverse[i], "l")))


if __name__ == "__main__":
    order = int(sys.argv[1]) if len(sys.argv) > 1 else 12
    show = int(sys.argv[2]) if len(sys.argv) > 2 else min(6, order)
    run(order, show)

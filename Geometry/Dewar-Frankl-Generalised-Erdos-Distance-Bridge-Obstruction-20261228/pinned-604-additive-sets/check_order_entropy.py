"""Small finite checks for order-entropy.md. Standard library, Python 3.

The thinning calculation uses exact rational probabilities. Entropies,
stationarity and the clipping inequalities use floating-point tolerances.
"""

from fractions import Fraction as F
from itertools import combinations, product
from math import exp, fsum, isclose, log


def close(x, y):
    assert isclose(x, y, rel_tol=2e-10, abs_tol=2e-11), (x, y)


def entropy(law):
    return -fsum(p*log(p) for p in law if p)


def kl(law, ref):
    return fsum(p*log(p/q) for p, q in zip(law, ref) if p)


def binary(p):
    return entropy((p, 1-p))


def subsets(seq):
    for k in range(1, len(seq)+1):
        yield from combinations(seq, k)


def capacity():
    # A single finite coordinate. Several rays have the reference symbol,
    # and every remaining ray has its own off-reference symbol.
    sigma = 1/16
    price = .38

    def entropy_choice(n, m):
        b = m/(n+m)
        return 2*sigma*binary(b) < price*b*(1-b)

    def optimum(n, m, full):
        # For fixed off-reference mass b, both halves are uniform at the
        # maximum since 1-2*sigma>0. The scalar objective is strictly
        # concave. Its binary entropy coefficient is 'coef' and its
        # second derivative is -coef/(b*(1-b))+2*quad.
        coef, quad = (1-2*sigma, 0.) if full else (1., price)
        if n == 0:
            return 1., (1-2*sigma)*log(m)
        if m == 0:
            return 0., log(n)
        lo, hi = 0., 1.
        for _ in range(65):
            b = (lo+hi)/2
            slope = (coef*log((1-b)/b)-log(n)+(1-2*sigma)*log(m)
                     -quad*(1-2*b))
            if slope > 0:
                lo = b
            else:
                hi = b
        b = (lo+hi)/2
        return b, (coef*binary(b)+(1-b)*log(n)+(1-2*sigma)*b*log(m)
                   -quad*b*(1-b))

    checked = [0, 0]
    switches = 0
    for n, m in [(1, 4), (4, 3), (3, 5)]:
        full = entropy_choice(n, m)
        b, log_z = optimum(n, m, full)
        mu = [(1-b)/n]*n+[b/m]*m
        close(fsum(mu), 1.)
        assert max(mu) > min(mu)+1e-4
        assert exp(log_z)*max(mu) <= 1+1e-12

        for selected in subsets(tuple(range(n+m))):
            p = fsum(mu[i] for i in selected)
            tau = [x/p if i in selected else 0 for i, x in enumerate(mu)]
            b1 = fsum(tau[n:])
            if full:
                symbols = [fsum(tau[:n])] + tau[n:]
                ref = [1-b] + mu[n:]
                penalty = 2*sigma*entropy(symbols)
                gain = 2*sigma*kl(symbols, ref)
            else:
                conditional = [x/b1 for x in tau[n:]] if b1 else [0.]*m
                penalty = price*b1*(1-b1)+2*sigma*b1*entropy(conditional)
                gain = price*(b1-b)**2+2*sigma*b1*kl(conditional, [1/m]*m)
            close(entropy(tau)-penalty, log_z+log(p)+gain)
            n1 = sum(i < n for i in selected)
            m1 = len(selected)-n1
            if n1*m1 and full != entropy_choice(n1, m1):
                switches += 1
            # Keep the choice even when redoing it would change the price.
            _, log_z1 = optimum(n1, m1, full)
            assert log_z1+1e-10 >= log_z+log(p)+gain
            checked[full] += 1
    assert min(checked) and switches
    print("Capacity restrictions (quadratic, entropy):", tuple(checked))
    print("Restrictions changing the cheaper option if repriced:", switches)


def finite_cuts():
    sigma = 0.02
    threshold = 2.5
    price = 16*sigma*(threshold+1)
    counts = [0, 0, 0]
    for n in range(2, 51):
        for left in range(1, n):
            p, q = left/n, (n-left)/n
            for modal in range(n-left+1):
                # Left is wholly off-reference. Right has 'modal' copies
                # of the reference order, possibly none.
                t = (n-left-modal)/(n-left)
                b = p+q*t
                # Full entropy, conditioning on either side of a symbol cut.
                ref = [p, q*t, q*(1-t)]
                for law, w in [([1., 0., 0.], p), ([0., t, 1-t], q)]:
                    gain = 2*sigma*kl(law, ref)
                    close(gain, -2*sigma*log(w))
                    assert min(gain, sigma*(1-log(w)))+1e-11 >= -sigma*log(w)
                d_left = price*(1-b)**2+2*sigma*log(b/p)
                d_right = price*(t-b)**2
                if t:
                    d_right += 2*sigma*t*log(b/(t*q))
                a = min(d_left, sigma*(1-log(p)))
                c = min(d_right, sigma*(1-log(q)))
                deficit = sigma*binary(p)-p*a-q*c
                if t >= .5:
                    assert a+1e-11 >= -sigma*log(p)
                    assert c+1e-11 >= -sigma*log(q)
                    counts[0] += 1
                elif -log(min(p, q)) <= threshold:
                    assert deficit < 1e-11
                    counts[1] += 1
                else:
                    w = min(p, q)
                    assert deficit <= sigma*w*(1-log(w))+1e-11
                    counts[2] += 1
    assert min(counts) > 0
    print("Finite cuts (conditional, quadratic, tail):", tuple(counts))
    print("Full entropy on both sides of finite cuts:", sum(counts))


def infinite_bins():
    law = [.13, .27, .38, .22]
    steps = [0., .125, .5, .9, 1.]
    count = 0
    for conditional in product(steps, repeat=len(law)):
        p = sum(w*t for w, t in zip(law, conditional))
        if p == 0:
            continue
        posterior = [w*t/p for w, t in zip(law, conditional)]
        left = -p*log(p)-p*kl(posterior, law)
        right = -sum(w*t*log(t) for w, t in zip(law, conditional) if t)
        close(left, right)
        count += 1
    print("Infinite-place conditional information identities:", count)


def thinning():
    # Weighted target atoms. The selected exceptional target stays in.
    # The pin is a separate label with no atom and can be conditioned in.
    weights = [F(i, 55) for i in range(1, 11)]
    theta = F(1, 3)
    q = F(0)
    mean = F(0)
    second = F(0)
    for bits in product([0, 1], repeat=9):
        prob = theta**sum(bits)*(1-theta)**(9-sum(bits))
        mass = weights[0]+sum(x*k for x, k in zip(weights[1:], bits))
        mean += prob*mass
        second += prob*mass*mass
        if 2*mass >= theta:
            q += prob
    assert mean >= theta >= max(weights)
    assert second-mean**2 <= mean*max(weights)
    assert q >= F(1, 8)
    print("Exact retention probability for weighted thinning:", q)


def sparse_coordinates():
    # A star of order profiles on paired split places. Powers need not be
    # small. Translating to a new reference leaves the statistics unchanged.
    k = 17
    for exponent in [1, 10**10]:
        entries = [[sign*exponent*int(i == j) for i in range(k)]
                   for j in range(k) for sign in (1, -1)]
        for pivot in range(k):
            s = F(0)
            for row in entries:
                shifted = [u-row[pivot] for u in row]
                exceptions = [u for u in shifted if u != -row[pivot]]
                assert len(set(exceptions)) == 1
                s += F(len(exceptions), k)
            assert s == 2
    print("Two stars, 17 choices of pivot each, S=2 and E=0")


def mixed_coordinates():
    # Order vectors for one sparse choice and several independent binary
    # choices, each with both conjugate places. Use the actual scale B.
    k, h = 97, 13
    sparse = [tuple(int(i == j) for i in range(k)) for j in range(k)]
    balanced = list(product([0, 1], repeat=h))
    # The two families occupy disjoint coordinates. Compute the marginals
    # in the Cartesian product without materializing all pairs.
    n = 1 + len(sparse)*len(balanced)
    assert n == 1+len(set(sparse))*len(set(balanced))
    B = log(2+log(2*n))
    masses = [sum(v != 0 for v in row)/len(family)
              for family in (sparse, balanced) for row in zip(*family)]*2
    close(fsum(masses), 2+h)
    R = fsum(min(B*b*(1-b), binary(b)) for b in masses)
    close(R, 2*B*(1-1/k)+2*h*log(2))
    assert R < min(fsum(binary(b) for b in masses),
                   B*fsum(b*(1-b) for b in masses))
    print("Mixed orders, sites", n, "R", round(R, 6), "B*S", round(B*(2+h), 6))


if __name__ == "__main__":
    capacity()
    finite_cuts()
    infinite_bins()
    thinning()
    sparse_coordinates()
    mixed_coordinates()

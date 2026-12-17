"""Local prediction from neighbours already decoded; no smooth mass formula at all.

A nuclide (Z, N) is coded as the integer 999*Z + N, so a step to a neighbour is one
integer.  From a few backward steps (all point to nuclides decoded earlier in table
order) every product of up to three difference operators (1 - shift) is formed.  Each
product is a generalised Garvey-Kelson relation: it predicts the mass at the target as
a signed sum of neighbouring masses, exactly for any locally quadratic surface plus any
function that is constant along one of its step directions (so pairing and shell terms
in N alone, Z alone, A alone or N-Z alone cancel).  A step listed twice gives straight
extrapolation along a chain.  Steps of two avoid the odd-even staggering.

Each estimate keeps an exponential average of its own squared error.  The estimates
whose neighbours are all known are averaged with weights 1/error^4.  The spread is the
combined nominal variance plus the disagreement between estimates, rescaled by the
recent ratio of realised to nominal squared error.  When few or no neighbours exist the
only estimates left are the low-order ones, whose large recorded errors widen the
spread by themselves."""
# steps (dZ, dN): 1=(0,-1) 999=(-1,0) 998=(-1,+1) 1000=(-1,-1) 2=(0,-2) 1998=(-2,0)
# 2000=(-2,-2) -997=(+1,-2) 1996=(-2,+2); 1 and 2 are listed twice on purpose.
E = [[(0, -1)]]
for u in 1, 999, 998, 1000, 2, 1998, 2000, -997, 1, 2, 1996:
    E += [t + [(k - u, -c) for k, c in t] for t in E if len(t) < 5]
V = [1e7] * 999  # squared-error averages; V[-1], V[-2]: realised and nominal, combined
W = {}           # code -> mass excess of decoded nuclides (0 for the current target)
P = []           # (estimator index, estimate) pairs awaiting the true value


def predict(Z, N, s, K):
    for k in list(K)[-1:]:  # the nuclide decoded since the last call
        W[999 * k[0] + k[1]] = K[k]
        for j, e in P:
            V[j] += ((K[k] - e) ** 2 - V[j]) / 20
    k = 999 * Z + N
    W[k] = 0
    P[:] = []
    u = s = w = 0
    for j, t in enumerate(E):
        if all(k + a in W for a, e in t):
            e = sum(e * W[k + a] for a, e in t)
            P.append((j, e))
            c = V[j] ** -2
            u += e * c
            s += c
            w += e * e * c
    e = u / s
    w = s ** -.5 + w / s - e * e
    V[-2] += (w - V[-2]) / 14
    P.append((-1, e))
    s = (w * V[-1] / V[-2]) ** .5
    return e, [(5, s / 2), (4, s), (1, 4 * s)]

"""Evaluate the exact penalized terminal Wiener index at any K >= 45.

Degree profiles rely on the finite certificate degree_envelope.py. The
small dynamic program verifies the formula by a different recurrence.
"""
from fractions import Fraction as Q
from math import log2

from degree_envelope import M, PROFILES, profile


def penalty(d):
    return Q((d-2)*(d-3), 6*d)


def score(k):
    assert k >= M
    h = (k//M).bit_length()-1
    p = 1 << h
    s, r = divmod(k, p)
    slots = [p]*(2*M-s-1) + [p+r] + [2*p]*(s-M)
    assert len(slots) == M and sum(slots) == k
    first = h*k + 2*(k-M*p)
    second = sum(w*w for w in slots)-k
    for i in range(1,h+1):
        t = 1 << i
        second += min(k%t, (-k)%t)**2
    binary = Q(2*(first*k-second), k*k)
    candidates = []
    for b, aa in PROFILES.items():
        for a in aa:
            masses = slots.copy()
            i = 0
            for d in profile(a,b)[:-1]:
                masses.append(sum(masses[i:i+d-1]))
                i += d-1
            prefix = a*penalty(4)+penalty(b)+Q(2*sum(w*(k-w) for w in masses), k*k)
            candidates.append((binary+prefix,a,b))
    return min(candidates)


def direct(k):
    # Minimize the same cost over every reduced rooted tree.
    # F[s] includes a subtree's incoming edge cost.
    # H[s,j] is the minimum sum of F for j children totaling s leaves.
    def edge(s):
        return Q(2*s*(k-s), k*k)
    F = {1:edge(1)}
    H = {(1,1):F[1]}
    for s in range(2,k+1):
        for j in range(2,s+1):
            H[s,j] = min(F[t]+H[s-t,j-1] for t in range(1,s-j+2))
        F[s] = edge(s)+min(H[s,j]+penalty(j+int(s<k)) for j in range(2,s+1))
        H[s,1] = F[s]
    return F[k]


if __name__ == '__main__':
    for k in (45, 48, 59, 64, 78, 87, 88, 89, 90, 91, 109, 127, 129):
        v,a,b = score(k)
        assert direct(k) == v
        print(k, v, a, b, f'{v-2*log2(k):.10f}')
    for k in list(range(45,1001))+[10**25+7, 2**150-1]:
        value,a,b = score(k)
        assert score(2*k) == (value+2-Q(1,k),a,b)
    print('Dyadic recurrence and degree profiles checked.')

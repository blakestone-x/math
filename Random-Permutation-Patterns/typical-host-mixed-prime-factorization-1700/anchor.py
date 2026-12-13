"""Two-sample anchor tests by direct rank-pair counting; no author code."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations, product
from math import factorial


def anchors(k, r):
    # Sets share the first r labels, then k-r private labels each. Last is y.
    a, b = set(range(k)), set(range(r)) | set(range(k, 2*k-r))
    y = 2*k-r
    C = Counter()
    for order in permutations(range(y+1)):
        j = order.index(y)
        adj = lambda S: {next((x for x in seq if x in S), None)
                         for seq in (order[j+1:], order[:j][::-1])} - {None}
        C.update(product(adj(a), adj(b)))
    D = factorial(y+1)
    # Independent x,y orders; both require success for the SAME source pair.
    cross = sum(F(c, D)**2 for c in C.values())
    diagonal = sum(F(c, D)**2 for (s,t),c in C.items() if s == t)
    assert diagonal == F(4*r,(y+1)**2)
    single = F(4*k,(k+1)**2)
    assert cross <= 2*single
    if r < k:
        fresh = F(4,k-r)
        shared = F(2*r*(k+1), k*(k-r+1))
        assert cross <= 2*single*(fresh+shared)
    return D, cross


def telescope():
    # Arbitrary signed test functions, three coordinates, unequal weights.
    alphabet = list(product(range(3), repeat=3))
    def mass(w):
        i,j,k = w
        return (1+i)*(2+j)*(4-k)
    total = sum(mass(w) for w in alphabet)
    cases = nonzero = 0
    for a,b in product(range(1,6),repeat=2):
        def f(w):
            i,j,k = w
            return (i**a - j*k + (k-j)*i) % (a+3) - i
        def g(w):
            i,j,k = w
            return (j**b - k + (j-i)*k) % (b+3) - j
        left = 2*(total*sum(mass(w)*f(w)*g(w) for w in alphabet)
              - sum(mass(w)*f(w) for w in alphabet)*sum(mass(w)*g(w) for w in alphabet))
        right = 0
        for x,y in product(alphabet,repeat=2):
            for h in range(3):
                t = x[:h] + (y[h],) + x[h+1:]
                u = y[:h] + x[h:]
                v = y[:h+1] + x[h+1:]
                right += mass(x)*mass(y)*(f(x)-f(t))*(g(u)-g(v))
                cases += 1
        assert left == right
        nonzero += left!=0
    print("unequal ternary hybrid contributions / nonzero covariances:", cases, nonzero)


total = 0
for k in range(1,5):
    row = []
    for r in range(k+1):
        n, v = anchors(k,r)
        total += n
        row.append(str(v))
    print("k", k, "cross moments by r", ", ".join(row))
print("orderings checked:", total)
telescope()

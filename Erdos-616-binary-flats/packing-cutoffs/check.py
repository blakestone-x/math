"""Reconstruct the extremal binary packings and check the finite inequalities."""
from fractions import Fraction as Q
from itertools import combinations

def span(basis):
    space = {0}
    for v in basis:
        space |= {a ^ v for a in space}
    return space

def check(ok):
    if not ok:
        raise ValueError("verification failed")

def witness(m):
    s = (m-1)//2
    n = m+s
    b = [1 << i for i in range(n)]
    if m == 7:
        return [[b[0], b[i], b[i+1]] for i in (1,3,5)] + [b[7:]]
    k = 5 if m == 8 else 6
    R = b[:s-2]
    a = b[s-2:]
    if m == 9:
        a.insert(6, a[0] ^ a[2] ^ a[4])
    return [R + a[2*i:2*i+2] for i in range(k)]

def run(m, minimum):
    s = (m-1)//2
    n = m+s
    bases = witness(m)
    dual = list(map(span, bases))
    check(all(len(B) == 2**s for B in dual))
    check(all(len(X & Y) <= 2**(s-2) for X,Y in combinations(dual,2)))
    edges = [{x for x in range(2**n) if all((x & a).bit_count()%2 == 0 for a in H)}
             for H in bases]
    check(all(len(E) == 2**m for E in edges))
    empty = [len(set.union(*I)) for k in range(1,len(edges)+1)
             for I in combinations(edges,k) if set.intersection(*I)=={0}]
    check(empty == [minimum])
    print(f"m={m}, n={n}, members={len(edges)}, vectors={minimum}, points={minimum-1}, cutoff={minimum-2}")

def f(j):
    return Q(2**j-1, j*2**(j-1))

def line(j):
    return Q(7,12) - Q(11,96)*(j-3)

if __name__ == "__main__":
    for m, minimum in enumerate([387,781,1679,3367], start=7):
        run(m, minimum)
    check(all(f(j) >= line(j) for j in range(1,8)))
    check(f(6)-line(6)==Q(17,192) and f(7)-line(7)==Q(71,448))
    check(7*line(4)+7*Q(1,16)*(f(7)-line(7))==Q(105,32)+Q(71,1024))
    check(6*line(Q(7,2))==Q(101,32))
    check(6*line(Q(13,4))==Q(213,64))
    for m in (9,10):
        lower = 2**m * 6 * line(Q(13,4))
        check(lower > {9:1679,10:3367}[m])
        print(f"m={m}, six members with a loose pair, vector lower bound={lower}")
    print("All checks passed.")

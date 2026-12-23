"""Independent checks of the mixed-radix construction for odd degrees."""
from itertools import permutations, combinations
from math import lcm
from random import Random

indices = (0, 210, 216, 220, 224, 225, 240)
L = lcm(*(abs((i-j)*(i-k)) for i,j,k in permutations(indices,3)))
assert L == 8382528000


def row(i,j,k):
    d = (i-j)*(i-k)
    assert L % d == j*k % d == 0
    return L//d, -(j+k)*(L//d), j*k//d


def run():
    rng = Random(171)
    stats = [max(abs(row(*t)[a]) for t in permutations(indices,3)) for a in range(3)]
    print('L', L, 'inverse row bounds', stats)
    for i,j,k in combinations(indices,3):
        points = (i,j,k)
        rows = [row(i,j,k), row(j,k,i), row(k,i,j)]
        def inverse(x,y,z):
            return [a*x+b*y+c*z for a,b,c in rows]
        for t in (0,1,2,50,10**40):
            q = L*t + 1
            M = q*q*(q+1)
            g = [L*p*p + q*p + q*q for p in points]
            def dot(u,v):
                return sum(a*b for a,b in zip(u,v))
            for m in [0, 1, -1, M//2, M-1, -M] + [rng.randrange(-2*M, 2*M) for _ in range(20)]:
                x = (t*t*m) % q
                a = (1-L*t)*m+L*L*((t*t*m)//q)
                y = (-t*a) % q
                z = (a+L*((-t*a)//q)) % (q+1)
                raw = inverse(x,y,z)
                assert (dot(raw,g)-m) % M == 0
                div = [v//q for v in raw]
                delta = inverse(0, dot([p*p for p in points],div), dot([p-1 for p in points],div))
                final = [b%q+d for b,d in zip(raw,delta)]
                assert (dot(final,g)-m) % M == 0
                assert max(map(abs,div)) <= sum(stats)
                assert max(map(abs,delta)) <= 3*sum(stats)*(240**2*stats[1]+239*stats[2])
    print('All 35 supports passed the sampled digit and carry tests.')


if __name__ == '__main__':
    run()

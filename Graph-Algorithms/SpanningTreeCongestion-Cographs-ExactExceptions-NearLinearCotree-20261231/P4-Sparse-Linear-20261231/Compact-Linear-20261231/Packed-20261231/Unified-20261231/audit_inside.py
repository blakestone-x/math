"""Compare every decision with explicit graph matching and the older Lean run."""
from collections import Counter
from itertools import chain, islice
import sys
from audit_jump import attacks
from audit_phase import bush, zig, stress
from audit_dyadic import shapes, code, bad_encodings, difficult, result
from verify_packed import graph, oracle, labels

def run(exe, ref, top, extra):
    assert __debug__
    it = chain((t for row in shapes(int(top)) for t in row),
               bad_encodings(), attacks(), (difficult(i) for i in range(int(extra))),
               (f(i) for f in (bush, zig, stress) for i in range(5)))
    stats = {b: Counter() for b in (0, 1, 3, 8, 32)}
    seen = probes = 0
    while batch := list(islice(it, 48)):
        words = list(map(code, batch))
        prior = result([ref], ['SHORT '+w for w in words])
        actual = result([exe], [str(b)+' '+w for w in words for b in stats])
        assert len(actual) == len(batch)*len(stats)
        for i, (t, w, old) in enumerate(zip(batch, words, prior, strict=True)):
            g = graph(t)
            d = list(map(len, g))
            n = len(g)
            p = int(old.split()[2])
            assert oracle(g,d,p) and (not p or not oracle(g,d,p-1)), (w,p)
            expected = []
            levels = {}
            for record in old.split()[5:]:
                j,k,*r = map(int,record.split(','))
                if j not in levels:
                    levels[j] = labels(t,1<<j)
                y = int(oracle(g,levels[j],k))
                assert y == int(r[-1]>0),(w,j,k,r)
                expected.append((j,k,y))
            probes += len(expected)
            for a,(b,c) in enumerate(stats.items()):
                row = actual[i*len(stats)+a].split()
                opt, asks, misses, weight, resumed, mixed, forks = map(int,row[:7])
                assert opt == p and [tuple(map(int,z.split(','))) for z in row[7:]] == expected, (w,b)
                assert 0 <= misses <= asks and 0 <= mixed <= asks and 0 <= resumed <= asks
                assert b*asks <= 2*weight <= 2*n*len(expected) <= 10*n.bit_length()*n
                assert weight<=b*asks
                assert 0<=forks<=(n-1)*len(expected)
                if not b:
                    assert not asks
                if b<2:
                    assert not mixed
                c.update(requests=asks,hits=asks-misses,weight=weight,
                         mixed=mixed,resumed=resumed,forks=forks,
                         beyond=max(0,asks-len(expected)))
            seen += 1
    print("inputs",seen,"decisions per capacity",probes)
    print("b requests hits side-mass mixed resumed scalar-forks excess-over-one-per-probe")
    for b,c in stats.items():
        print(b,*(c[k] for k in ["requests","hits","weight","mixed","resumed","forks","beyond"]))
    assert all(stats[3][k] for k in ["requests","hits","mixed","resumed","beyond"])
    print("PASS")

if __name__ == "__main__":
    run(*sys.argv[1:])

"""Compare online portion decisions with the pre-compression reference."""
from collections import Counter
from itertools import chain, islice
import sys
from audit_jump import attacks
from audit_dyadic import shapes, code, bad_encodings, difficult, result
from verify_packed import graph, oracle


def run(exe, ref, top, extra):
    assert __debug__
    it = chain((t for row in shapes(int(top)) for t in row),
               bad_encodings(), attacks(), (difficult(i) for i in range(int(extra))))
    stats = {(m,b): Counter() for b in (0, 1, 3, 8, 32) for m in ('','M')}
    seen = 0
    while batch := list(islice(it, 48)):
        words = list(map(code, batch))
        prior = result([ref], ['SHORT '+w for w in words])
        actual = result([exe], [m+str(b)+' '+w for w in words for m,b in stats])
        assert len(actual) == len(batch)*len(stats)
        for i, (t, w, old) in enumerate(zip(batch, words, prior, strict=True)):
            g = graph(t)
            d = list(map(len, g))
            n = len(g)
            p = int(old.split()[2])
            assert oracle(g,d,p) and (not p or not oracle(g,d,p-1)), (w,p)
            expected = []
            for record in old.split()[5:]:
                j,k,*r = map(int,record.split(','))
                expected.append((j,k,int(r[-1]>0)))
            for a,((m,b),c) in enumerate(stats.items()):
                row = actual[i*len(stats)+a].split()
                opt, asks, misses, skips, mixed, checks, negative = map(int,row[:7])
                assert opt == p and [tuple(map(int,z.split(','))) for z in row[7:]] == expected, (w,b)
                assert 0 <= skips <= asks <= len(expected) <= 5*n.bit_length()
                assert 0 <= mixed <= asks and 0 <= misses <= asks
                assert 0 <= checks <= asks*asks <= 75*n
                assert 0 <= negative <= skips
                if m:
                    assert (asks,mixed) == (prev_asks,prev_mixed)
                    assert prev_skips <= skips-negative
                    c.update(later=skips-negative-prev_skips)
                else:
                    assert negative == 0
                    prev_asks,prev_mixed,prev_skips = asks,mixed,skips
                if not b:
                    assert not asks
                if b < 2:
                    assert not mixed
                c.update(probes=len(expected), requests=asks, hits=asks-misses,
                         bypass=skips, mixed=mixed, comparisons=checks,negative=negative)
            seen += 1
    print('inputs',seen)
    print('capacity probes requests cache-hits scalar-bypasses mixed-requests comparisons later-success early-failure')
    for (m,b),c in stats.items():
        print(m+str(b),*(c[k] for k in ['probes','requests','hits','bypass','mixed','comparisons','later','negative']))
    assert all(stats['M',8][k] for k in ['hits','bypass','mixed'])
    print('PASS')


if __name__ == '__main__':
    run(*sys.argv[1:])

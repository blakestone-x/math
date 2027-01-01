"""Cross-check transcripts, standalone word kernels, and the C++ Tiny transition."""
from audit_dyadic import shapes, code, difficult, bad_encodings, result
from itertools import chain, islice
from random import Random
import sys


def micro(lean, cpp):
    rng = Random(0xAA72)
    positive = fail = exhausted = 0
    for batch in range(32):
        queries, other = [], []
        for _ in range(512):
            l, h = sorted(rng.choices(range(9), k=2))
            params = [l, h, rng.randrange(10), rng.randrange(10)]
            n = rng.randrange(1, 17)
            steps = []
            for _ in range(n):
                s = rng.choice([1, 1, 2, 3, 4, 5, 30])
                steps += [rng.randrange(2), s, rng.randrange(s+1), rng.randrange(s+1)]
            total = sum(steps[1::4])
            x = rng.choices([0, 0, 0, 1, 2, 5, 1000, 10000000], k=18)
            if batch % 4 == 0:
                x = [0] * 18
            for i in {l, h}:
                x[2*i+rng.randrange(2)] += total
            queries.append('TINY ' + ' '.join(map(str, params+x+steps)))
            other.append(' '.join(map(str, params+x+[n]+steps)))
        a, b = result([lean], queries), result([cpp], other)
        for q, u, v in zip(queries, a, b, strict=True):
            assert u == v, (q, u, v)
            k = int(u.split()[0])
            positive += k > 0
            fail += k < 0
            exhausted += k == 0
    assert min(positive, fail, exhausted) > 0
    print('portion programs', positive+fail+exhausted, 'found', positive,
          'failed', fail, 'exhausted', exhausted, flush=True)


def main(lean, cpp, ref, order):
    assert __debug__
    print(*result([lean], ['CHECK']), sep='\n', flush=True)
    micro(lean, cpp)
    it = chain((t for row in shapes(int(order)) for t in row), bad_encodings(),
               (difficult(i) for i in range(96)))
    cases = probes = ticks = 0
    while batch := list(islice(it, 64)):
        src = [code(t) for t in batch]
        a = result([lean], ['RUN '+w for w in src])
        b = result([ref], ['SHORT '+w for w in src])
        for w, u, v in zip(src, a, b, strict=True):
            assert u == v, (w, u, v)
            cases += 1
            probes += int(u.split()[3])
            ticks += sum(int(z.split(',')[2]) for z in u.split()[5:])
    print('order', order, 'cases', cases, 'probes', probes, 'cursor ticks', ticks)
    print('PASS')


if __name__ == '__main__':
    main(*sys.argv[1:])

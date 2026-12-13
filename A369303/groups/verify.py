"""Exact finite part of the uniform digit-time bound. Python 3.10+."""
from collections import Counter
from queues import Decimal


def verify():
    histogram = Counter()
    min_total, max_excess, max_loss = 10**12, 0, 0
    peak = 0
    witness = None
    cases = 0
    for d in range(1,10):
        for r in range(1,10):
            if d == r:
                continue
            dec = Decimal(d, r)
            for k in range(1,13):
                for s in range(3):
                    w = dec.block(k,s)
                    count = dec.visits(k,s,w.gate+1)
                    if count > peak:
                        peak, witness = count, (d,r,k,s,w.gate+1)
                    assert count <= 10
                    histogram[count] += 1
                    cases += 1
                    if k == 12:
                        min_total = min(min_total, w.z)
                        max_excess = max(max_excess, w.peak-w.z)
                        max_loss = max(max_loss, w.peak-w.gate)
                        assert w.z >= 5*10**9
                        assert w.peak - w.z <= 4*10**9
                        assert w.peak - w.gate <= 10
    print('block classes checked', cases)
    print('no-reset visits histogram', sorted(histogram.items()))
    print('most inspected tens', peak, 'at d,r,k,s,x =', witness)
    print('12-digit minimum total', min_total)
    print('12-digit maximum peak minus total', max_excess)
    print('12-digit maximum peak minus gate', max_loss)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    verify()

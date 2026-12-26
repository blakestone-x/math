"""Test exact recovery of entire rows from the wall and noisy gap reports.

Uses only rational arithmetic. The observation includes labels but no bits.
Even the support intervals at each digit include the whole infinite tail.
"""
from fractions import Fraction as F
from random import Random
rng = Random(597130021)

def read_one_row(report, d, B):
    shift = d/B
    width = shift/(B-1)
    assert shift-2*width > 1
    def unique(v, values, low, high):
        choices = [x for x in values if low <= v-shift*x <= high]
        assert len(choices)==1
        return choices[0]
    bits = [unique(report[0], (0,1), 0, 1+width)]
    for u,v in zip(report,report[1:]):
        diff = unique(v-u-1,(-1,0,1),-width,1+width)
        bits.append(bits[-1]+diff)
    assert all(b in (0,1) for b in bits)
    return bits, [x-b*shift for x,b in zip(report,bits)]

for B in (F(301,100),F(7,2),F(6),F(7),F(4096)):
    trials, cells, inversions = 0,0,0
    for depth in (1, 6, 30):
        for j in range(10):
            n = 34
            X = []
            for i in range(n):
                gap = rng.choice([F(0),F(999999,1000000),F(rng.randrange(100),100)])
                X.append((X[-1]+1 if X else F(0))+gap)
            # The final displacement is just above the separation bound.
            df = (B-1)/(B-3) * F(1000001,1000000)
            tails = [rng.choice((0,1,1/B,1-1/B))/(B-1) for _ in X]
            # 1/B, 1-1/B times the maximal tail arise from 0111... and 1000...
            target = [x+df*t for x,t in zip(X,tails)]
            d, Y, rows = df, target, []
            for i in range(depth):
                row = [rng.getrandbits(1) for _ in X]
                rows.append(row)
                Y = [y+d*b for y,b in zip(Y,row)]
                d *= B
            inversions += sum(x>y for x,y in zip(Y,Y[1:]))
            for row in reversed(rows):
                recovered, Y = read_one_row(Y,d,B)
                assert recovered == row
                cells += n
                d /= B
            assert Y==target and d==df
            trials+=1
    print("base", B, "streets",trials,"bits",cells,"initial adjacent reversals",inversions)

#!/usr/bin/env python3
"""Three additional row-34 endpoint seam exclusions, no profile scorer."""
from argparse import ArgumentParser
from pathlib import Path

HERE=Path(__file__).resolve().parent
P=(13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21)
Q32=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
S32=3_253_746_652
LOWER=9_991_928_073

def old(c):return P[c:]+P[:c]
def candidate(c,g):
    q=old(c)
    return q[:g]+(34,)+q[g:]
def key(w):
    r={x:i for i,x in enumerate(sorted(w))}
    return tuple(r[x] for x in w)
def rows(s):return [tuple(map(int,l.split())) for l in s.splitlines()]

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('--lowk',type=Path,default=HERE.parent/'row-34-lowk')
    p.add_argument('--row32',type=Path,default=HERE.parent/'row-32-global')
    a=p.parse_args()
    base=rows((a.lowk/'endpoint-excluded.tsv').read_text())
    assert [r[:2] for r in base]==[(12,0),(13,33)] and all(r[-1]==LOWER for r in base)
    labeled,prof=(a.row32/'challenger-0-12.txt').read_text().split('|')
    assert labeled.strip()==f'cut=0 gap=12 exact=1 lower={S32}' and sum(map(int,prof.split()))==S32
    assert old(12)==(33,)+Q32 and old(13)==Q32+(33,)
    assert candidate(12,1)[:2]==(33,34) and candidate(13,32)[-2:]==(34,33)
    upper=3*S32+2
    assert upper==9_761_239_958<LOWER and LOWER-upper==230_688_115

    # The maximum-first vs maximum-last comparison at old cut 26.
    q=old(26)
    assert q[-1]==32
    R=tuple(x for x in q[:-1] if x<32)
    first=[tuple(v for v in q[i+1:] if v<x) for i,x in enumerate(q)]
    at=q.index(33)
    assert len(R)==31 and max(map(len,first))==24
    assert all(tuple(v for v in R if v in set(w))==w for i,w in enumerate(first) if i!=at)
    assert first[at]==(12,25,4,17,30,9,22,14,1,27,6,19,32)
    witness=(11,24,8,21,26,10,23,15,7,25,9,22,27)
    assert tuple(v for v in R if v in set(witness))==witness
    assert key(first[at])==key(witness)
    assert rows((HERE/'new-exclusions.tsv').read_text())==[(12,1,13),(13,32,12),(26,33,26)]
    print(f'(12,1), (13,32): both ≤{upper:,} < feasible {LOWER:,}.')
    print('(26,33) strictly loses to (26,0): explicit containment and max family lengths 24 < 31.')
    print('Five known strict linear exclusions including the preceding two. No entire circle excluded.')

"""Weak gap with at least seven marks: six to four occupied junctions."""
from collections import Counter
from importlib.util import module_from_spec,spec_from_file_location
from pathlib import Path
import sys

base=Path(__file__).resolve().parent.parent
def load(path):
    s=spec_from_file_location('local',base/path)
    mod=module_from_spec(s)
    s.loader.exec_module(mod)
    return mod

a=load('n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/weak.py')
b=load('n19-h9-eight-centers-fourteen-spokes-all-supported-1508/weak.py')
c=load('n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/masks.py')
d=load('n19-h9-eight-centers-fourteen-spokes-at-most-seven-marks-1513/scan.py')
e=load('n19-h9-eight-centers-fourteen-spokes-exactly-six-marks-1515/scan.py')
# Use the identical single witness WITHOUT the full-pair perimeter branch.
c.witness=b.witness

def classify(k,G,N,J,M):
    if k==6:return '1504',a.classify(G,N,J,M)
    if k==5:return '1508',b.choose(G,N,J,M)
    w=c.choose(G,N,J,M)
    if w[0]!='open':return '1512a',w
    w=c.pick(G,J,M)
    if w[0]!='open':return '1512b',w
    w=c.final(G,N,c.augment(N,J,M),M)
    if w[0]!='open':return '1512c',w
    w=next(d.words(G,J,M),None)
    if w:return '1513',w
    return '1515',next(e.words(G,J,M))

for k,f in [(6,a),(5,b),(4,c)]:
    counts=Counter()
    marks=Counter()
    for G,N,J,M in f.rows():
        if len(M)<7:continue
        assert len(J)==k and len(M)<=10
        marks[len(M)]+=1
        code,w=classify(k,G,N,J,M)
        assert w[0] not in ('open','full','flank')
        if not N[8] and sum(8 in t for t in M)==2:
            assert '8' not in ''.join(w[1:])
        counts[code,w[0]]+=1
        if '--ledger' in sys.argv:
            print(k,f.show(G),f.show(f.J0-J),f.show(M),code,*w)
    print(k,'total',sum(marks.values()),sorted(marks.items()))
    for code in sorted({u for u,v in counts}):
        sub=sorted((v,n) for (u,v),n in counts.items() if u==code)
        print(code,sum(n for v,n in sub),sub)

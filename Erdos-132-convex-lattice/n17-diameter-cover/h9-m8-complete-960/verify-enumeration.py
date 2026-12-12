"""Check independently enumerated mask coverage, receipts, and the algebra input."""
import itertools as it
import json
from pathlib import Path
H=Path(__file__).resolve().parent
D={tuple(map(int,name)) for name in "04 05 15 16 26 27 37 38".split()}
P=[tuple(map(int,name)) for name in "03 06 14 17 25 28 36 48".split()]
def allows(e,f):
    if len(set(e+f))<4:return True
    a,b=e;c,d=f
    if (a<c<b)!=(a<d<b): return True
    a,b,c,d=sorted(e+f)
    return (a,c) in D and (b,d) in D
assert P==[e for e in it.combinations(range(9),2) if e not in D and all(allows(e,f) for f in D)]
def refl(e):
    return tuple(sorted((3-a)%9 for a in e))
assert {refl(e) for e in D}==D
p=[P.index(refl(e)) for e in P]
def maskrefl(m):return sum(((m>>k)&1)<<p[k] for k in range(8))
allm={m for m in range(256) if 4<=m.bit_count()<=7}
M={min(m,maskrefl(m)) for m in allm}
assert len(allm)==162 and len(M)==90
chambers={}
rows=[]
for log in sorted((H/'logs').glob('shard*.out')):
    for s in log.read_text().splitlines():
        if s.startswith('ASSIGN '):
            _,dm,c,w=s.split()
            rows.append((int(dm),int(c),w))
        else:
            dm,j=s.split(' ',1)
            d=json.loads(j);t=(int(dm),d['c'])
            assert d['complete'] and 0<d['visits']<=180000 and t not in chambers
            chambers[t]=d
assert set(chambers)==set(it.product(M,[0,1]))
counts={k:0 for k in chambers}
for dm,c,w in rows:
    counts[dm,c]+=1
    assert len(w)==36
    X=dict(zip(it.combinations(range(9),2),map(int,w)))
    assert {p for p,r in X.items() if r==8}==D
    assert {p for p,r in X.items() if r==7}=={e for i,e in enumerate(P) if dm>>i&1}
assert all(v==chambers[k]['leaves'] for k,v in counts.items())
assert len(rows)==167
assert len({dm for dm,c,w in rows})==16
S={w for dm,c,w in rows}
assert len(S)==109
expected={r[1] for f in H.glob('gram-ledger-*.json') for r in json.loads(f.read_text())}
assert expected==S
print('162 masks, 90 reflection representatives, 180 completed mask/chamber searches')
print('16 nonempty representatives: 167 chamber leaves and 109 distinct rank words; exact match to Gram inputs')

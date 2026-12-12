"""Independent receipt, hull symmetry, and middle-stream coverage audit."""
from itertools import combinations,product
from pathlib import Path
import argparse
import json
import subprocess
S=Path(__file__).resolve().parent
pairs=list(combinations(range(9),2))
D={tuple(map(int,n)) for n in '04 05 15 16 26 27 37 38'.split()}
def permitted(e,f):
    if len(set(e+f))<4:return True
    a,b=e;c,d=f
    if (a<c<b)!=(a<d<b):return True
    a,b,c,d=sorted(e+f)
    return (a,c) in D and (b,d) in D
pool=[e for e in pairs if e not in D and all(permitted(e,f) for f in D)]
assert [''.join(map(str,e)) for e in pool]==['03','06','14','17','25','28','36','48']
def refl(e):return tuple(sorted((3-i)%9 for i in e))
assert D=={refl(e) for e in D}
ix=[pool.index(refl(e)) for e in pool]
def canonical(m):
    return min(m,sum(((m>>i)&1)<<j for i,j in enumerate(ix)))
live={m for m in range(256) if 4<=m.bit_count()<=7}
def load(n):return json.loads((S/n).read_text())
coarse=load('coarse-receipt.json')['rows']
assert set(map(int,coarse))==live
def obs(j):
    return all(b['complete'] and b['leaves']==0 for b in j)
for m,p in coarse.items():
    assert len(p)==2 and {q['c'] for q in p}=={0,1}
    assert all(0<q['visits']<=30001 and q['leaves'] in [0,1] for q in p)
C={canonical(int(m)) for m,p in coarse.items() if not obs(p)}
assert len(C)==19
data=load('middle-receipt.json')
h={}
project={}
for line in data['audit']:
    if line.startswith('PROJ '):
        _,m,p=line.split(' ',2)
        assert int(m) not in project;project[int(m)]=set(json.loads(p))
    else:
        m,v=line.split(' ',1);v=json.loads(v)
        k=(int(m),v['c'])
        assert k not in h and v['complete'] and 0<v['visits']<=180000
        h[k]=v
assert set(h)==set(product(C,[0,1]))
assert project=={int(m):set(p) for m,p in data['projections'].items()}
W=load('rank-words.json')['assignments']
assert len(W)==167
counts={k:0 for k in h}
ps={m:set() for m in C}
for m,c,w in W:
    m,c=int(m),int(c)
    T=list(map(int,w))
    assert len(T)==36 and all(1<=r<=8 for r in T)
    assert {p for p,r in zip(pairs,T) if r==8}==D
    assert {p for p,r in zip(pairs,T) if r==7}=={p for i,p in enumerate(pool) if m>>i&1}
    counts[m,c]+=1
    ps[m].add('.'.join(str(i) for i,r in enumerate(T) if r==6))
assert all(h[k]['leaves']==v for k,v in counts.items())
assert ps==project
mark={w for m,c,w in W}
assert len(mark)==109 and sum(bool(p) for p in ps.values())==16
assert mark=={r[1] for f in S.glob('gram-ledger-*.json') for r in json.loads(f.read_text())}
expected={(k,m) for k in (5,6) for m,p in ps.items() if p and 10-k<=m.bit_count()<=12-k}
assert len(expected)==26
rows=data['rows']
assert len(rows)==len(expected) and expected=={(a['k'],a['dm']) for a in rows}
assert all(a['mode'] in ('P','R') and a['terminal']['pass']==a['final']['totals'][-1]==0 for a in rows)
assert data['totals']==[sum(a['final']['totals'][i] for a in rows) for i in range(6)]
print('162 coarse masks; 19 pending reflection reps; 16 nonempty full rank reps; 167/109 labels.')
print('26 isolated mixed rows complete; exact totals:',data['totals'])
ap=argparse.ArgumentParser()
ap.add_argument('--replay-middle',action='store_true')
a=ap.parse_args()
if a.replay_middle:
    for q in rows:
        v=subprocess.run(['node',str(S/'verify-middle.cjs'),'8',str(q['k']),str(q['dm']),q['mode']],check=True,text=True,capture_output=True)
        z=v.stdout.splitlines()
        for fld in ['FINAL','terminal']:
            assert json.loads(next(l.split(' ',1)[1] for l in z if l.startswith(fld+' ')))==q[fld.lower()]
        assert int(next(l.split(' ',1)[1] for l in z if l.startswith('database ')))==q['database']
        print(q['k'],q['dm'],q['mode'],'ok',flush=True)

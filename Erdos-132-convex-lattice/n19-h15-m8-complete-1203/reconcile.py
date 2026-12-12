from io import StringIO
from read_ledger import read_ledger
"""Quick independent orbit/receipt reconciliation using a cached Python census.
Pass the JSON array written by json.dumps(generate.solve(8)). For a fresh
census including the independent mask generator run audit.py . --recount.
"""
from pathlib import Path
from collections import Counter
from itertools import combinations
from read_masks import read_masks
import csv,json,sys
P=Path(__file__).resolve().parent
n=15; E=list(combinations(range(n),2)); index={e:i for i,e in enumerate(E)}
D=[[1 << index[tuple(sorted(((a+s*x)%n,(a+s*y)%n)))] for x,y in E]
   for a in range(n) for s in (-1,1)]
def key(U):
    nums=[index[tuple(e)] for e in U]
    return min(sum(d[j] for j in nums) for d in D)
def size(U):
    return len({q for e in U for q in e})
def forest(U):
    adj={}
    def root(x):
        while x in adj: x=adj[x]
        return x
    for x,y in U:
        a,b=root(x),root(y)
        if a==b:return False
        adj[a]=b
    return True
R=json.loads(Path(sys.argv[1]).read_text())
wanted={i:(key(U),size(U)) for i,U in enumerate(R) if size(U)>=10}
assert all(forest(R[i]) for i in wanted)
M=read_masks(P)
K={key(r['U']):r['count'] for r in M}
assert len(K)==len(M)==24681 and set(K)=={k for k,_ in wanted.values()}
assert Counter(v for _,v in wanted.values())=={10:8731,11:10400,12:4663,13:834,14:52,15:1}
seen=set();stats=[0]*9
with StringIO(read_ledger(P/'receipts.csv')) as f:
    for fields in csv.reader(f):
        i,*x=map(int,fields)
        assert i not in seen and len(x)==9 and min(x)>=0
        seen.add(i)
        raw,group,rows,terminal,C9,first,visits,retries,retry_visits=x
        assert raw==K[wanted[i][0]]
        assert first+C9==terminal and terminal<=rows and retries<=first
        stats=[x+y for x,y in zip(stats,x)]
assert seen==wanted.keys()
assert stats==[12716165, 3535232, 223571, 161213, 982, 160231, 8726340, 0, 0]
print(f"PASS independent masks match all {len(seen)} Python forest orbits and per-type closure receipts",stats)

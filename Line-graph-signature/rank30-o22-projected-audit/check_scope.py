"""Independently authenticate pilot witnesses and complete ledger scope; no witness search."""
from pathlib import Path
from hashlib import sha256
from itertools import combinations
import gzip
import re
import sys

assert __debug__
assert len(sys.argv) in (1,2)
case=Path('census.txt')
assert sha256(case.read_bytes()).hexdigest()=='62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f'
seeds=[tuple(tuple(map(int,e.split('-'))) for e in l.split(' : ')[-1].split())
       for l in case.read_text().splitlines() if l.startswith('seed ')]
assert len(seeds)==385 and all(len(s)==33 for s in seeds)
f=gzip.decompress(Path('pilot.txt.gz').read_bytes())
assert sha256(f).hexdigest()=='9cd4361323b4331ed54674c49b300ee0c6bdda25ef152d98d3d59fe9824c16d1'
rows=iter(f.decode().splitlines())
counts=[0]*5

def is_forest(A,E):
    adjacency={v:set() for v in A}
    m=0
    for a,b in E:
        if a in A and b in A:
            adjacency[a].add(b)
            adjacency[b].add(a)
            m+=1
    unseen=set(A); comps=0
    while unseen:
        u=unseen.pop(); todo=[u]; comps+=1
        while todo:
            v=todo.pop(); q=adjacency[v]&unseen
            todo.extend(q); unseen-=q
    return m==len(A)-comps

for id,E in enumerate(seeds[:10]):
    actual=[0,0,0,0]
    for X in combinations(range(33),3):
        pairs=[set(E[i]) for i in X]
        C=set.union(*pairs)
        if len(C)!=6: continue
        actual[0]+=1
        a,i,j,k,token=next(rows).split()
        assert int(a)==id and tuple(map(int,(i,j,k)))==X
        if token=='tri':
            # A triangle of the contracted graph exists exactly when the
            # six endpoints induce a 6-cycle using the three X-links.
            d={x:0 for x in C}
            for u,v in E:
                if u in C and v in C:d[u]+=1;d[v]+=1
            assert list(d.values())==[2]*6
            actual[1]+=1
        else:
            S=int(token)
            assert 0<S<1<<19 and S.bit_count()==5
            quotient_pairs=pairs+[{x} for x in range(22) if x not in C]
            assert len(quotient_pairs)==19
            A=set.union(*(P for j,P in enumerate(quotient_pairs) if not (S>>j&1)))
            assert is_forest(A,E)
            actual[2]+=1
    key,number,*rest,word,t=next(rows).split()
    assert key=='seed-count' and int(number)==id and word=='trials'
    assert list(map(int,rest))==actual
    for j,x in enumerate(actual+[int(t)]):counts[j]+=x
tag,*rest,word,t=next(rows).split()
assert tag=='total' and word=='trials' and next(rows,None) is None
assert list(map(int,rest+[t]))==counts

initial=counts[:]
ledger=Path(sys.argv[1] if len(sys.argv)==2 else 'ledger.tsv')
raw=ledger.read_bytes()
blocks=raw.decode().splitlines()
assert len(blocks)==15
for lo,line in zip(range(10,385,25),blocks,strict=True):
    a,b,total,tri,ok,bad,trials,digest=line.split('\t')
    assert (int(a),int(b))==(lo,lo+25) and re.fullmatch('[0-9a-f]{64}',digest)
    v=list(map(int,(total,tri,ok,bad,trials)))
    assert v[0]==25*3586==v[1]+v[2]+v[3] and v[3]==0
    for j,x in enumerate(v):counts[j]+=x
assert counts[0]==385*3586
print('range seeds triples triangles forests unresolved candidate-checks')
for name,n,row in [('pilot',10,initial),('extension',375,[x-y for x,y in zip(counts,initial,strict=True)]),('total',385,counts)]:
    print(name,n,*row)
print('ledger-sha256',sha256(raw).hexdigest())

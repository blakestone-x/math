"""Match each output of the fifteen-contact reduction to a local chart."""
from collections import Counter
from itertools import permutations, combinations
from pathlib import Path
from hashlib import sha256
import ast
import subprocess
import sys

def edge(i,j):
    return tuple(sorted((i,j)))

def edges(label,keys):
    return {edge(label[i],label[j]) for i,j in keys.split()}

def cyclic(T):
    return any(sorted(d)==d for d in [[s*(i-T[0])%8 for i in T] for s in (1,-1)])

def choose(row):
    smooth,(A,G,M,V,L,w,arcs,E)=row
    Marks=set(M)|{(0,V)}|{edge(V,i) for i in L}
    for chart,order,gk,mk,free in [
            (1,'BPUFQCV','BF PQ','BQ PF BU FV UV CU','CP'),
            (2,'BPHFQC','BF PQ CH','BQ PF BH',''),
            (3,'BPHUFQCV','BF PQ CH','PF HQ BU CU FV HV UV','')]:
        for perm in permutations(A,5 if chart==1 else 6):
            label=dict(zip([i for i in order if i not in 'UV'],perm))
            for u,v in [(0,V),(V,0)]:
                if chart!=2:label.update(U=u,V=v)
                T=tuple(label[i] for i in order)
                if not cyclic(T):continue
                allp={edge(i,j) for i,j in combinations(T,2)}-edges(label,free)
                if (allp&set(G))!=edges(label,gk) or (allp&Marks)!=edges(label,mk):continue
                def junction(s):
                    i,j=(label[a] for a in s)
                    return (set(arcs[i])&set(arcs[j]))-{w}
                for x in junction('BP'):
                    for y in junction('CQ' if chart==3 else 'FQ'):
                        if x==y or (chart!=3 and edge(x,y) not in E):continue
                        if chart==2:
                            for z in junction('BC')-{x,y}:return chart,T,x,y,z
                        else:return chart,T,x,y
    raise AssertionError(row)

source=Path(__file__).resolve().parent.parent/'n19-h8-six-active-fifteen-contact-reduction-1341'/'verify.py'
if len(sys.argv)>1 and not sys.argv[1].startswith('--'):source=Path(sys.argv[1])
assert sha256(source.read_bytes()).hexdigest()=='edd8e79fc38d4084095e78168bb46b472f5eab6483f6f5aec0fee5b6c8a6c4fb'
result=subprocess.check_output([sys.executable,'-B',str(source),'--residual'],text=True)
seen=set()
counts=Counter()
for line in result.splitlines():
    if not line.startswith(('3 (','4 (')):continue
    row=ast.literal_eval((line[0]+','+line[2:]))
    assert line not in seen
    seen.add(line)
    match=choose(row)
    counts[match[0]]+=1
    if '--ledger' in sys.argv:print(match,row)
print(sorted(counts.items()))
assert counts=={1:36,2:16,3:10}


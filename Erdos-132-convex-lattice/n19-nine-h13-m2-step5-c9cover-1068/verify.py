from pathlib import Path
import json,subprocess
from generate import solve,fullmasks,n,edge
P=Path(__file__).resolve().parent;assert n==13
U=solve(2);assert len(U)==31
ids=[i for i,u in enumerate(U)if len(A:={a for e in u for a in e})==4 and all((a+1)%n not in A for a in A) and min(min((a-b)%n,(b-a)%n)for a,b in u)==5]
assert ids==[21,22,23,24]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert len(counts)==4 and all(r['off']==6 for r in J)
C=json.loads((P/'cases.json').read_text());assert len(C)==49
seen=set()
for i,num,expected in zip(ids,[13693,20242,20884,17355],[15,20,14,0]):
 M=fullmasks(U[i],14);assert len(M)==num==counts[canon(U[i])]
 W=[c for c in C if c['type']==i];assert len(W)==expected
 for c in W:
  d=c['data'];assert d['n']==13 and d['off']==6 and d['U']==list(map(list,U[i]))
  assert M[c['raw_index']]==list(map(tuple,d['D']))
  k=(i,c['raw_index']);assert k not in seen;seen.add(k)
  X=set(c['cover']);assert len(X)==2 and all(len(X&set(e))==1 for e in U[i])
  cy=c['cycle'];V=sorted(cy);assert len(cy)==len(set(cy))==9 and not X&set(cy)
  E=set(map(tuple,d['D']));ce={tuple(sorted((a,b)))for a,b in zip(cy,cy[1:]+cy[:1])}
  assert len(ce)==9 and ce<=E
  assert all(min((V.index(a)-V.index(b))%9,(V.index(b)-V.index(a))%9)==4 for a,b in ce)
 print('PASS type',i,'full raw masks',num,'analytic C9-cover cases',expected)
print('PASS49 distinct exact masks. Each leaves17 sites with at most8 distances and diameter C9 after deleting2 D-cover endpoints, contradicting global C9 cap12. No whole-type claim.')

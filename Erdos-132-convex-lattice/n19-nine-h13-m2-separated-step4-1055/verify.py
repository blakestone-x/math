from pathlib import Path
import tempfile,subprocess,json
from collections import Counter
from itertools import combinations
from generate import solve,fullmasks,profilecaps,n,edge
P=Path(__file__).resolve().parent;assert n==13
U=solve(2);assert len(U)==31
adj=lambda A:sum((a-b)%n in(1,n-1)for a,b in combinations(A,2))
M=[(i,u)for i,u in enumerate(U)if len({a for e in u for a in e})==4]
assert len(M)==22 and Counter(adj({a for e in u for a in e})for i,u in M)=={0:10,1:9,2:3}
ids=[i for i,u in M if adj({a for e in u for a in e})==0 and any(min((a-b)%n,(b-a)%n)==4 for a,b in u)]
assert ids==[11,12,13]
assert [U[i]for i in ids]==[((0,4),(2,6)),((0,4),(2,7)),((0,4),(2,8))]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True))
assert J==json.loads((P/'independent.json').read_text());C={canon(r['U']):r['count']for r in J}
assert len(C)==3 and all(r['off']==6 for r in J)
R=json.loads((P/'grouped.json').read_text());assert len(R)==3
with tempfile.TemporaryDirectory(prefix='h13-m2-separated-step4-')as td:
 T=Path(td)
 for i,ex in zip(ids,R):
  assert profilecaps(U[i])==6
  D=fullmasks(U[i],14);assert len(D)==C[canon(U[i])]
  name=f'u{i}';text=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=D)),text=True)
  rows=json.loads((T/(name+'.open')).read_text());assert rows==[]
  assert dict(index=i,U=[list(e)for e in U[i]],off=6,masks=len(D),out=text,residual=rows)==ex
  print(text,end='')
assert sum(r['masks']for r in R)==20051
assert sum(int(r['out'].split('group visits ')[1].split()[0])for r in R)==5726
print('PASS all3 separated step4 matching types;20051 exact full d-masks;5726groupvisits;all10chambers;zero residuals. No terminal search or cutoff. Other matching types remain open.')

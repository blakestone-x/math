from pathlib import Path
import json,tempfile,subprocess
from generate import solve,fullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==14
U=solve(3);assert len(U)==182
ids=[i for i,u in enumerate(U)if any(min((a-b)%n,(b-a)%n)==4 for a,b in u)];assert ids==[0]
assert U[0]==((0,4),(0,5),(4,13))
assert not any(len({a for e in u for a in e})==3 for u in U)
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
assert len(J)==1 and canon(J[0]['U'])==canon(U[0])and J[0]['off']==8 and J[0]['count']==10367
D=fullmasks(U[0],12);assert len(D)==10367
with tempfile.TemporaryDirectory(prefix='h14-m3-step4-')as t:
 T=Path(t);out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),'u0'],cwd=T,input=json.dumps(dict(n=n,U=U[0],D=D)),text=True)
 assert out=='u0 10367 chambers 10 group visits 1636 unresolved 0\n'
 res=json.loads((T/'u0.open').read_text());assert res==[]
 assert [dict(index=0,U=[list(e)for e in U[0]],off=8,masks=len(D),out=out,residual=res)]==json.loads((P/'grouped.json').read_text())
 assert out==(P/'grouped.txt').read_text()
print('PASS h14 mD3 unique step4 path:182total graph types;one selected;10367 full d-masks;1636 grouped visits;all10chambers;zero residuals, no terminal search or cutoff. Triangle count already zero in inherited census.')

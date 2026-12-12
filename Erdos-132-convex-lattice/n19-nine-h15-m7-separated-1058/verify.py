from pathlib import Path
from itertools import combinations
import json,subprocess,tempfile,shutil
from streamgen import iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15
pairs=list(combinations(range(n),2))
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
sets=[A for A in combinations(range(n),7)if all((a+1)%n not in A for a in A)]
assert len(sets)==15
shapes=set()
for A in sets:
 u=[e for e in combinations(A,2)if min(e[1]-e[0],n-e[1]+e[0])>=6]
 assert len(u)==7 and all(sum(v in e for e in u)==2 for v in A)
 shapes.add(canon(u))
assert len(shapes)==1
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'7'],text=True));assert J==json.loads((P/'independent.json').read_text())
assert len(J)==1 and J[0]['off']==8 and J[0]['count']==64
U=J[0]['U'];assert {canon(U)}==shapes
M=list(iterfullmasks(tuple(map(tuple,U)),12));assert len(M)==64
with tempfile.TemporaryDirectory(prefix='h15m7sep-')as tmp:
 T=Path(tmp)
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 out=subprocess.check_output(['node','rank-masks.cjs','star7.json'],cwd=T,input=json.dumps(dict(n=n,U=U,D=M)),text=True)
 assert out==(P/'grouped.txt').read_text()
 R=json.loads((T/'star7.json.open').read_text());assert R==json.loads((P/'star7.json.open').read_text()) and len(R)==140
 terminal=[]
 for j,D in enumerate(sorted({tuple(q['D'])for q in R})):terminal.append([f't{j}.json',dict(n=n,U=U,D=[list(pairs[k])for k in D],off=8)])
 assert len(terminal)==64 and terminal==json.loads((P/'terminal-inputs.json').read_text())
 for name,d in terminal:(T/name).write_text(json.dumps(d))
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node',src,*[name for name,d in terminal]],cwd=T,text=True);rows=[json.loads(x)for x in out.splitlines()]
  assert len(rows)==64 and all(r['closed']==10 and r['opens']==[]for r in rows)
  assert sum(r['nodes']for r in rows)==164967 and out==(P/dst).read_text()
print('PASS n19 h15 separated seven diameters:15independent7sets;oneforcedgraph;64fullmasks;282groupvisits;140residualrows;64terminals;all640chambers closed164967visits both unbudgeted orders. Eight or more excluded by independent active count<=7 and diameter degree<=2.')

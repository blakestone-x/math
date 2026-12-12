from pathlib import Path
import tempfile,subprocess,json,itertools,os
from generate import solve,fullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==13
U=solve(2);assert len(U)==31
ids=[i for i,u in enumerate(U)if len({a for e in u for a in e})==3];assert ids==[0,1,2,3,4,14,15,16,25]
ids=ids[:-1]
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True));assert J==json.loads((P/'independent.json').read_text())
C={canon(r['U']):r['count']for r in J};assert len(C)==9 and all(r['off']==7 for r in J)
assert len(fullmasks(U[25],13))==C[canon(U[25])]==642
R=json.loads((P/'grouped.json').read_text());assert len(R)==8
with tempfile.TemporaryDirectory(prefix='h13-m2-unbalanced-stars-')as t:
 T=Path(t);(T/'terminals').mkdir();term=[];pairs=list(itertools.combinations(range(n),2))
 for i,ex in zip(ids,R):
  D=fullmasks(U[i],13);assert len(D)==C[canon(U[i])]
  name=f'u{i}';out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=D)),text=True)
  rows=json.loads((T/(name+'.open')).read_text());assert dict(index=i,U=[list(e)for e in U[i]],off=7,masks=len(D),out=out,residual=rows)==ex
  for j,inds in enumerate(sorted({tuple(sorted(r['D']))for r in rows})):
   data=dict(n=n,U=[list(e)for e in U[i]],D=[list(pairs[k])for k in inds],off=7);f=f'terminals/u{i}-mask{j}.json';term.append([f,data]);(T/f).write_text(json.dumps(data))
 assert term==json.loads((P/'terminal-inputs.json').read_text())and len(term)==154
 assert sum(r['masks']for r in R)==1623 and sum(len(r['residual'])for r in R)==400
 assert sum(int(r['out'].split('group visits ')[1].split()[0])for r in R)==3838
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node','--max-old-space-size=512',str(P/src),*sorted(f for f,d in term)],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)
  assert out==(P/dst).read_text();rows=[json.loads(s)for s in out.splitlines()]
  assert len(rows)==154 and all(r['closed']==10 and not r['opens']for r in rows)
  assert sum(r['nodes']for r in rows)==120754
  print(dst,'visits',sum(r['nodes']for r in rows))
print('PASS n19 h13 eight unbalanced diameter-star types;1623fullmasks;3838groupvisits;400residualrows;154terminal masks,1540chambers,120754visits bothorders. Balancedstar06/07 and disjointdiameters remain open.')

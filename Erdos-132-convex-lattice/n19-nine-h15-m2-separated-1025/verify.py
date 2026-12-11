from pathlib import Path
import tempfile,subprocess,json,shutil,itertools,sys,re
from generate import solve,profilecaps,fullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15
U=solve(2);assert len(U)==20

def separated(u):
 A={a for e in u for a in e}
 return len(A)==4 and all((a+1)%n not in A for a in A)

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
ids=[i for i,u in enumerate(U)if separated(u)];assert ids==[7,8,9,10,11,12,16,17,18,19]
assert all(profilecaps(U[i])==4 for i in ids)
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert len(counts)==10 and all(r['off']==4 for r in J)
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==10
freeze='--freeze'in sys.argv
with tempfile.TemporaryDirectory(prefix='h15-m2-separated-')as tmp:
 T=Path(tmp)
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 fresh=[];terminal=[];pairs=list(itertools.combinations(range(n),2))
 for i,expect in zip(ids,recorded):
  masks=fullmasks(U[i],16);assert len(masks)==counts[canon(U[i])]
  name=f'u{i}.json';out=subprocess.check_output(['node','rank-masks.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=masks)),text=True)
  res=json.loads((T/(name+'.open')).read_text());row=dict(index=i,U=[list(e)for e in U[i]],off=4,masks=len(masks),out=out,residual=res)
  assert row==expect;fresh.append(row)
  for j,D in enumerate(sorted({tuple(q['D'])for q in res})):
   terminal.append([f'u{i}-t{j}.json',dict(n=n,U=row['U'],D=[list(pairs[k])for k in D],off=4)])
  del masks
 assert sum(r['masks']for r in fresh)==417528
 assert sum(len(r['residual'])for r in fresh)==40 and len(terminal)==20
 assert terminal==json.loads((P/'terminal-inputs.json').read_text())
 for name,d in terminal:(T/name).write_text(json.dumps(d))
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node',src,*[name for name,d in terminal]],cwd=T,text=True);rows=[json.loads(x)for x in out.splitlines()]
  assert len(rows)==20 and all(r['closed']==10 and r['opens']==[]for r in rows)
  assert sum(r['nodes']for r in rows)==3604
  if freeze:(P/dst).write_text(out)
  else:assert (P/dst).read_text()==out
print('PASS h15mD2 separated matching:20total graph types;10 selected;417528full d-masks;40residual chamber rows;20full masks;both unbudgeted terminal orders close all200chambers in3604visits each.')

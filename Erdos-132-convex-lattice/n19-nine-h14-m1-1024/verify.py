from pathlib import Path
import tempfile,subprocess,json,shutil,itertools,sys,os
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent;assert n==14
assert solve(1)==[((0,5),),((0,6),),((0,7),)]
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'1'],text=True))
assert J==[{'U':[[0,5]],'off':5,'count':628},{'U':[[0,6]],'off':5,'count':1074},{'U':[[0,7]],'off':5,'count':1438}]
assert J==json.loads((P/'independent.json').read_text())
freeze='--freeze'in sys.argv
with tempfile.TemporaryDirectory(prefix='n19-h14-m1-')as t:
 T=Path(t);(T/'terminals').mkdir()
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 ledger=[];terminals=[];pairs=list(itertools.combinations(range(n),2))
 for step,count,visits,residuals,distinct in [(5,628,270,0,0),(6,1074,1074,38,18),(7,1438,2958,392,104)]:
  masks=fullmasks([(0,step)],15);assert len(masks)==count
  name=f'm1-step{step}';text=subprocess.check_output(['node','--max-old-space-size=512','rank-masks.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=[[0,step]],D=masks)),text=True)
  assert text==f'{name} {count} chambers 10 group visits {visits} unresolved {residuals}\n';ledger.append(text)
  rows=json.loads((T/(name+'.open')).read_text());assert len(rows)==residuals
  D=sorted({tuple(sorted(r['D']))for r in rows});assert len(D)==distinct
  for j,inds in enumerate(D):
   data=dict(n=n,U=[[0,step]],D=[list(pairs[i])for i in inds],off=5)
   name=f'terminals/step{step}-mask{j}.json';terminals.append((name,data));(T/name).write_text(json.dumps(data))
 assert len(terminals)==122
 outputs={'grouped.txt':''.join(ledger),'terminal-inputs.json':json.dumps(terminals,separators=(',',':'))+'\n'}
 for src,dst,visits in [('rank-terminal.cjs','terminal.txt',37786),('rank-terminal-alternate.cjs','alternate.txt',37786)]:
  text=subprocess.check_output(['node','--max-old-space-size=512',src,*sorted(a for a,b in terminals)],cwd=T,env=dict(os.environ,BUDGET='2000'),text=True)
  rows=[json.loads(x)for x in text.splitlines()];assert len(rows)==122 and all(r['closed']==10 and not r['opens']for r in rows)
  assert sum(r['nodes']for r in rows)==visits
  A=dict(terminals)
  for r in rows:assert {k:r[k]for k in ['U','off']}=={k:A[r['path']][k]for k in ['U','off']}
  outputs[dst]=text
 for name,text in outputs.items():
  if freeze:(P/name).write_text(text)
  else:assert (P/name).read_text()==text
print('PASS h14 mD1:3 diameter types;3140 full hull-d masks;4302 grouped visits;122 terminal masks close all1220 chambers in37786 visits, both orders; no unresolved cases.')

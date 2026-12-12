from pathlib import Path
import tempfile,subprocess,json,shutil,itertools,sys,os
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent;assert n==12
assert solve(1)==[((0,3),),((0,4),),((0,5),),((0,6),)]
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'1'],text=True))
assert J==[{'U':[[0,3]],'off':7,'count':140},{'U':[[0,4]],'off':7,'count':343},{'U':[[0,5]],'off':7,'count':636},{'U':[[0,6]],'off':7,'count':767}]
assert J==json.loads((P/'independent.json').read_text())
freeze='--freeze'in sys.argv
with tempfile.TemporaryDirectory(prefix='n19-h12-m1-step5-')as t:
 T=Path(t);(T/'terminals').mkdir()
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 ledger=[];terminals=[];pairs=list(itertools.combinations(range(n),2))
 for step,count,visits,residuals,distinct in [(5,636,3430,692,158)]:
  masks=fullmasks([(0,step)],13);assert len(masks)==count
  name=f'm1-step{step}';text=subprocess.check_output(['node','--max-old-space-size=512','rank-masks.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=[[0,step]],D=masks)),text=True)
  assert text==f'{name} {count} chambers 10 group visits {visits} unresolved {residuals}\n';ledger.append(text)
  rows=json.loads((T/(name+'.open')).read_text());assert len(rows)==residuals
  D=sorted({tuple(sorted(r['D']))for r in rows});assert len(D)==distinct
  for j,inds in enumerate(D):
   data=dict(n=n,U=[[0,step]],D=[list(pairs[i])for i in inds],off=7)
   name=f'terminals/step{step}-mask{j}.json';terminals.append((name,data));(T/name).write_text(json.dumps(data))
 assert len(terminals)==158
 outputs={'grouped.txt':''.join(ledger),'terminal-inputs.json':json.dumps(terminals,separators=(',',':'))+'\n'}
 for src,dst,visits in [('rank-terminal.cjs','terminal.txt',350780),('rank-terminal-alternate.cjs','alternate.txt',350780)]:
  text=subprocess.check_output(['node','--max-old-space-size=512',src,*sorted(a for a,b in terminals)],cwd=T,env=dict(os.environ,BUDGET='2000'),text=True)
  rows=[json.loads(x)for x in text.splitlines()];assert len(rows)==158 and sum(r['closed']<10 for r in rows)==10 and all(r['closed']+len(r['opens'])==10 for r in rows)
  assert sum(r['nodes']for r in rows)==visits
  A=dict(terminals)
  for r in rows:assert {k:r[k]for k in ['U','off']}=={k:A[r['path']][k]for k in ['U','off']}
  outputs[dst]=text
  todo=[r['path']for r in rows if r['closed']<10]
  expected=[f'terminals/step5-mask{k}.json'for k in [101,102,103,51,81,83,86,88,96,98]];assert todo==expected
  retry=subprocess.check_output(['node','--max-old-space-size=512',src,*todo],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)
  rr=[json.loads(x)for x in retry.splitlines()];assert [r['path']for r in rr]==todo and all(r['closed']==10 and r['opens']==[]for r in rr)
  assert sum(r['nodes']for r in rr)==249242
  outputs['retry-'+dst]=retry
 for name,text in outputs.items():
  if freeze:(P/name).write_text(text)
  else:assert (P/name).read_text()==text
print('PASS h12 mD1 step5:636 full masks;3430 grouped visits;158 terminal masks;each initial traversal350780visits with10cutoffmasks,all10retriescomplete249242visits;all1580chambers covered bothorders. Step6 not excluded.')

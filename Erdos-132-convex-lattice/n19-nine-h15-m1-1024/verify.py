from pathlib import Path
import tempfile,subprocess,json,shutil,itertools,sys
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent
assert n==15
assert solve(1)==[((0,6),),((0,7),)]
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'1'],text=True))
assert J==[{'U':[[0,6]],'off':4,'count':705},{'U':[[0,7]],'off':4,'count':972}]
assert J==json.loads((P/'independent.json').read_text())
freeze='--freeze'in sys.argv
with tempfile.TemporaryDirectory(prefix='n19-h15-m1-')as t:
 T=Path(t)
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 ledger=[];residual=[]
 for step,count in [(6,705),(7,972)]:
  masks=fullmasks([(0,step)],16);assert len(masks)==count
  name=f'm1-step{step}';text=subprocess.check_output(['node','rank-masks.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=[[0,step]],D=masks)),text=True)
  ledger.append(text);rows=json.loads((T/(name+'.open')).read_text())
  if step==6:assert rows==[]
  else:
   assert [r['c']for r in rows]==[3,4,5,8,9]
   assert len({tuple(r['D'])for r in rows})==1
   residual=rows[0]['D']
 pairs=list(itertools.combinations(range(n),2));terminal=dict(n=n,U=[[0,7]],D=[list(pairs[i])for i in residual],off=4)
 assert terminal==json.loads((P/'m1-terminal.json').read_text())
 (T/'m1-terminal.json').write_text(json.dumps(terminal))
 outputs={'grouped.txt':''.join(ledger)}
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  text=subprocess.check_output(['node',src,'m1-terminal.json'],cwd=T,text=True);r=json.loads(text)
  assert r['closed']==10 and r['opens']==[]
  outputs[dst]=text
 for name,text in outputs.items():
  if freeze:(P/name).write_text(text)
  else:assert (P/name).read_text()==text
print('PASS h15 mD1:2 diameter types;1677 full hull-d masks;1390 grouped visits;one terminal mask closed in all10 chambers;both unbudgeted terminal orders complete.')

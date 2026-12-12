from pathlib import Path
import tempfile,subprocess,json,shutil,itertools,os
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent; assert n==13
assert solve(1)==[((0,4),),((0,5),),((0,6),)]
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'1'],text=True))
assert J==json.loads((P/'independent.json').read_text())==[{'U':[[0,4]],'off':6,'count':353},{'U':[[0,5]],'off':6,'count':707},{'U':[[0,6]],'off':6,'count':1122}]
with tempfile.TemporaryDirectory(prefix='n19-h13-balanced-') as t:
 T=Path(t); (T/'terminals').mkdir()
 for f in ['rank-masks.cjs','rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 masks=fullmasks([(0,6)],14);assert len(masks)==1122
 text=subprocess.check_output(['node','--max-old-space-size=512','rank-masks.cjs','m1-u2'],cwd=T,input=json.dumps(dict(n=n,U=[[0,6]],D=masks)),text=True)
 assert text==(P/'grouped.txt').read_text()=='m1-u2 1122 chambers 10 group visits 5144 unresolved 900\n'
 rows=json.loads((T/'m1-u2.open').read_text());assert len(rows)==900
 D=sorted({tuple(sorted(r['D']))for r in rows});assert len(D)==219
 pairs=list(itertools.combinations(range(n),2));inputs=[]
 for j,inds in enumerate(D):
  name=f'terminals/step6-mask{j}.json';data=dict(n=n,U=[[0,6]],D=[list(pairs[i])for i in inds],off=6);inputs.append((name,data));(T/name).write_text(json.dumps(data))
 assert json.dumps(inputs,separators=(',',':'))+'\n'==(P/'terminal-inputs.json').read_text()
 names=sorted(a for a,b in inputs)
 def run(src,names,budget,receipt):
  text=subprocess.check_output(['node','--max-old-space-size=512',src,*names],cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)
  assert text==(P/receipt).read_text();R=[json.loads(s)for s in text.splitlines()];assert len(R)==len(names)
  for r,name in zip(R,names):assert r['path']==name and r['U']==[[0,6]] and r['off']==6 and r['closed']+len(r['opens'])==10
  return R
 R=run('rank-terminal.cjs',names,2000,'terminal-2000.txt');assert sum(r['nodes']for r in R)==460644
 unresolved=[r['path']for r in R if r['opens']];assert len(unresolved)==29 and sum(len(r['opens'])for r in R)==98
 for src,out in [('rank-terminal.cjs','balanced-20000.txt'),('rank-terminal-alternate.cjs','balanced-reverse-20000.txt')]:
  Q=run(src,unresolved,20000,out);assert sum(r['nodes']for r in Q)==583733
  assert {r['path']: [z['c']for z in r['opens']] for r in Q if r['opens']}=={'terminals/step6-mask127.json':[2,6,7,8,9],'terminals/step6-mask72.json':[2]}
 A=dict(inputs);r=A['terminals/step6-mask127.json'];C=[1,6,12,5,11,4,10,3,9,2,8];edges={tuple(e)for e in r['D']}
 assert len(C)==len(set(C))==11 and 0 not in C and all(tuple(sorted((a,b)))in edges for a,b in zip(C,C[1:]+C[:1]))
 # Published population-free C11 regularity plus n19 circle cap9 excludes mask127 analytically.
 r=A['terminals/step6-mask72.json'];assert r==json.loads((P/'remaining-template.json').read_text())
 assert len(r['D'])==14
 C=[0,5,11,4,10,3,9,2,8];cycle={tuple(sorted(e))for e in zip(C,C[1:]+C[:1])};leaves={(0,7),(5,12),(1,8)}
 assert {tuple(e)for e in r['D']if 6 not in e}==cycle|leaves
print('PASS balanced h13 uniqueD:1122 masks;219 terminal masks;29 deeper cases;2 computational residuals,127 has certified C11;only exact template72 remains. Not a full closure.')

from pathlib import Path
import json,subprocess,tempfile,os,itertools
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent;assert n==13
U=solve(2)[21];assert U==((0,5),(2,7));M=fullmasks(U,14);assert len(M)==13693
W=json.loads((P/'cases.json').read_text());assert len(W)==15
E=lambda d:tuple(sorted(map(tuple,d)))
wm={E(w['data']['D']):w for w in W};assert len(wm)==15
for w in W:
 assert E(M[w['raw_index']])==E(w['data']['D']) and w['data']['U']==list(map(list,U))
 X=set(w['cover']);cy=w['cycle'];assert len(X)==2 and all(len(X&set(e))==1 for e in U)
 assert len(cy)==len(set(cy))==9 and not X&set(cy)
 assert all(tuple(sorted((a,b)))in E(w['data']['D'])for a,b in zip(cy,cy[1:]+cy[:1]))
old=json.loads((P/'grouped.json').read_text());pairs=list(itertools.combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h13-u21-')as td:
 T=Path(td);text=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),'u21'],cwd=T,input=json.dumps(dict(n=n,U=U,D=M)),text=True)
 R=json.loads((T/'u21.open').read_text());assert R==old['residual'] and text==old['out'];print(text,end='')
 masks=sorted({tuple(sorted(r['D']))for r in R});assert len(masks)==31
 used=set();inputs=[]
 for j,inds in enumerate(masks):
  d=[pairs[k]for k in inds];key=E(d)
  if key in wm:used.add(key);continue
  f=T/f'mask{j}.json';f.write_text(json.dumps(dict(n=n,U=U,D=d,off=6)));inputs.append(f)
 assert used==set(wm) and len(inputs)==16
 for engine in ['rank-circle.cjs','rank-circle-reverse.cjs']:
  visits=0
  for f in inputs:
   r=json.loads(subprocess.check_output(['node',str(P/engine),str(f)],cwd=T,env=dict(os.environ,BUDGET='200'),text=True))
   assert r['closed']==10 and r['opens']==[];visits+=r['nodes']
  print('PASS',engine,'16 masks 160 chambers',visits,'visits zero cutoffs')
print('PASS full U21:13693 raw masks ->31 terminals,15 analytic C9-cover and16 exact rank closed; whole specified type excluded.')

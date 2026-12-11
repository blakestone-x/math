"""Exact balanced-star census and C9/rank partition."""
from pathlib import Path
from tempfile import TemporaryDirectory
from itertools import combinations, product
from hashlib import sha256
import concurrent.futures, json, os, subprocess, sys
from generate import n,solve,fullmasks,profilecaps,edge
P=Path(__file__).resolve().parent
rows=solve(2); assert n==13 and len(rows)==31
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (-1,1))
def separated(U):
 A={x for e in U for x in e}
 return len(A)==4 and all((a+1)%13 not in A for a in A)
assert [i for i,U in enumerate(rows) if len(set(sum(U,())))==3]==[0,1,2,3,4,14,15,16,25]
U=rows[25]; assert U==((0,6),(0,7))
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True))
assert J==json.loads((P/'independent.json').read_text())
assert J[-1]==dict(U=[list(e) for e in U],off=7,count=642)
M=fullmasks(U,13); assert len(M)==642
raw={tuple(x):k for k,x in enumerate(M)}; assert len(raw)==642
pairs=list(combinations(range(n),2))
base=(P/'rank-center.cjs').read_text()
rank=(P/'rank-force-low.cjs').read_text()
patch=[('function circle(L,H){','let centerChanged=false;function circle(L,H){centerChanged=false;'),
       ('if(L[k]>r||H[k]<r)return true;}centers.push(a);',
        'if(L[k]>r||H[k]<r)return true;if(L[k]!=r||H[k]!=r){L[k]=H[k]=r;centerChanged=true;}}centers.push(a);'),
       ('if(!z&&!changes)break;', 'if(!z&&!changes&&!centerChanged)break;'),
       ('H[i]-L[i]==H[k]-L[k]&&L[i]>L[k]','H[i]-L[i]==H[k]-L[k]&&L[i]<L[k]')]
for old,new in patch:
 assert base.count(old)==1
 base=base.replace(old,new)
assert base==rank
needle='for(let r=L[k];r<=H[k];r++)'
assert rank.count(needle)==1
with TemporaryDirectory(prefix='h13-balanced-star-') as td:
 T=Path(td)
 out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),'u25'],cwd=T,input=json.dumps(dict(n=n,U=U,D=M)),text=True)
 assert out=='u25 642 chambers 10 group visits 4276 unresolved 925\n'
 R=json.loads((T/'u25.open').read_text()); assert len(R)==925
 masks=sorted({tuple(sorted(r['D'])) for r in R}); assert len(masks)==239
 paths=[];ls=[]
 for j,inds in enumerate(masks):
  d=tuple(pairs[k] for k in inds); assert d in raw
  D=set(d); hit=False
  for X in ((0,), (6,7)):
   for V in combinations(sorted(set(range(13))-set(X)),9):
    if all(edge(a,V[(i+4)%9]) in D for i,a in enumerate(V)):
     cyc=[V[(4*i)%9] for i in range(9)]
     assert not set(X).intersection(cyc) and all(set(X).intersection(e) for e in U)
     ls.append([j,raw[d],X,cyc]); hit=True; break
   if hit:break
  if hit:continue
  f=T/f'u25-mask{j}.json'; f.write_text(json.dumps(dict(n=n,U=U,D=d,off=7))); paths.append(f.name)
 assert len(ls)==22 and len(paths)==217
 print('PASS 642 masks, 4276 grouped visits, 925 rows, 239 terminals: 22 C9 and 217 rank',flush=True)
 def runner(order):
  r=T/(order+'.cjs')
  r.write_text(rank if order=='forward' else rank.replace(needle,'for(let r=H[k];r>=L[k];r--)'))
  out=subprocess.check_output(['node','--max-old-space-size=512',str(r),*paths],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)
  ans=[json.loads(s) for s in out.splitlines()]
  assert [q['path'] for q in ans]==paths
  assert all(q['closed']==10 and not q['opens'] and q['off']==7 and q['U']==list(map(list,U)) for q in ans)
  return order,sum(q['nodes'] for q in ans)
 with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
  for order,visits in pool.map(runner,['forward','reverse']): print('PASS',order,'2170 chambers',visits,'visits zero cutoffs',flush=True)
print('PASS final balanced star; all nine sharing-endpoint types with batch 1054')

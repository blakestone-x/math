"""Independent census and exact replay of the six contact span-four matchings."""
from pathlib import Path
from tempfile import TemporaryDirectory
from itertools import combinations
import concurrent.futures, json, os, subprocess
from generate import n,solve,fullmasks,edge
P=Path(__file__).resolve().parent
U=solve(2); assert n==13 and len(U)==31
def adj(u):
 a=set(sum(u,()))
 return sum((x+1)%n in a for x in a)
def canon(u):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in u)) for a in range(n) for s in (-1,1))
idx=[i for i,u in enumerate(U) if len(set(sum(u,())))==4 and adj(u) and min(min((b-a)%n,(a-b)%n) for a,b in u)==4]
assert idx==[5,6,7,8,9,10]
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True))
assert J==json.loads((P/'independent.json').read_text()) and len(J)==6
count={canon(r['U']):(r['count'],r['adj']) for r in J}
census=[(6508,1230,2,1),(8483,2370,2,1),(11774,5850,33,17),(11765,3716,10,5),(9938,2930,0,0),(4576,346,0,0)]
pairs=list(combinations(range(n),2))
base=(P/'rank-center.cjs').read_text();z='for(let r=L[k];r<=H[k];r++)';assert base.count(z)==1
with TemporaryDirectory(prefix='h13-contact4-') as td:
 T=Path(td)
 (T/'forward.cjs').write_text(base)
 (T/'reverse.cjs').write_text(base.replace(z,'for(let r=H[k];r>=L[k];r--)'))
 paths=[];off={}
 for i,(m,v,r,t) in zip(idx,census):
  u=U[i]; a=adj(u);assert a in (1,2) and (i==5)==(a==2) and count[canon(u)]==(m,a)
  o=6+a;D=fullmasks(u,20-o);assert len(D)==m
  name=f'u{i}'
  out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=u,D=D)),text=True)
  assert out==f'{name} {m} chambers 10 group visits {v} unresolved {r}\n'
  R=json.loads((T/(name+'.open')).read_text());assert len(R)==r
  masks=sorted({tuple(sorted(x['D'])) for x in R});assert len(masks)==t
  print(out.strip(),f'-> {t} terminals',flush=True)
  for j,inds in enumerate(masks):
   f=T/f'{name}-mask{j}.json';f.write_text(json.dumps(dict(n=n,U=u,D=[pairs[k] for k in inds],off=o)))
   paths.append(f.name);off[f.name]=o
 assert len(paths)==24
 # The Node engine's pair table may be shared because every input has the same hull size.
 def runner(order):
  out=subprocess.check_output(['node','--max-old-space-size=512',str(T/(order+'.cjs')),*paths],cwd=T,env=dict(os.environ,BUDGET='2000'),text=True)
  A=[json.loads(s) for s in out.splitlines()]
  assert [r['path'] for r in A]==paths
  assert all(r['closed']==10 and not r['opens'] and r['off']==off[r['path']] for r in A)
  return order,sum(r['nodes'] for r in A)
 with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
  for order,visits in pool.map(runner,['forward','reverse']):
   print('PASS',order,'240 chambers',visits,'visits zero cutoffs',flush=True)
print('PASS six adjacent-endpoint minimum-span-four matching types')

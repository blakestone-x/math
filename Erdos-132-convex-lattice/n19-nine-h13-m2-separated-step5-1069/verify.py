from pathlib import Path
from tempfile import TemporaryDirectory
from itertools import combinations
import concurrent.futures, json, os, subprocess
from generate import solve, fullmasks, profilecaps, n, edge
P=Path(__file__).resolve().parent
types=solve(2); assert n==13 and len(types)==31
def span(e):
 a,b=e; return min((b-a)%n,(a-b)%n)
def separated(U):
 S={a for e in U for a in e}
 return len(S)==4 and all((a+1)%n not in S for a in S)
assert [i for i,U in enumerate(types) if separated(U) and min(map(span,U))==5]==[21,22,23,24]
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (-1,1))
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True))
assert J==json.loads((P/'independent.json').read_text())
C={canon(r['U']):(r['count'],r['off']) for r in J}
assert len(C)==4 and sum(r['count'] for r in J)==72174
pairs=list(combinations(range(n),2))
E=lambda d:tuple(sorted(map(tuple,d)))
cases=json.loads((P/'cases.json').read_text())
assert len(cases)==49
base=(P/'rank-center.cjs').read_text()
needle='for(let r=L[k];r<=H[k];r++)'
assert base.count(needle)==1
targets={22:(((0,5),(2,8)),20242,30438,338,128,20),23:(((0,5),(2,9)),20884,28714,309,114,14),24:(((0,5),(2,10)),17355,17436,36,20,0)}
with TemporaryDirectory(prefix='h13-minspan5-') as td:
 T=Path(td); (T/'forward.cjs').write_text(base)
 (T/'reverse.cjs').write_text(base.replace(needle,'for(let r=H[k];r>=L[k];r--)'))
 for i,(U,total,ns,nrows,nm,na) in targets.items():
  assert types[i]==U and profilecaps(U)==6 and C[canon(U)]==(total,6)
  M=fullmasks(U,14); assert len(M)==total
  w=[r for r in cases if r['data']['U']==list(map(list,U))]
  lookup={}
  for r in w:
   d=r['data']; k=E(d['D']); X=set(r['cover']); cy=r['cycle']
   assert 0<=r['raw_index']<total and k==E(M[r['raw_index']])
   assert d['off']==6 and d['n']==13 and k not in lookup
   assert len(X)==2 and all(len(X&set(e))==1 for e in U)
   assert len(cy)==len(set(cy))==9 and not X.intersection(cy)
   assert all(tuple(sorted((a,b))) in k for a,b in zip(cy,cy[1:]+cy[:1]))
   lookup[k]=r
  assert len(lookup)==na
  name=f'u{i}'
  out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U,D=M)),text=True)
  rows=json.loads((T/(name+'.open')).read_text())
  assert out==f'{name} {total} chambers 10 group visits {ns} unresolved {len(rows)}\n'
  assert len(rows)==nrows
  masks=sorted({tuple(sorted(r['D'])) for r in rows})
  assert len(masks)==nm
  paths=[]; used=set()
  for j,inds in enumerate(masks):
   d=[pairs[k] for k in inds]; key=E(d)
   if key in lookup:
    used.add(key)
    assert lookup[key]['path']==f'terminals/u{i}-mask{j}.json'
    continue
   f=T/f'{name}-mask{j}.json'
   f.write_text(json.dumps(dict(n=n,U=U,D=d,off=6))); paths.append(f.name)
  assert used==set(lookup) and len(paths)==nm-na
  print(out.strip(),f'-> {nm} terminals: {na} analytic, {len(paths)} rank',flush=True)
  def replay(order):
   txt=subprocess.check_output(['node','--max-old-space-size=512',str(T/(order+'.cjs')),*paths],
                               cwd=T,env=dict(os.environ,BUDGET='2000'),text=True)
   R=[json.loads(s) for s in txt.splitlines()]
   assert [r['path'] for r in R]==paths
   assert all(r['closed']==10 and r['opens']==[] and r['U']==list(map(list,U)) and r['off']==6 for r in R)
   return order,len(R)*10,sum(r['nodes'] for r in R)
  with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
   for order,cs,nodes in pool.map(replay,['forward','reverse']):
    print('PASS',name,order,cs,'chambers',nodes,'visits',flush=True)
print('PASS all three remaining minimum-span-five separated types')

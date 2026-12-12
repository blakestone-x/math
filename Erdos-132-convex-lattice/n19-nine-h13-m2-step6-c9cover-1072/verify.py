"""Exact step-six census and two independent C9 witness enumerators."""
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
assert [i for i,U in enumerate(rows) if separated(U) and min(min(b-a,n-b+a) for a,b in U)==6]==[28,29,30]
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'2'],text=True))
assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):(r['count'],r['off']) for r in J}
assert len(counts)==3 and sum(r['count'] for r in J)==73803
allpairs=list(combinations(range(n),2))
def stars(U,D):
 for X in product(*U):
  for V in combinations(sorted(set(range(13))-set(X)),9):
   if all(edge(a,V[(j+4)%9]) in D for j,a in enumerate(V)):
    return list(X),[V[(4*j)%9] for j in range(9)]
def dfs(U,D):
 for X in product(*U):
  V=set(range(13))-set(X); adj={v:set() for v in V}
  for a,b in D:
   if a in V and b in V: adj[a].add(b); adj[b].add(a)
  def go(path):
   a=path[0]
   if len(path)==9:return path if a in adj[path[-1]] else None
   for b in sorted(adj[path[-1]]):
    if b>a and b not in path:
     p=go(path+[b])
     if p:return p
  for a in sorted(V):
   p=go([a])
   if p:return list(X),p
ledger=[]
full='--full' in sys.argv
source=(P/'rank-center.cjs').read_text() if full else ''
force=(P/'rank-force.cjs').read_text() if full else ''
if full:
 patch=[('function circle(L,H){','let centerChanged=false;function circle(L,H){centerChanged=false;'),
        ('if(L[k]>r||H[k]<r)return true;}centers.push(a);',
         'if(L[k]>r||H[k]<r)return true;if(L[k]!=r||H[k]!=r){L[k]=H[k]=r;centerChanged=true;}}centers.push(a);'),
        ('if(!z&&!changes)break;', 'if(!z&&!changes&&!centerChanged)break;')]
 candidate=source
 for old,new in patch:
  assert candidate.count(old)==1
  candidate=candidate.replace(old,new)
 assert candidate==force
with TemporaryDirectory(prefix='h13-step6-c9-') as td:
 T=Path(td)
 if full:
  needle='for(let r=L[k];r<=H[k];r++)'
  for kind,text in [('center',source),('force',force)]:
   assert text.count(needle)==1
   (T/(kind+'-forward.cjs')).write_text(text)
   (T/(kind+'-reverse.cjs')).write_text(text.replace(needle,'for(let r=H[k];r>=L[k];r--)'))
 for i,N,vis,ng,nm,nw in [(28,19268,59336,5860,2053,328),(29,24359,49566,2827,938,188),(30,30176,63216,3966,1359,237)]:
  U=rows[i]; assert profilecaps(U)==6 and counts[canon(U)]==(N,6)
  M=fullmasks(U,14); assert len(M)==N
  raw={tuple(x):k for k,x in enumerate(M)}; assert len(raw)==N
  name=f'u{i}'
  out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),name],cwd=T,input=json.dumps(dict(n=n,U=U,D=M)),text=True)
  assert out==f'{name} {N} chambers 10 group visits {vis} unresolved {ng}\n'
  R=json.loads((T/(name+'.open')).read_text()); assert len(R)==ng
  masks=sorted({tuple(sorted(r['D'])) for r in R}); assert len(masks)==nm
  subtotal=0; paths=[]
  for j,inds in enumerate(masks):
   d=tuple(allpairs[k] for k in inds); assert d in raw
   D=set(d); a=stars(U,D); b=dfs(U,D); assert bool(a)==bool(b)
   if not a:
    if full:
     f=T/f'{name}-mask{j}.json'
     f.write_text(json.dumps(dict(n=n,U=U,D=d,off=6))); paths.append(f.name)
    continue
   X,cy=a
   assert len(set(X))==2 and all(set(X).intersection(e) for e in U)
   assert len(set(cy))==9 and not set(X).intersection(cy)
   assert all(edge(u,v) in D for u,v in zip(cy,cy[1:]+cy[:1]))
   ledger.append([i,raw[d],U,d,X,cy]); subtotal+=1
  assert subtotal==nw
  print(f'PASS {name}: {N} masks / {vis} grouped visits / {ng} rows / {nm} terminals / {nw} exact C9',flush=True)
  if full:
   assert len(paths)==nm-nw
   expected={28:14,29:18,30:16}[i]
   def runner(order):
    def run(kind,budget,paths):
     if not paths:return []
     out=subprocess.check_output(['node','--max-old-space-size=512',str(T/(kind+'-'+order+'.cjs')),*paths],
          cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)
     J=[json.loads(s) for s in out.splitlines()]
     assert [r['path'] for r in J]==paths and all(r['U']==list(map(list,U)) and r['off']==6 and r['closed']+len(r['opens'])==10 for r in J)
     return J
    A=run('center',2000,paths)
    open_paths=[r['path'] for r in A if r['opens']]
    assert len(open_paths)==expected
    B=run('force',20000,open_paths)
    assert all(r['closed']==10 and not r['opens'] for r in B)
    return order,len(A),len(B),sum(r['nodes'] for r in A),sum(r['nodes'] for r in B)
   with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for order,nec,ne2,v1,v2 in pool.map(runner,['forward','reverse']):
     print(f'PASS {name} {order}: {nec} center inputs {v1} visits, {ne2} force inputs {v2} visits, zero final cutoffs',flush=True)
assert len(ledger)==753 and len({(i,j) for i,j,*_ in ledger})==753
canonical=json.dumps(ledger,separators=(',',':')).encode()
print('PASS 753 individual exclusions; exact witness ledger SHA-256:',sha256(canonical).hexdigest())
if full: print('PASS all three remaining separated types; all ten with batches 1055, 1068, 1069')
if '--print-ledger' in sys.argv: print(canonical.decode())

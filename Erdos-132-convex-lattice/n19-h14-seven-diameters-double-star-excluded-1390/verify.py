"""Exact nineteen-point grouped and terminal replays for this scope."""
from pathlib import Path
from tempfile import TemporaryDirectory
from itertools import combinations, product
from hashlib import sha256
import json, os, subprocess, sys
from generate import n,solve,fullmasks,edge
from contact import cap
from spoke_cap import constraints as spoke_constraints, simultaneous
P=Path(__file__).resolve().parent
rows=solve(7); assert n==14 and len(rows)==18969
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (-1,1))
def adj(U):
 A=set(sum(U,()))
 return sum((a+1)%n in A for a in A)
group='h14-m7-eight-bistar'
def shape(U):
 return sorted(sum(U,()).count(x) for x in set(sum(U,())))==[1]*6+[4,4]
shape_indices={i for i,U in enumerate(rows) if shape(U)}
assert len(shape_indices)==26
wanted=shape_indices
if '--indices' in sys.argv:
 wanted={int(x) for x in sys.argv[sys.argv.index('--indices')+1].split(',')}
 assert wanted<=shape_indices
selected={i:min(cap(rows[i])[0],10) for i in wanted}
expected=len(selected)
J=json.loads((P/'masks.json').read_text())
counts={canon(r['U']):(r['count'],r['off']) for r in J}
assert len(counts)==26 and all(canon(rows[i]) in counts for i in selected)
def covers(U):
 return sorted(set(tuple(sorted(set(X))) for X in product(*U)),key=lambda X:(len(X),X))
allpairs=list(combinations(range(n),2))
def stars(U,D):
 for X in covers(U):
  for V in combinations(sorted(set(range(n))-set(X)),9):
   if all(edge(a,V[(j+4)%9]) in D for j,a in enumerate(V)):
    return list(X),[V[(4*j)%9] for j in range(9)]
def dfs(U,D):
 for X in covers(U):
  V=set(range(n))-set(X); adj={v:set() for v in V}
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
if '--range' in sys.argv:
 at=sys.argv.index('--range')
 lo,hi=map(int,sys.argv[at+1:at+3])
 selected={i:o for i,o in selected.items() if lo<=counts[canon(rows[i])][0]<hi}
 expected=len(selected)
full='--analytic-only' not in sys.argv
source=(P/'rank-center.cjs').read_text() if full else ''
force=(P/'rank-force.cjs').read_text() if full else ''
if full:
 patch=[('function circle(L,H){','let centerChanged=false;function circle(L,H){centerChanged=false;'),
        ('if(L[k]>r||H[k]<r)return true;}centers.push(a);',
         'if(L[k]>r||H[k]<r)return true;if(L[k]!=r||H[k]!=r){L[k]=H[k]=r;centerChanged=true;}}centers.push(a);'),
        ('if(!z&&!changes)break;', 'if(!z&&!changes&&!centerChanged)break;'),
        ('H[i]-L[i]==H[k]-L[k]&&L[i]>L[k]','H[i]-L[i]==H[k]-L[k]&&L[i]<L[k]')]
 candidate=source
 for old,new in patch:
  assert candidate.count(old)==1
  candidate=candidate.replace(old,new)
 assert candidate==force
with TemporaryDirectory(prefix='h14-15-refined-') as td:
 T=Path(td)
 if full:
  needle='for(let r=L[k];r<=H[k];r++)'
  for kind,text in [('center',source),('force',force)]:
   assert text.count(needle)==1
   (T/(kind+'-forward.cjs')).write_text(text)
   (T/(kind+'-reverse.cjs')).write_text(text.replace(needle,'for(let r=H[k];r>=L[k];r--)'))
 for i,off in selected.items():
  U=rows[i]; N,o=counts[canon(U)];assert o==off
  M=fullmasks(U,20-off); assert len(M)==N
  raw={tuple(x):k for k,x in enumerate(M)}; assert len(raw)==N
  name=f'u{i}'
  if not M:
   print(f"PASS {name}: zero masks (before grouped propagation)",flush=True)
   continue
  old,profiles=spoke_constraints(U)
  assert old==off
  joint=min(off,simultaneous(U,profiles))
  M=[D for D in M if len(D)+joint>=20]
  print(f'ANALYTIC {name}: {N-len(M)} masked by spoke caps; {len(M)} retained; cap {off}->{joint}',flush=True)
  R=[];vis=0;ng=0
  for chunk,start in enumerate(range(0,len(M),20000)):
   part=M[start:start+20000];tag=f'{name}-{chunk}'
   out=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),tag],cwd=T,input=json.dumps(dict(n=n,U=U,D=part)),text=True)
   op=out.split();assert op[:6]==[tag,str(len(part)),'chambers','10','group','visits'] and op[7]=='unresolved'
   v,nr=int(op[6]),int(op[8]); sub=json.loads((T/(tag+'.open')).read_text());assert len(sub)==nr
   (T/(tag+".open")).unlink(); R.extend(sub);vis+=v;ng+=nr
  masks=sorted({tuple(sorted(r['D'])) for r in R}); nm=len(masks)
  subtotal=0; paths=[]
  for j,inds in enumerate(masks):
   d=tuple(allpairs[k] for k in inds); assert d in raw
   D=set(d); a=stars(U,D); b=dfs(U,D); assert bool(a)==bool(b)
   if not a:
    if full:
     paths.append((f'{name}-mask{j}.json',d))
    continue
   X,cy=a
   assert 1<=len(set(X))<=5 and all(set(X).intersection(e) for e in U)
   assert len(set(cy))==9 and not set(X).intersection(cy)
   assert all(edge(u,v) in D for u,v in zip(cy,cy[1:]+cy[:1]))
   ledger.append([i,raw[d],U,d,X,cy]); subtotal+=1
  nw=subtotal
  print(f'PASS {name}: {N} masks / {vis} grouped visits / {ng} rows / {nm} terminals / {nw} exact C9',flush=True)
  if full:
   assert len(paths)==nm-nw
   def runner(order):
    account=sha256(json.dumps([n,U,off,paths,sha256(force.encode()).hexdigest(),order,512,2000,100000],separators=(',',':')).encode()).hexdigest()
    cache=P/'terminal-cache'/account
    cache.mkdir(parents=True,exist_ok=True)
    def run(kind,budget,paths):
     if not paths:return []
     out=subprocess.check_output(['node','--max-old-space-size=512',str(T/(kind+'-'+order+'.cjs')),*paths],
          cwd=T,env=dict(os.environ,BUDGET=str(budget)),text=True)
     J=[json.loads(s) for s in out.splitlines()]
     assert [r['path'] for r in J]==paths and all(r['U']==list(map(list,U)) and r['off']==off and r['closed']+len(r['opens'])==10 for r in J)
     return J
    nec=ne2=v1=v2=0
    for start in range(0,len(paths),512):
     part=paths[start:start+512]
     names=[f for f,_ in part]
     piece=cache/f'{start:06d}.json'
     if piece.exists():
      ca,cb,cv,cw=json.loads(piece.read_text())
      assert ca==len(part) and 0<=cb<=ca and cv>=0 and cw>=0
      nec+=ca;ne2+=cb;v1+=cv;v2+=cw
      continue
     for f,d in part:(T/f).write_text(json.dumps(dict(n=n,U=U,D=d,off=off)))
     A=run('force',2000,names)
     B=run('force',100000,[r['path'] for r in A if r['opens']])
     assert all(r['closed']==10 and not r['opens'] for r in B)
     ca,cb,cv,cw=len(A),len(B),sum(r['nodes'] for r in A),sum(r['nodes'] for r in B)
     nec+=ca;ne2+=cb;v1+=cv;v2+=cw
     tmp=piece.with_name(piece.name+f'.tmp-{os.getpid()}')
     tmp.write_text(json.dumps([ca,cb,cv,cw]))
     tmp.replace(piece)
     print(f'CHECKPOINT {name} {start+len(part)}/{len(paths)} terminals',flush=True)
     for f in names:(T/f).unlink()
    return order,nec,ne2,v1,v2
   order,nec,ne2,v1,v2=runner('reverse' if '--reverse' in sys.argv else 'forward')
   print(f'PASS {name} {order}: {nec} first inputs {v1} visits, {ne2} retry inputs {v2} visits, zero final cutoffs',flush=True)
assert len({(i,j) for i,j,*_ in ledger})==len(ledger)
canonical=json.dumps(ledger,separators=(',',':')).encode()
print(f'PASS {len(ledger)} individual exclusions; exact witness ledger SHA-256:',sha256(canonical).hexdigest())
if full: print(f'PASS all {expected} diameter types in {group}')
if '--print-ledger' in sys.argv: print(canonical.decode())

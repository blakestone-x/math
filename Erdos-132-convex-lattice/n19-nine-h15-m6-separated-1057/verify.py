from pathlib import Path
from itertools import combinations,islice,permutations
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15
import base64,gzip,hashlib
H=json.loads((P/'compressed-ledgers.json').read_text())
def ledger(f):
 r=H[f]
 b=b''.join((P/p).read_bytes().strip() for p in r['parts'])
 x=gzip.decompress(base64.b64decode(b,validate=True))
 assert hashlib.sha256(x).hexdigest()==r['sha256']
 return x.decode('utf-8')


def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
from collections import Counter
def selected(u):
 A={v for e in u for v in e}
 return all((v+1)%n not in A for v in A)
def cap(u):
 d=Counter(v for e in u for v in e);assert max(d.values())<=2
 return 4+min(4,sum(x>=2 for x in d.values()))
def cross(e,f):
 a,b=sorted(e);c,d=sorted(f)
 return ((a<c<b)!=(a<d<b)) and ((c<a<d)!=(c<b<d))
E=[e for e in combinations(range(n),2)if min(e[1]-e[0],n-e[1]+e[0])>=6]
assert len(E)==30
shapes=set();raw=0
for u in combinations(E,6):
 if not selected(u):continue
 if any(not(set(e)&set(f))and not cross(e,f)for e,f in combinations(u,2)):continue
 raw+=1;shapes.add(canon(u))
assert raw==105 and len(shapes)==4
U=solve(6);assert len(U)==6983
ids=[i for i,u in enumerate(U)if selected(u)]
assert len(ids)==4 and {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'6'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert set(counts)==shapes and all(r['off']==cap(r['U']) for r in J)
recorded=json.loads(ledger('grouped.json'));assert len(recorded)==4
rows=[];residual=[];pairs=list(combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h15m6sep-')as tmp:
 T=Path(tmp)
 for f in ['rank-terminal.cjs','rank-terminal-alternate.cjs']:shutil.copy2(P/f,T/f)
 shutil.copy2(P/'rank-masks.cjs',T/'rank.cjs')
 for i in ids:
  it=iterfullmasks(U[i],20-cap(U[i]));seen=0;j=0
  while True:
   block=list(islice(it,20000))
   if not block:break
   name=f'u{i}-s{j}.json';out=subprocess.check_output(['node','rank.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=U[i],D=block)),text=True)
   res=json.loads((T/(name+'.open')).read_text());(T/(name+'.open')).unlink();seen+=len(block)
   row=dict(index=i,shard=j,U=[list(e)for e in U[i]],off=cap(U[i]),masks=len(block),out=out,residual=res);assert row==recorded[len(rows)];rows.append(row)
   if res:residual.append(row)
   j+=1
  assert seen==counts[canon(U[i])]
 assert len(rows)==4 and sum(r['masks']for r in rows)==1688
 terminal=[]
 for i in ids:
  rr=[r for r in rows if r['index']==i]
  for j,D in enumerate(sorted({tuple(q['D'])for r in rr for q in r['residual']})):
   terminal.append([f'u{i}-t{j}.json',dict(n=n,U=rr[0]['U'],D=[list(pairs[k])for k in D],off=cap(rr[0]['U']))])
 assert sum(len(r['residual'])for r in rows)==1040 and len(terminal)==567
 assert terminal==json.loads(ledger('terminal-inputs.json'))
 for name,d in terminal:(T/name).write_text(json.dumps(d))
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node',src,*[name for name,d in terminal]],cwd=T,text=True);results=[json.loads(x)for x in out.splitlines()]
  assert len(results)==567 and all(r['closed']==10 and r['opens']==[]for r in results)
  assert sum(r['nodes']for r in results)==1241993
  assert out==ledger(dst)
print('PASS n19 h15 six-diameter separated-active:30eligible chords;105labeled graphs;4types;1688full masks;4chunks;3006groupvisits;1040residual rows;567terminals;all5670chambers closed1241993visits both unbudgeted orders.')

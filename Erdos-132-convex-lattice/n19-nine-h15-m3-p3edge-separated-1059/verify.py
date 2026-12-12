from pathlib import Path
from itertools import combinations,islice,permutations
import json,tempfile,subprocess,shutil
from streamgen import solve,iterfullmasks,edge,n
P=Path(__file__).resolve().parent;assert n==15

def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
from collections import Counter
def selected(u):
 A={v for e in u for v in e}
 return all((v+1)%n not in A for v in A) and sorted(Counter(v for e in u for v in e).values())==[1,1,1,1,2]
def cap(u):
 d=Counter(v for e in u for v in e);assert max(d.values())<=2
 return 4+min(4,sum(x>=2 for x in d.values()))
def cross(e,f):
 a,b=sorted(e);c,d=sorted(f)
 return ((a<c<b)!=(a<d<b)) and ((c<a<d)!=(c<b<d))
E=[e for e in combinations(range(n),2)if min(e[1]-e[0],n-e[1]+e[0])>=6]
assert len(E)==30
shapes=set();raw=0
for u in combinations(E,3):
 if not selected(u):continue
 if any(not(set(e)&set(f))and not cross(e,f)for e,f in combinations(u,2)):continue
 raw+=1;shapes.add(canon(u))
assert raw==360 and len(shapes)==13
parts={};labeled=Counter()
for u in combinations(E,3):
 d=Counter(v for e in u for v in e)
 if any((v+1)%n in d for v in d):continue
 if any(not(set(e)&set(f))and not cross(e,f)for e,f in combinations(u,2)):continue
 k=tuple(sorted(d.values()));labeled[k]+=1;parts.setdefault(k,set()).add(canon(u))
assert {k:len(v)for k,v in parts.items()}=={(1,1,1,1,1,1):7,(1,1,2,2):4,(1,1,1,1,2):13}
assert dict(labeled)=={(1,1,1,1,1,1):140,(1,1,2,2):75,(1,1,1,1,2):360}
pins=json.loads((P/'pinned-shapes.json').read_text())
assert [(r['sector'],r['sha'])for r in pins]==[('matching_step6','391ddbd1a7c3cf6673fd9dc82a051131f0828544'),('matching_step7','2cac7cb407b873ef8e0c6d002b5ff573217b37f2'),('path','e341bc511a417b4cc8540adc7b65b1fd09ac8c72')]
M=parts[(1,1,1,1,1,1)]
expected=[{u for u in M if any(min((b-a)%n,(a-b)%n)==6 for a,b in u)},{u for u in M if all(min((b-a)%n,(a-b)%n)==7 for a,b in u)},parts[(1,1,2,2)]]
for pin,E in zip(pins,expected):assert {canon(r['U'])for r in pin['rows']}==E
U=solve(3);assert len(U)==123
assert all({canon(u)for u in U if tuple(sorted(Counter(v for e in u for v in e).values()))==k and all((v+1)%n not in {w for e in u for w in e}for v in {w for e in u for w in e})}==parts[k]for k in parts)
ids=[i for i,u in enumerate(U)if selected(u)]
assert len(ids)==13 and {canon(U[i])for i in ids}==shapes
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'3'],text=True));assert J==json.loads((P/'independent.json').read_text())
counts={canon(r['U']):r['count']for r in J};assert set(counts)==shapes and all(r['off']==cap(r['U']) for r in J)
recorded=json.loads((P/'grouped.json').read_text());assert len(recorded)==13
rows=[];residual=[];pairs=list(combinations(range(n),2))
with tempfile.TemporaryDirectory(prefix='h15m3p3edge-')as tmp:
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
 assert len(rows)==13 and sum(r['masks']for r in rows)==127336
 terminal=[]
 for i in ids:
  rr=[r for r in rows if r['index']==i]
  for j,D in enumerate(sorted({tuple(q['D'])for r in rr for q in r['residual']})):
   terminal.append([f'u{i}-t{j}.json',dict(n=n,U=rr[0]['U'],D=[list(pairs[k])for k in D],off=cap(rr[0]['U']))])
 assert sum(len(r['residual'])for r in rows)==6 and len(terminal)==3
 assert terminal==json.loads((P/'terminal-inputs.json').read_text())
 for name,d in terminal:(T/name).write_text(json.dumps(d))
 for src,dst in [('rank-terminal.cjs','terminal.txt'),('rank-terminal-alternate.cjs','alternate.txt')]:
  out=subprocess.check_output(['node',src,*[name for name,d in terminal]],cwd=T,text=True);results=[json.loads(x)for x in out.splitlines()]
  assert len(results)==3 and all(r['closed']==10 and r['opens']==[]for r in results)
  assert sum(r['nodes']for r in results)==110
  assert out==(P/dst).read_text()
print('PASS n19 h15 separated P3+edge:360labeled/13types;127336full masks;13chunks;43050groupvisits;6residual rows;3terminals;all30chambers closed110visits both unbudgeted orders. Complete separated mD3 partition7matchings+4paths+13path-edge independently checked;no triangle.')

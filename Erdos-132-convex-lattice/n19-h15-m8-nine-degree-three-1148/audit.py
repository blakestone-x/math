"""Check proof-packet census and each complete per-type receipt."""
import csv,json,subprocess,sys
from pathlib import Path
from collections import Counter
p=Path(sys.argv[1]).resolve()
sys.path.insert(0,str(p))
from generate import n,solve,edge
from contact import cap
assert n==15
m=8
R=solve(m)
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (-1,1))
part=Counter(); degrees9=Counter(); expected={}
for i,U in enumerate(R):
 active=set(sum(U,()))
 a=len(active)
 d=max(sum(x in e for e in U) for x in active)
 part[a]+=1
 if a==9: degrees9[d]+=1
 if a==9 and d==3:
  adjacent=sum((x+1)%n in active for x in active)
  expected[i]=min(cap(U)[0],8)
assert len(expected)==1486
assert len(R)==26955 and sum(degrees9.values())==2210
assert dict(degrees9)=={2:229,3:1486,4:460,5:34,6:1}
j=p/'independent.cjs'
independent=json.loads(subprocess.check_output(['node',str(j),'--types',str(m)],text=True))
assert len(independent)==len(R) and {canon(U) for U in R}=={canon(U) for U in independent}
data=json.loads((p/'masks.json').read_text())
if '--recount' in sys.argv:
 assert json.loads(subprocess.check_output(['node',str(j),str(m)],text=True))==data
C={canon(r['U']):(r['count'],r['off']) for r in data}
assert len(data)==len(C)==len(expected) and set(C)=={canon(R[i]) for i in expected}
total=Counter(); seen=set()
with (p/'receipts.csv').open(newline='') as f:
 for row in csv.reader(f):
  i,raw,g,rows,term,cy,first,v1,retry,v2=map(int,row)
  assert i in expected and i not in seen
  seen.add(i)
  assert C[canon(R[i])]==(raw,expected[i])
  assert first+cy==term and retry<=first and term<=rows
  total.update(dict(raw=raw,group=g,rows=rows,terminal=term,C9=cy,first=first,visits=v1,retries=retry,retry_visits=v2))
assert seen==expected.keys()
assert total['raw']==sum(v[0] for v in C.values())
print('PASS',n,m,len(seen),sorted(part.items()),dict(total))

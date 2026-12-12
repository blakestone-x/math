from itertools import combinations
from collections import Counter
from pathlib import Path
import json,base64,zlib
N=15
E=list(combinations(range(N),2))
def cocircle(w):
 e=dict(zip(E,w));Z=[]
 for a,b,c,d in combinations(range(N),4):
  if e[a,c]==e[b,d] and (e[a,b]==e[c,d] or e[a,d]==e[b,c]):
   H={a,b,c,d};i=0
   while i<len(Z):
    if len(H&Z[i])>=3:H|=Z.pop(i);i=0
    else:i+=1
   Z.append(H)
 return Z
records=[];terminal=0;retries=0;visits=0;leaf=0
for m in range(6,16):
 a,b=Path(f'm{m}.out').read_text().splitlines()
 k=json.loads(a[7:]);P=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
 assert k['remaining']==len(P) and (k['K'],k['J'])==(1,0)
 z=[sum(v[i] for v in k['stats'].values()) for i in (1,2,3)]
 records.append(z)
 for i,p in enumerate(P):
  r=json.loads(Path(f'retry-{m}-{i}.json').read_text())
  assert r['r']==p and len(r['chambers'])==10 and all(c for c,t in r['chambers'])
  assert r['leafCount']>=len(r['labels'])>0
  retries+=1;visits+=sum(t for c,t in r['chambers']);leaf+=r['leafCount']
  if m==15:
   u=p['U'];S={x for e in u for x in e}
   assert len(S)==len(u)==15 and set(Counter(x for e in u for x in e).values())=={2}
   reached={0}
   for _ in range(15): reached|={x for e in u for x in e if set(e)&reached}
   assert reached==S
  else:
   assert len(r['labels'])==1
   assert set(range(N)) in cocircle(r['labels'][0]),(m,i)
 print(m,*z,k['remaining'])
print("retry-count",retries)
print('All m=15 retry words belong to the already excluded C15 diameter cycle.')
print('All nine other full retry words force all 15 vertices onto one circle.')
print('Totals',*[sum(p) for p in zip(*records)],retries,visits,leaf)

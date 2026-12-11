from pathlib import Path
from itertools import combinations
import json,base64,zlib
R=Path(__file__).resolve().parent
import hashlib
P=Path(__file__).resolve().parent
M=json.loads((P/'packed.json').read_text())
raw=zlib.decompress(base64.b64decode(''.join((P/p).read_text().strip()for p in M['parts']),validate=True))
assert hashlib.sha256(raw).hexdigest()==M['sha256']
D=json.loads(raw);E=list(combinations(range(12),2));total=[0]*7;allwords=set()
for m in range(6,13):
 a,b=D['ledger'][str(m)].splitlines();d=json.loads(a[7:]);rows=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15));ret=D['retries'][str(m)]
 assert len(rows)==d['remaining']==len(ret) and d['J']==0 and d['K']==1
 ss=list(d['stats'].values());counts=[sum(s[i]for s in ss)for i in [1,2,3]]+[len(ret),0,0,0]
 for r,t in zip(rows,ret):
  assert t['r']==r and len(t['chambers'])==10 and all(c for c,v in t['chambers'])
  assert t['leafCount']>=len(t['labels'])>0
  counts[4]+=sum(v for c,v in t['chambers']);counts[5]+=len(t['labels']);counts[6]+=t['leafCount']
  for w in t['labels']:
   assert len(w)==66;allwords.add(tuple(w));e=dict(zip(E,w));Z=[]
   for a,b,c,d in combinations(range(12),4):
    if e[a,c]==e[b,d] and(e[a,b]==e[c,d]or e[a,d]==e[b,c]):
     H={a,b,c,d};i=0
     while i<len(Z):
      if len(H&Z[i])>=3:H|=Z.pop(i);i=0
      else:i+=1
     Z.append(H)
   assert set(range(12))in Z
 print(m,*counts)
 total=[a+b for a,b in zip(total,counts)]
assert total[0]==45 and total[1]==16213 and total[3]==66 and total[5]==171
print('TOTAL',*total,'distinct_words',len(allwords))
print('PASS every fully assigned hull word is cocircular; all66 terminal rows complete without cutoff.')

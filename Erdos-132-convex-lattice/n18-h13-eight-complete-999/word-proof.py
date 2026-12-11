from itertools import combinations
from pathlib import Path
import json,base64,zlib
N=13
R={m:json.loads(Path(f"retries-{m}.json").read_text()) for m in range(5,14) if Path(f"retries-{m}.json").exists()}
E=list(combinations(range(N),2))
def cocircle(w):
 assert len(w)==len(E)
 e=dict(zip(E,w));Z=[]
 for a,b,c,d in combinations(range(N),4):
  if e[a,c]==e[b,d] and (e[a,b]==e[c,d] or e[a,d]==e[b,c]):
   H={a,b,c,d};i=0
   while i<len(Z):
    if len(H&Z[i])>=3:H|=Z.pop(i);i=0
    else:i+=1
   Z.append(H)
 return set(range(N)) in Z
tot=[0]*6
for m in range(5,14):
 a,b=Path(f'm{m}.out').read_text().splitlines()
 k=json.loads(a[7:]);P=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
 assert k['remaining']==len(P) and (k['K'],k['J'])==(1,0)
 n=[sum(v[i] for v in k['stats'].values()) for i in (1,2,3)]+[len(P),0,0]
 for i,p in enumerate(P):
  r=R[m][i]
  assert r['r']==p and len(r['chambers'])==10 and all(c for c,t in r['chambers'])
  assert r['leafCount']>=len(r['labels'])>0
  n[4]+=sum(t for c,t in r['chambers']);n[5]+=len(r['labels'])
  assert all(cocircle(w) for w in r['labels']),(m,i)
 print(m,*n);tot=[i+j for i,j in zip(tot,n)]
assert tot==[9401,1723003,1060548,125,12444,179]
print('TOTAL',*tot)
print('Every terminal word forces all 13 strict hull vertices onto a single circle.')

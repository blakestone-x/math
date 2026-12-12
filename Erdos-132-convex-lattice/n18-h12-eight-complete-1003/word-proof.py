from itertools import combinations
from pathlib import Path
import json,base64,zlib
N=12
from receipts import receipts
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
 return Z
tot=[0]*6
exception={75:0,76:0,77:0};alternating=0
C9=[0,1,2,4,5,6,8,9,10]
for m in range(5,13):
 a,b=Path(f'm{m}.out').read_text().splitlines()
 k=json.loads(a[7:]);P=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
 assert k['remaining']==len(P) and (k['K'],k['J'])==(1,0)
 n=[sum(v[i] for v in k['stats'].values()) for i in (1,2,3)]+[len(P),0,0]
 R=receipts(m); assert set(R)==set(range(len(P)))
 for i,p in enumerate(P):
  r=R[i]
  assert r['r']==p and len(r['chambers'])==10 and all(c for c,t in r['chambers'])
  assert r['leafCount']>=len(r['labels'])>0
  n[4]+=sum(t for c,t in r['chambers']);n[5]+=len(r['labels'])
  for w in r['labels']:
   Z=cocircle(w)
   if set(range(N)) in Z:continue
   assert m==9 and i in exception,(m,i)
   exception[i]+=1
   e=dict(zip(E,w))
   def edge(a,b):return e[tuple(sorted((a%12,b%12)))]
   assert {p for p,v in e.items() if v==8}=={tuple(sorted((C9[j],C9[(j+4)%9]))) for j in range(9)}
   assert all(edge(a,b)==edge(a+4,b+4)==edge(2-a,2-b) for a,b in E)
   assert edge(2,3)==edge(3,4)
   if i in (75,77):
    assert set(C9) in Z
    if i==75:
     assert edge(3,9)==edge(0,4)
    else:
     assert edge(3,1)==edge(0,1)
   else:
    assert {0,2,4,6,8,10} in Z
    assert edge(0,4)==edge(1,7)
    if edge(0,2)!=edge(2,4):
     assert edge(0,2)==edge(1,3) and edge(0,7)==edge(1,5) and edge(0,9)==edge(3,7)
     alternating+=1
 print(m,*n);tot=[i+j for i,j in zip(tot,n)]
assert len(tot)==6 and exception=={75:3,76:9,77:1} and alternating==2
print('TOTAL',*tot)
print('Exactly 13 exceptional C9 words:',exception,'of which alternating hexagon projections:',alternating)

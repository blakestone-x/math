from itertools import combinations
from pathlib import Path
import json,base64,zlib
N=13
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
from collections import Counter
from fractions import Fraction
C=Counter()
T=[0]*6
for m in range(6,14):
 a,b=Path(f'm{m}.out').read_text().splitlines()
 k=json.loads(a[7:]);P=json.loads(zlib.decompress(base64.b64decode(b[8:]),-15))
 assert k['remaining']==len(P) and (k['K'],k['J'])==(1,0)
 F=Path(f'retries-{m}-pure.json')
 if not F.exists():
  print('WAIT',m);continue
 R=json.loads(F.read_text());assert len(R)==len(P)
 row=[sum(v[i]for v in k['stats'].values())for i in (1,2,3)]+[len(P),0,0]
 for i,(u,p) in enumerate(zip(R,P)):
  assert u['r']==p and len(u['chambers'])==10 and all(c for c,t in u['chambers'])
  row[4]+=sum(t for c,t in u['chambers']);row[5]+=len(u['labels'])
  C['circle']+=sum(cocircle(w)for w in u['labels'])
  C['noncircle']+=sum(not cocircle(w)for w in u['labels'])
  if any(not cocircle(w)for w in u['labels']):print('NONCIRCLE',m,i)
 print(m,*row);T=[a+b for a,b in zip(T,row)]
assert T==[654,162304,161304,73,11484,127] and C=={'circle':127,'noncircle':0}
print('TOTAL',*T,'circle',C['circle'],'noncircle',C['noncircle'])

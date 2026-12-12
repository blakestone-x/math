import json
from pathlib import Path
def canon(U):
 return min(tuple(sorted(tuple(sorted(((b+a*i)%10,(b+a*j)%10))) for i,j in U)) for a in (-1,1) for b in range(10))
def rows(R):
 d={}
 for U,*vals in R:
  k=canon(U)
  assert k not in d,k
  d[k]=vals
 return d
for ln in Path('js-masks.out').read_text().splitlines():
 m,s=ln.split(' ',1)
 js=json.loads(s)
 py=rows(json.loads(Path('one-masks-'+m+'.json').read_text()))
 j=rows(js['rows'])
 assert py==j,(m,set(py)^set(j),[(k,py[k],j[k])for k in py.keys()&j.keys() if py[k]!=j[k]][:10])
 print(m,len(j),[sum(v[i] for v in j.values()) for i in (2,3)],sum(v[3]==0 for v in j.values()))

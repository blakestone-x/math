import importlib.util
from collections import Counter
from itertools import combinations
spec=importlib.util.spec_from_file_location('inpro','pairs-input.py')
I=importlib.util.module_from_spec(spec);spec.loader.exec_module(I)
for m in range(5,9):
 hist=Counter(); old=new=vanish=0; W=[]
 for U in I.solve(m):
  vertices=sorted({v for e in U for v in e})
  if len(vertices)!=9:continue
  p={v:v for v in vertices}
  def find(a):
   while p[a]!=a:a=p[a]
   return a
  cyc=False
  for a,b in U:
   a,b=find(a),find(b)
   if a==b:cyc=True
   else:p[a]=b
  if cyc:continue
  adj={v:{b if a==v else a for a,b in U if v in (a,b)} for v in vertices}
  e={tuple(sorted((a,b))) for a,b in zip(vertices,vertices[1:]+vertices[:1])}
  raw={tuple(s) for s in I.profilecaps(U) if len(s)==2}
  B={(a,b) for a,b in raw & e if all(len(adj[c])<=2 for c in adj[a]&adj[b])}
  cap=11-min(7,len(B))
  hist[len(vertices)-m,len(B),cap]+=1
  p0,p1=I.masks(U,4),I.masks(U,cap)
  old+=p0;new+=p1;vanish+=p1==0
  W.append((U,len(B),cap,p0,p1))
 print(m,old,new,vanish,len(W), sorted(hist.items()),flush=True)
 import json
 open(f'one-masks-{m}.json','w').write(json.dumps(W)+'\n')

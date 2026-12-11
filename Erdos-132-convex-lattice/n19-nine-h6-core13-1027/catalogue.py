from itertools import combinations
from pathlib import Path
import json

def canon(P):
 images=[]
 for reflect in(False,True):
  Q=[(a+b,-b)if reflect else(a,b)for a,b in P]
  for _ in range(6):
   x,y=min(Q);images.append(tuple(sorted((a-x,b-y)for a,b in Q)));Q=[(-b,a+b)for a,b in Q]
 return min(images)
def palette(P):return sorted({(a-c)**2+(a-c)*(b-d)+(b-d)**2 for(a,b),(c,d)in combinations(P,2)})
H=[(a,b)for a in range(-2,3)for b in range(-2,3)if a*a+a*b+b*b in[0,1,3]]
E1=H+[(-2,0),(-2,2),(0,-2)];E2=H+[(-2,0),(0,2),(2,-2)]
F=[x for x in H if x not in[(-1,-1),(-2,1)]]+[(2,0),(0,2),(-2,2),(2,1)]
seven=set();six=set();total=0
for P in[E1,E2,F]:
 for B in combinations(P,13):
  total+=1;ds=palette(B);assert len(ds)in[6,7]
  (seven if len(ds)==7 else six).add(canon(B))
assert total==1225 and len(seven)==320 and six=={canon(H)}
known=json.loads(Path('known321.json').read_text());K={}
for r in known:
 assert palette(r['points'])==r['old'] and len(r['old'])==7 and min(r['old'])==1
 c=canon(r['points']);assert c not in K;K[c]=r['catalog_index']
assert len(K)==321 and seven<=K.keys()
extra=K.keys()-seven;assert len(extra)==1 and K[next(iter(extra))]==301
explicit=[(0,0),(2,-2),(1,0),(0,2),(2,-1),(1,1),(2,0),(3,-1),(2,1),(4,-2),(3,0),(2,2),(4,0)]
assert next(iter(extra))==canon(explicit)
assert palette(explicit)==[1,3,4,7,9,12,16]
print('PASS1225 lattice-parent thirteen-subsets:320 seven-distance classes and H.')
print('Known321 lattice catalogue:exactly these320 plus explicit palette16 configuration301.')
print('Nine known polygon classes: R14-minus-one; seven R15-minus-two separations; R13+center-minus-vertex.')
print('Known330 seven-distance catalogue is INCOMPLETE; no exhaustive13/7 classification is claimed.')

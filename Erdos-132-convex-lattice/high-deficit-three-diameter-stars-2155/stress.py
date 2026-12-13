"""Independent stress test of single-jump internal debit; finite diagnostics only."""
from itertools import product
total=tight=0
for sz in range(11):
 for w in product(range(3),repeat=sz):
  if w.count(2)>1: continue
  s,r=1+w.count(0)+w.count(2),1+w.count(1)+w.count(2)
  for absent in ([None] if 2 in w else range(int(s+r==2)-1,4)):
   a=b=1
   H={(a,b),(0,0),(s+1,r+1)}
   for x in w:
    a+=int(x!=1);b+=int(x!=0)
    H.add((a,b))
   missing=set()
   for j,p in enumerate(((0,1),(1,0),(s+1,r),(s,r+1))):
    (missing if absent==j else H).add(p)
   extra=0
   for x,y in product(range(s+2),range(r+2)):
    if (x,y) in H|missing: continue
    if ((x-1,y) in H or (x+1,y) in H) and ((x,y-1) in H or (x,y+1) in H):extra+=1
   assert extra<=s+r-1,(w,s,r,absent,extra)
   tight+=int(extra==s+r-1)
   total+=1
print('words+omissions',total,'tight',tight)

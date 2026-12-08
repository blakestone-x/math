from verify_six_guard_curves import B,orig,nofull
from itertools import combinations,product
from math import gcd
from collections import Counter

L=[(0,0,1),(1,0,0),(0,1,0),(1,0,1),(1,1,0),(1,1,1)]
G={(0,1):L[0],(0,2):L[3],(0,3):L[5],(1,2):L[1],(1,3):L[4],(2,3):L[2]}
def comb(a,p,b,q):return tuple(p*x+q*y for x,y in zip(a,b))
def pos(rows):
 for i in (0,1):
  a=[r for r in rows if r[i]>0];b=[r for r in rows if r[i]<0]
  S=set(r for r in rows if not r[i])
  for p in a:
   for q in b:
    d=comb(p,-q[i],q,p[i]);g=gcd(*d) or 1
    S.add(tuple(x//g for x in d))
  rows=S
 return all(r[2]>0 for r in rows)
def possible(I):
 if len(set(I))<3:return False
 rows=[(1,0,0),(0,1,0)]
 for i,j in combinations(range(4),2):
  a,b=I[i],I[j]
  if a>5 or b>5:continue
  x,y=L[a],L[b];d=G[i,j]
  rows += [comb(comb(x,1,y,1),1,d,-1),comb(comb(x,1,d,1),1,y,-1),comb(comb(y,1,d,1),1,x,-1)]
 return pos(rows)
if __name__=='__main__':
 p0={I for I,D,X,Y in orig if possible(I)}
 p1={I for I,r,s in nofull if possible(I)}
 print(len(p0),len(p1))
 print(Counter(sum(x<6 for x in I) for I in p0))
 print(Counter(sum(x<6 for x in I) for I in p1))

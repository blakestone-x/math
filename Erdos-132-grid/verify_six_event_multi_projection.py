from pathlib import Path
from collections import defaultdict,Counter
import json
from verify_six_triangle_filter import possible
from verify_six_guard_curves import orig
from itertools import combinations

def clique(edges,need):
 if need<=1:return True
 E=defaultdict(int);S=0
 for i,j in edges:
  E[i]|=1<<j;E[j]|=1<<i;S|=(1<<i)|(1<<j)
 while S.bit_count()>=need:
  x=S;i0=-1
  best=len(E)+1
  while x:
   v=x&-x;x^=v;i=v.bit_length()-1;d=(E[i]&S).bit_count()
   if d<best:best=d;i0=i
   if best<need-1:break
  i=i0;S^=1<<i
  if best>=need-1 and deeper(E,E[i]&S,need-1):return True
 return False
def deeper(E,S,k):
 if k<=0:return True
 while S.bit_count()>=k:
  v=S&-S;S^=v;i=v.bit_length()-1
  if deeper(E,S&E[i],k-1):return True
 return False
P0={i for i,(I,*_) in enumerate(orig) if possible(I)}
from functools import lru_cache
P=lru_cache(None)(possible)
EV=[];PG=[];NS=[]
for key,s in json.load(open('six_event_graphs.json')):
 EV.append(tuple(tuple(q) for q in key))
 PG.append({(i,j) for i,j in s['pair'] if i in P0 and j in P0})
 NS.append({tuple(I) for I in s['single'] if P(tuple(I))})
U=defaultdict(set)
for j in range(4):
 for k,s in json.load(open(f'six_event_pair_{j}.json')):U[tuple(k)].update(s)
O=defaultdict(set);G=defaultdict(set)
for j in range(4):
 q=json.load(open(f'isolated_six_{j}.json'))
 for k,s in q['old']:
  k=tuple(k)
  if k not in U:continue
  O[k].update(tuple(I) for I in s if P(tuple(I)))
 for k,s in q['pairs']:
  k=tuple(k)
  if k not in U:continue
  G[k].update((i,j) for i,j in s if i in P0 and j in P0)
out={}
for k,V in U.items():
 U0=set(O.get(k,()))
 G0=set(G.get(k,()))
 for i in V:U0.update(NS[i]);G0.update(PG[i])
 c0=sum(all(j<6 for j in q) for q in U0); c1=len(U0)-c0; assert c1%2==0; cap=c0+c1//2
 if clique(G0,7-cap):
  out[k]=(cap,len(G0),len(V))
assert len(U)==41809 and len(out)==4226
print('event intersection u factors',len(U),'initial cap',len(out),Counter((len(k)-1,n) for k,(n,p,v) in out.items()))
print('largest counts',sorted(out.items(),key=lambda q:-q[1][0])[:25])
with open('six_event_u_keep.json','w') as f:json.dump([list(k) for k in sorted(out)],f)

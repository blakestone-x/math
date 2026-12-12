from verify_six_event_multi_projection import EV,PG,NS,P0,P,clique
from collections import defaultdict,Counter
import json
O=defaultdict(set);G=defaultdict(set)
for j in range(4):
 q=json.load(open(f'isolated_six_{j}.json'))
 for k,s in q['old']:O[tuple(k)].update(tuple(I) for I in s if P(tuple(I)))
 for k,s in q['pairs']:G[tuple(k)].update((i,j) for i,j in s if i in P0 and j in P0)
N=[]; W=[]
for p,s in zip(PG,NS):
 n0=sum(all(a<6 for a in I) for I in s)
 n1=len(s)-n0;assert n1%2==0;N.append(n0+n1//2)
 w=1
 while clique(p,w+1):w+=1
 W.append(w)
assert max(N)<=3 and max(W)<=3
selected={};roots=set(G)|set(O)
for k in sorted(roots):
 old=O.get(k,set());pa=G.get(k,set())
 d=max(Counter(a for I in pa for a in I).values(),default=0)
 if not old and 2*d<=3:continue
 Z=[]
 for i in range(len(EV)):
  w=max(W[i],2*d)
  if w+len(old)+N[i]<7:continue
  nn=7-N[i]-len(old-NS[i])
  if clique(PG[i]|pa,nn):Z.append(i)
 if Z:selected[k]=Z
assert len(roots)==26634 and len(selected)==114 and sum(map(len,selected.values()))==4804
print('C projection factors',len(roots),'keep',len(selected),'paired event/u',sum(map(len,selected.values())),Counter(len(k)-1 for k in selected))
print('max',sorted([(len(v),k) for k,v in selected.items()],reverse=True)[:12])
with open('six_single_event_u_keep.json','w') as o:json.dump([[k,V] for k,V in selected.items()],o)

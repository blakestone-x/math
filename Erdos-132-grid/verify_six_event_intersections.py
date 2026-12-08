from verify_six_guard_curves import R,C
from sympy.polys.rings import ring
from sympy import ZZ
from collections import defaultdict,Counter
from sys import argv
import json
RV,V,U=ring('v,u',ZZ)
by={}
for j in range(4):
 for q in json.load(open(f'six_guard_curves_{j}.json')):
  key=tuple(tuple(x) for x in q['p'])
  row=by.setdefault(key,{k:set() for k in ('rank','single','pair')})
  for k in row:row[k].update(tuple(x) for x in q[k])
assert len(by)==676
EV=[];graphs=[]
for key,q in sorted(by.items()):
 f=R.from_dict({(a,b):k for a,b,k in key})
 if q['rank'] or all(x>0 for x in f.values()) or any(not (a-b).rem(f) for j,a in enumerate(C) for b in C[:j]):continue
 EV.append(RV.from_dict({(b,a):k for a,b,k in key}))
 graphs.append((key,{k:sorted(z) for k,z in q.items()}))
assert len(EV)==413

def keep(f):
 k=tuple(int(f.get((i,),0)) for i in range(f.degree()+1))
 if all(c>=0 for c in k) or k==(-1,1):return None
 return k
mode=int(argv[1]) if len(argv)>1 else 0
split=int(argv[2]) if len(argv)>2 else 4
assert split==4 and 0<=mode<4
result=defaultdict(set)
for i,f in enumerate(EV):
 if i%split!=mode:continue
 for j,g in enumerate(EV[:i]):
  r=f.resultant(g)
  if r.is_ground:continue
  for q,e in r.factor_list()[1]:
   k=keep(q)
   if k:result[k].update((i,j))
 if i%100==mode:print(i,len(result),flush=True)
assert len(result)==[12455,11964,12238,12162][mode]
print(mode,len(result),Counter(len(k)-1 for k in result))
with open(f'six_event_pair_{mode}.json','w') as q:json.dump([[k,sorted(v)] for k,v in result.items()],q)
if mode==0:
 with open('six_event_graphs.json','w') as q:json.dump(graphs,q)

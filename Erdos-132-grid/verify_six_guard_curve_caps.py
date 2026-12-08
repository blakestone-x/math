from collections import Counter, defaultdict
from verify_six_guard_curves import R,u,v,C,B,orig,nofull,rates
from pathlib import Path
from itertools import combinations
import json
by={}
for idx,cnt in enumerate([664,668,670,670]):
 file=Path(f'six_guard_curves_{idx}.json')
 assert len(json.loads(file.read_text()))==cnt
 for x in json.loads(file.read_text()):
  key=tuple(tuple(q) for q in x['p'])
  q=by.setdefault(key,{tag:set() for tag in ('rank','single','pair')})
  for tag in q:q[tag].update(tuple(v) for v in x[tag])
assert len(by)==676 and Counter(max(a+b for a,b,c in key) for key in by)=={1:84,2:288,3:304}
rank0={I:E for I,E,F in nofull if not any(E[:2]+F[:2])}
rank1={I:(E if any(E[:2]) else F) for I,E,F in nofull if any(E[:2]+F[:2])}
assert rates['rank1-consistent']==8
zero_rank1=[]
for I,E,F in nofull:
 if not any(E[:2]+F[:2]):continue
 x,y,k=E;i,j,r=F
 if (y*r-k*j)==0 and (k*i-x*r)==0:
  assert rank1[I][2]==0 and (not rank1[I][0] or not rank1[I][1]);zero_rank1.append(I)
assert len(zero_rank1)==8

def compute(key,at):
 f=R.from_dict({(a,b):c for a,b,c in key})
 if at['rank']:
  assert f in {u,v,u+1,u+v,u+v+1};return 'no-positive',0
 if all(x>0 for x in f.values()):return 'no-positive',0
 def red(a):return a.rem(f)
 if any(not red(a-b) for a,b in combinations(C,2)):return 'known-coincidence',0
 assert all(red(d) for _,d,_,_ in orig)
 G=defaultdict(set)
 for i,j in at['pair']:G[i].add(j);G[j].add(i)
 groups=[];seen=set(G)
 while G:
  i=next(iter(G));W=[i];M={i}
  while W:
   j=W.pop()
   for q in G.pop(j,()):
    if q not in M:M.add(q);W.append(q)
  groups.append((min(M),len(M)))
 groups += [(i,1) for i in range(len(orig)) if i not in seen]
 top=max(k for _,k in groups)
 if top+len(at['single'])<7:return 'loose',top+len(at['single'])
 zero=sum(i in rank0 for i in at['single'])
 rr=[]
 for i in at['single']:
  if i not in rank1:continue
  a,b,c=map(red,rank1[i]);assert a or b
  # Check the other original row is proportional on f because this consistency curve was recorded.
  x,y,z=map(red,B[2,*i[:3]])
  w,k,l=map(red,B[3,*i[:2],i[3]])
  assert not red(x*k-y*w) and not red(x*l-z*w) and not red(y*l-z*k)
  if not c and (not a or not b):continue # forces an unknown zero
  if not c and not red(a+b):continue # forces equality X=Y
  if not b and any(not red(c+a*r) for r in C):continue
  if not a and any(not red(c+b*r) for r in C):continue
  for j,(d,e,g,w) in enumerate(rr):
   if not red(a*e-b*d) and not red(a*g-c*d) and not red(b*g-c*e):
    rr[j]=(d,e,g,w+1);break
  else:rr.append((a,b,c,1))
 def feasible(D,X,Y):
   return X and Y and red(X-Y) and all(red(X-D*r) and red(Y-D*r) for r in C)
 def live(D,X,Y):
  return sum(w for a,b,c,w in rr if not red(a*X+b*Y+c*D))
 best=zero+max([w for a,b,c,w in rr]+[0])
 for (a,b,c,w),(x,y,z,t) in combinations(rr,2):
   D=red(a*y-b*x)
   if not D:continue
   X=red(b*z-c*y);Y=red(c*x-a*z)
   if feasible(D,X,Y):best=max(best,zero+live(D,X,Y))
 for i,w in groups:
  if w+zero+sum(a[3] for a in rr)<7 and w+zero+sum(a[3] for a in rr)<=best:continue
  _,D,X,Y=orig[i];D,X,Y=map(red,(D,X,Y))
  if feasible(D,X,Y):best=max(best,w+zero+live(D,X,Y))
 return 'exact',best

stats=Counter(); survivors=[]
for key,x in sorted(by.items()):
 typ,n=compute(key,x);stats[typ,n]+=1
 if n>=7:survivors.append((key,n))
assert stats=={('no-positive',0):258,('loose',3):216,('loose',5):92,('loose',4):42,('exact',2):26,('loose',6):21,('exact',3):11,('loose',2):5,('known-coincidence',0):5}
assert not survivors
print(stats)
print('survivors',len(survivors),survivors)

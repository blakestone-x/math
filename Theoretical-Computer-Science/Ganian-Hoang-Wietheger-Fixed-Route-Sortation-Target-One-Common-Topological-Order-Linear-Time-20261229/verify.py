from itertools import product
from random import Random
r=Random(1338)
def greedy(n,ps):
 lists=[[] for _ in range(n)];pos=[0]*len(ps)
 for i,p in enumerate(ps):lists[p[0]].append(i)
 for v in range(n):
  active=[i for i in lists[v] if ps[i][-1]!=v]
  if not active:continue
  w=min(ps[i][-1] for i in active)
  if any(w not in ps[i][pos[i]+1:] for i in active):return False
  for i in active:pos[i]=ps[i].index(w,pos[i]);lists[w].append(i)
 return True
def brute(n,ps):
 # each used successor must be consecutive pair or shortcut in some path
 opts=[{None} for _ in range(n)]
 for p in ps:
  for i,v in enumerate(p):opts[v].update(p[i+1:])
 for ss in product(*opts):
  ok=True
  for p in ps:
   v=p[0]
   while v!=p[-1]:
    w=ss[v]
    if w not in p or w<=v:ok=False;break
    v=w
   if not ok:break
  if ok:return True
 return False
for z in range(3000):
 n=r.randrange(2,8);ps=[]
 for i in range(r.randrange(1,10)):
  p=sorted(r.sample(range(n),r.randrange(1,n+1)));ps.append(p)
 a=greedy(n,ps);b=brute(n,ps)
 assert a==b,(n,ps,a,b)
print('PASS 3000 random acyclic union instances against exhaustive successor assignment')

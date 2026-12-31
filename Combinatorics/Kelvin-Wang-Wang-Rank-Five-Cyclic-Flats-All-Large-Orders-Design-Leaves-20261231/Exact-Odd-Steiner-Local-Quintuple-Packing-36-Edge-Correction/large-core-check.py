import itertools as it
from collections import defaultdict
from functools import lru_cache
def partitions(n,k,mini=0):
 if k==0:
  if n==0:yield ()
  return
 for a in range(mini,n//k+1):
  for b in partitions(n-a,k-1,a):yield (a,)+b
def solve(e_goal,r,m,extra):
 deg=[12+4*x for x in extra]+[4]*m
 s=extra.count(0); N=r+m; E=list(it.combinations(range(N),4));idx={e:i for i,e in enumerate(E)}; bit={e:1<<i for e,i in idx.items()}
 star=[sum(1<<i for i,e in enumerate(E) if v in e) for v in range(N)]
 pair={(u,v):star[u]&star[v] for u in range(N) for v in range(N) if u!=v}
 Hset=set(range(r)); exception=list(range(s,r)); lowset=set(range(r,N)); reg=set(range(s))|lowset
 five=[sum(bit[t] for t in it.combinations(q,4)) for q in it.combinations(range(N),5)]
 five_at=[[] for _ in E]
 for f in five:
  x=f
  while x:
   b=x&-x;x-=b;five_at[b.bit_length()-1].append(f)
 # index helpers
 def tet(a,b,c,d):return bit[tuple(sorted((a,b,c,d)))]
 @lru_cache(maxsize=None)
 def gen(v,A,B,match):
  return sum(tet(v,a,b,c) for a,x in zip(A,match) for b,c in it.combinations([y for y in B if y!=x],2))
 def mask_edges(x):
  while x:
   b=x&-x;x-=b;yield E[b.bit_length()-1]
 def check_add(inc,proc_edges,v,cand):
  if cand&proc_edges != inc&star[v]:return None
  added=cand&~inc; new=inc|cand
  if new.bit_count()>e_goal:return None
  touched=set()
  x=added
  while x:
   b=x&-x;x-=b;i=b.bit_length()-1;touched.update(E[i])
   if any(f&new==f for f in five_at[i]):return None
  for u in touched:
   if (new&star[u]).bit_count()>deg[u]:return None
  return new
 def from_pair(v,w,inc):
  Es=list(mask_edges(inc&pair[v,w])); d=len(Es)
  if v in lowset:
   if d!=3:return
   B=set()
   for e in Es:B.update(x for x in e if x!=v)
   if len(B)!=4 or not B<=Hset:return
   yield sum(tet(v,*t) for t in it.combinations(B,3));return
  nbr=defaultdict(set)
  for e in Es:
   a,b=[x for x in e if x not in (v,w)];nbr[a].add(b);nbr[b].add(a)
  if d==3:
   T=set(nbr)
   if len(T)!=3 or not T<=Hset or any(len(x)!=2 for x in nbr.values()):return
   for x in Hset-T-{v,w}:
    B=tuple(sorted(T|{x}))
    rem=set(range(N))-set(B)-{v,w}
    for A3 in it.combinations(sorted(rem),3):
     A=(w,*A3)
     for mat in it.permutations(sorted(T)):
      yield gen(v,A,B,(x,*mat))
  elif d==6:
   if w not in Hset or len(nbr)!=6 or any(len(x)!=2 for x in nbr.values()):return
   root=next(iter(nbr)); color={root:0}; todo=[root]
   while todo:
    u=todo.pop()
    for z in nbr[u]:
     if z in color:
      if color[z]==color[u]:return
     else:color[z]=1-color[u];todo.append(z)
   if len(color)!=6:return
   for bcol in (0,1):
    B3=tuple(sorted(u for u,c in color.items() if c==bcol)); A3=tuple(sorted(set(color)-set(B3)))
    if len(B3)!=3 or not set(B3)<=Hset:continue
    B=(w,*B3)
    mat=[]
    for a in A3:
     miss=set(B3)-nbr[a]
     if len(miss)!=1:break
     mat.append(next(iter(miss)))
    if len(mat)!=3 or len(set(mat))!=3:continue
    for a in set(range(N))-{v}-set(B)-set(A3):
     yield gen(v,(*A3,a),B,(*mat,w))
  return
 def generic(v,avail):
  if v in lowset:
   for B in it.combinations(sorted(Hset&avail),4):yield sum(tet(v,*t) for t in it.combinations(B,3))
  else:
   for B in it.combinations(sorted(Hset&avail),4):
    for A in it.combinations(sorted(avail-set(B)),4):
     for mat in it.permutations(B):yield gen(v,A,B,mat)
 def initial(v):
  groups=defaultdict(list)
  for u in range(N):
   if u!=v:groups[deg[u]].append(u)
  keys=list(groups)
  def choose_counts(groups,total):
   if not groups:
    if total==0:yield ()
    return
   for k in range(min(total,len(groups[0]))+1):
    for tail in choose_counts(groups[1:],total-k):yield (k,)+tail
  BG=[groups[k] for k in keys if k!=4]
  for bc in choose_counts(BG,4):
   B=tuple(u for a,k in zip(BG,bc) for u in a[:k])
   AG=[[u for u in groups[k] if u not in B] for k in keys]
   for ac in choose_counts(AG,4):
    A=tuple(u for a,k in zip(AG,ac) for u in a[:k])
    for mat in it.permutations(B):yield gen(v,A,B,mat)
 # residual parity cycles on exceptional vertices
 exE=list(it.combinations(exception,4)); exT=list(it.combinations(exception,3)); exB={t:sum(bit[e] for e in exE if set(t)<=set(e)) for t in exT}
 cyc=[0]
 if len(exception)>=5:
  apex=exception[-1]
  for t in it.combinations(exception[:-1],4):
   g=sum(bit[q] for q in it.combinations((*t,apex),4));cyc += [x^g for x in cyc]
 def finish(inc):
  odd=[]
  for t in exT:
   p=star[t[0]]&star[t[1]]&star[t[2]]
   if (inc&p).bit_count()%2:odd.append(t)
  base=0
  if exception:
   apex=exception[-1]
   for t in odd:
    if apex not in t:base ^=bit[tuple(sorted((*t,apex)))]
  if any(((base&exB[t]).bit_count()%2)!=(t in odd) for t in exT):return False
  for c in cyc:
   L=inc|(base^c)
   if L.bit_count()!=e_goal:continue
   if any((L&star[u]).bit_count()!=deg[u] for u in range(N)):continue
   if any((L&pair[u,v]).bit_count()%3 for u,v in it.combinations(range(N),2)):continue
   print('FOUND',r,m,extra,list(mask_edges(L)),flush=True);return True
  return False
 nodes=[0]*(N+1); seen=set()
 def dfs(inc,proc,proc_edges):
  nodes[len(proc)]+=1
  if len(proc)==len(reg):return finish(inc)
  remain=reg-proc
  # choose known low first, then known high neighbor (pair valence6), then known low pair
  choices=[]
  for v in remain:
   for w in proc:
    d=(inc&pair[v,w]).bit_count()
    if d:choices.append((0 if v in lowset else 1 if d==6 else 2,v,w))
  if choices:
   _,v,w=min(choices);canditer=from_pair(v,w,inc)
  else:
   v=min(remain);canditer=initial(v) if not proc and v not in lowset else generic(v,set(range(N))-proc-{v})
  for cand in canditer:
   new=check_add(inc,proc_edges,v,cand)
   if new is not None and dfs(new,proc|{v},proc_edges|star[v]):return True
  return False
 found=dfs(0,set(),0)
 return found,nodes

if __name__=='__main__':
 from collections import Counter
 total=0
 for e_goal in (16,21,26,31):
  for r in range(8,e_goal//3+1):
   count=0;nodes=0;leaves=0
   for m in range(e_goal-3*r+1):
    for extra in partitions(e_goal-3*r-m,r):
     found,stat=solve(e_goal,r,m,extra)
     assert not found
     count+=1;nodes+=sum(stat);leaves+=stat[len([x for x in extra if x==0])+m]
   print(e_goal,r,count,nodes,leaves,flush=True)
   total+=count
 print('PASS',total,flush=True)

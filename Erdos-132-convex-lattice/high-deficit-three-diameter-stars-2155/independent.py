"""Independent enumerator; real cut staircases instantiated before testing external flanks.
Each nonsingleton cut list can be expanded to length 3 (use marker 'long').
"""
from itertools import combinations as choose,product
from collections import Counter
def pair(x,y):return tuple(sorted((x,y)))
def choices(miss,L):
 for s in [0,1]:
  if miss:
   for leg in [0,1]:yield (0,0,s,leg)
  else:yield (0,0,s,-1)
 if miss:yield (0,0,-1,-1)
 for a,b in product([1,L],repeat=2):
  if miss:
   for lost in range(4):yield (a,b,-1,lost)
   if min(a,b)>1:yield (a,b,-1,4)
  elif max(a,b)>1:yield (a,b,-1,-1)

def run(code,L=2,bend=0):
 W={'F':['PQ','A','B','U','a','b'], 'H':['PQ','RS','B','U','V','b'], 'K':['PQ','V','B','U','RS','b']}[code[0]]
 A=list(''.join(W))
 mate={x:set(W[(i+3)%6]) for i,w in enumerate(W) for x in w}
 cuts=lambda i,m:['c%d:%d'%(i,t) for t in range(m)]
 counts=[0]*4;max0=0;reject=0
 for loser in (range(3) if code=='F-' else [-1]):
  for opt in product(*(choices(j==loser,L) for j in range(3))):
   C=[cuts(j,opt[j%3][int(j>=3)]) for j in range(6)]
   q=sum(bool(g) for g in C[:3])
   H=sum((list(w)+g for w,g in zip(W,C)),[])
   adj={x:mate.get(x,set()).copy() for x in H}
   possible=set()
   def on(x,y):
    adj[x].add(y);adj[y].add(x)
   n=len(H)
   def delta(x,y):return (H.index(y)-H.index(x))%n
   def prev(x):return H[H.index(x)-1]
   def nex(x):return H[(H.index(x)+1)%n]
   paid=set(); deficit=set();joins={}
   for i,(u,v,j,loss) in enumerate(opt):
    a,b=W[i][-1],W[i+1][0]
    c,d=W[i+3][-1],W[(i+4)%6][0]
    left,right=C[i],C[i+3]
    paid.update(pair(x,y) for x in [a]+left+[b] for y in [c]+right+[d])
    if not u:
     candidates=[(a,d),(b,c)]
     if j!=-1:joins['J%d'%i]=[{a,b},{c,d}][j]
    else:
     candidates=[(c,left[0]),(d,left[-1]),(a,right[0]),(b,right[-1])]
     m=k=0
     on(left[m],right[k])
     if loss==4:
      m+=1;k+=1;on(left[m],right[k])
     while m<u-1 or k<v-1:
      if m==u-1 or (k<v-1 and bend):k+=1
      else:m+=1
      on(left[m],right[k])
     possible.update(pair(x,y) for x in left for y in right)
    for r,(x,y) in enumerate(candidates):
     if r==loss:deficit.add(pair(x,y))
     else:on(x,y)
   def flank(ns):
    return {prev(x) for x in ns if prev(x) not in ns}|{nex(x) for x in ns if nex(x) not in ns}
   ext={x:flank(adj[x]) for x in H}
   pool0=deficit|{pair(x,y) for x,y in choose(H,2) if pair(x,y) not in paid and x in ext[y] and y in ext[x]}
   ok=[]
   for x in A:
    def allowed(y):
     a=delta(x,y)
     return not (any(delta(x,z)<a for z in adj[y]-{x}) and any(delta(x,z)>a for z in adj[y]-{x}))
    if all(allowed(y) for y in mate[x]):ok.append(x)
   for numbers in product(range(3),repeat=len(ok)):
    E={**joins,**{'S%s:%d'%(x,t):{x} for x,m in zip(ok,numbers) for t in range(m)}}
    counts[q]+=1
    Hs={x:set(yz)|{y for y in E if x in E[y]} for x,yz in adj.items()}
    Hs.update(E)
    def big(x,y):return y in Hs[x] or pair(x,y) in possible
    ordered={}
    for x in A:
     lo=min(delta(x,w) for w in mate[x])
     # negative key for arms preceding the mates, positive for following.
     def key(z):
      if z in H:return (-2 if delta(x,z)<lo else 2,z)
      if len(E[z])==1:return (0,z)
      return (-1 if prev(x) in E[z] else 1,z)
     ordered[x]=sorted(Hs[x]-mate[x],key=key)
    def extremal(x,y):
     for w in Hs[x].intersection(A)-mate.get(x,set()):
      lst=ordered[w]
      assert x in lst
      others={z for z in lst if not big(z,y)}
      if x not in others:return False
      first=lst.index(x)==min(lst.index(z) for z in others)
      last=lst.index(x)==max(lst.index(z) for z in others)
      if not ((first and y!=nex(w)) or (last and y!=prev(w))):return False
     return True
    P=pool0|{pair(x,y) for x in E for y in flank(E[x])}|{pair(x,y) for x,y in choose(E,2)}
    pool=[(x,y) for x,y in P if extremal(x,y) and extremal(y,x)]
    ee=[(x,y) for x,y in pool if x in E and y in E]
    deg=Counter(x for z in ee for x in z)
    cap=len(pool)-len(ee)+sum(min(2,c) for c in deg.values())//2
    if not q:max0=max(max0,cap);continue
    bonus=0
    if code=='F':
     bonus=2+int(q==1 and bool(C[1]) and opt[0][2]==1 and opt[2][2]==0)
    bound=len(A)+len(E)+q-bonus
    if cap<=bound:continue
    def bad(z,l,r):
     if z not in A and z not in E:return True
     if z in A and not Hs[z]<=set(A):return True
     for w in Hs[z]:
      if w in mate.get(z,set()):
       if not (l in Hs[w] and r in Hs[w]):return True
      elif l not in mate[w] and r not in mate[w]:return True
     return False
    def passes(pairs):
     for x in H+list(E):
      T={a for a,b in pairs if b==x}|{b for a,b in pairs if a==x}
      if len(T)>=3 and not any(not any(bad(z,l,r) for z in T-{l,r}) for l,r in choose(T,2)):return False
     return True
    for subset in choose(pool,bound+1):
     assert not passes(subset),(code,opt,numbers,subset)
     reject+=1
 print(code,L,bend,counts,max0,reject,flush=True)
for length,bend in [(2,0),(3,1)]:
 for f in ['F','F-','H','K']:run(f,length,bend)

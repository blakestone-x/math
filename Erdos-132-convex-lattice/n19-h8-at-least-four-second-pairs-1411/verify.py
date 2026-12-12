"""Eight centers, two unsupported sites, full junction occupancy. Python 3."""
from itertools import combinations
from collections import Counter
H=range(8)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%8)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)



def diagonal(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need
def triples(G):
 for E in combinations([e for e in edges if e not in G],3):
  if not all(diagonal(e,f,G,2) for e in E for f in G):continue
  if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
  yield set(E)




C=set(H);J0={pair(i,(i+1)%8) for i in H}
def run():
 global N,G,piv,B,M0
 seen=set()
 for G0,N in graphs((),edges):
    if len(G0)==4: continue
    G=set(G0)
    key=min(tuple(sorted(pair((a*s+b)%8,(c*s+b)%8) for a,c in G)) for s in (-1,1) for b in H)
    if key in seen:continue
    seen.add(key)
    assert not G&J0
    M0={e for e in edges if N[e[0]]==N[e[1]] and len(N[e[0]])==1 and e[1]-e[0] in (1,7)}
    piv={v for v in H if len(N[v])==2}
    B={tuple(sorted(N[v])) for v in piv}
    assert B<=J0 and len(B)==len(piv)>=2 and len(M0)<=2
    assert all(not N[i]&N[j] for i,j in G) and all(len(N[i]&N[j])<=1 for i,j in edges)
    assert any(len(set(t))==6 and sum(set(h)<=set(t) for h in G)<=4
              for e,f,g in combinations(G,3) for t in [e+f+g])
    assert all(not J0&E for E in triples(G))
    left=set(H); b=[]
    while left:
     s={left.pop()}
     while True:
      new=set.union(*(N[v] for v in s))&left
      if not new:break
      left-=new;s|=new
     b.append(len(s))
    yield ''.join(map(str,sorted(b)))


def rows():
 for num in range(len(M0)+1):
  for sub in combinations(M0,num):
   M=set(sub)
   for r in range(num+4):
    for U in combinations(H,r):
     mixed=piv-set(U)
     if M and any(tuple(sorted(N[c])) not in M for c in mixed):continue
     for s in H:
       L={c for c in set(H)-{s} if N[c]-piv or (c in piv and N[c]<=mixed)}
       L|={c for c in mixed if N[c]-piv and N[c]&mixed}
       if len(L)+r>num+4:continue
       rem=list(set(H)-set(U)-piv)
       def rec(j,out):
        if j<len(rem):
         i=rem[j]
         for t in (s,10,11):
          if t==11 and 10 not in out.values():continue
          if t==s and not (all(t in N[i] or t in N[v] for v in N[i]) and i!=t and pair(i,t) not in M):continue
          if any(v==t and (w in N[i] or N[w]&N[i]) for w,v in out.items()):continue
          if t!=s and M and any(v==t and any(pair(a,b) not in G for a in N[i] for b in N[w]) for w,v in out.items()):continue
          yield from rec(j+1,out|{i:t})
         return
        loss=set(L)
        for i,t in out.items():
         if t==s and pair(i,t) in J0:loss.add(s)
        slack=num+4-(r+max(1,len(loss))+len(set(out.values())-{s}))
        if slack>=0:yield M,U,s,loss,out,slack
       yield from rec(0,{})

counts=Counter()
for kind in run():
    counts[kind]+=1
    z=list(rows())
    print(kind,' '.join('%d%d'%e for e in sorted(G)),':',len(z),'-> 0')
    assert len(z)==(6 if kind=='35' else 0)
    for M,U,s,L,out,slack in z:
        assert list(out.values()).count(10)>=3
assert counts=={'8':1,'35':1,'26':1,'44':1,'233':2,'224':1}
print('all assignments excluded')

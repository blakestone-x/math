from itertools import combinations
from collections import Counter
def crosses(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
B=tuple(range(9))
def extensions(G,rest):
 yield G
 for t,e in enumerate(rest):
  yield from extensions(G|{e},[f for f in rest[t+1:]if crosses(e,f)])
def possible(e,f,G,need):
 if crosses(e,f):return True
 a,b,c,d=sorted(e+f)
 return len({(a,c),(b,d)}&G)>=need
def clique(rest,n,G):
 if n==0:
  yield set();return
 for j,e in enumerate(rest[:len(rest)-n+1]):
  tail=[f for f in rest[j+1:]if possible(e,f,G,1)]
  for Q in clique(tail,n-1,G):yield {e}|Q
def show(e):return ''.join(''.join(map(str,x)) for x in sorted(e))
def census():
 for cp in combinations(range(1,9),5):
  C=(0,)+cp
  V=tuple(i for i in B if i not in C)
  def edge(i,j):return tuple(sorted((C[i%6],C[j%6])))
  slots={v:max(i for i,c in enumerate(C)if c<v)for v in V}
  if 1 not in slots.values(): continue
  g={edge(i,j)for i,j in ((0,2),(0,3),(1,3),(1,4))}
  for G in extensions(g,[e for e in combinations(B,2)if set(e)&set(V) and all(crosses(e,f)for f in g)]):
   S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
   active={u for u in B if S[u]}
   if len(active)<8:continue
   exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
   if not set(C)<=active-exc:continue
   assert all(slots[v]==1 for v in S[C[5]])
   cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
   for M in clique(cand,8,G):
    cm=show({(C.index(a),C.index(b)) for a,b in M if a in C and b in C})
    yield C,V,G,M,cm,S
rows=list(census())

def classify(C,V,G,M,cm,S):
 def status(a,b):
  x=tuple(sorted((a,b)))
  return 'D' if x in G else 'd' if x in M else '.'
 assert S[C[5]]
 modes=set()
 for w in S[C[5]]:
  line=''.join(status(w,c)for c in C)
  assert line[1:3]=='..' and 'D' not in line[:4] and line[5]=='D'
  if cm in ('0412','041215','041225','04121525'):
   if cm=='0412':assert line=='d...dD'
   modes.add(0)
  elif cm in ('041525','121525'):
   modes.add(1)
  elif cm in ('0425','1225'):
   y=2
   assert y in V and C[1]<y<w<C[2]
   assert line=='d...dD'
   assert ''.join(status(y,c) for c in C+(w,))=='...dDd.'
   modes.add(2)
  else:
   assert cm=='1525'
   y=1
   assert y in V and y<C[1]<w<C[2]
   assert ''.join(status(y,c) for c in C+(w,))=='..dDd..'
   assert line in ('d...dD','d..dDD')
   modes.add(3 if line=='d...dD' else 4)
 assert len(modes)==1
 return modes.pop()

counts=Counter(classify(*r) for r in rows)
by_marks=Counter(r[4] for r in rows)
assert len(rows)==207 and [counts[j]for j in range(5)]==[159,34,8,4,2]
print("marks",*sorted(by_marks.items()))
print("labels",len(rows),"modes",*[counts[j]for j in range(5)])

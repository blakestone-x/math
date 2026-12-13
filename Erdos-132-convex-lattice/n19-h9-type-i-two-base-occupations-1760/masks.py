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
def digits(s):return ''.join(map(str,sorted(s)))
Y={0,1,2,3,4,5}
def census(kind,e):
 for cp in combinations(range(1,9),5):
  C=(0,)+cp
  V=tuple(i for i in B if i not in C)
  def edge(i,j):return tuple(sorted((C[i%6],C[j%6])))
  slots={v:max(i for i,c in enumerate(C)if c<v)for v in V}
  if (1-kind) not in slots.values(): continue
  g={edge(i,j)for i,j in ((0,2),(0,3),(1,4+kind))}
  for G in extensions(g,[e for e in combinations(B,2)if set(e)&set(V) and all(crosses(e,f)for f in g)]):
   S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
   active={u for u in B if S[u]}
   if len(active)<8:continue
   exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
   if not set(C)<=active-exc:continue
   assert all(slots[v]==1-kind for v in S[C[5-kind]])
   vacant=set()
   for v in V:
    for x in S[v]&set(C):
     if x!=0 or slots[v]!=2:vacant.add(slots[v])
   assert (1-kind) in vacant
   cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
   for M in clique(cand,e,G):
    cm=show({(C.index(a),C.index(b)) for a,b in M if a in C and b in C})
    N={u:{v for v in B if tuple(sorted((u,v)))in M}for u in B}
    if any(any(i in C and i in N[u] for i in sorted(N[u]|S[u],key=lambda x:(x-u)%9)[1:-1])for u in B):continue
    actual=[]
    for u in B:
     if S[u]&set(C):continue
     nset=N[u]&set(C)
     if len(nset)<2:continue
     actual.append(next((i for i in Y if {C[i],C[(i+1)%6]}==nset),-1))
    if len(actual)!=len(set(actual))or -1 in actual:continue
    vacant2=vacant|set(actual)
    for j in range(10-e,7-len(vacant)):
     for J in combinations(Y-vacant2-{2},j):
      if not [{0,3},{1,5}][kind]<=set(J):continue
      if any(t in M for t in ([edge(0,4),edge(1,3)] if kind==0 else [edge(0,1),edge(2,5)])):continue
      yield C,V,G,M,cm,S,J


def assign(C,V,G,M,cm,S,J):
 base=dict(zip("BPEFQA",C))
 slots={tuple(sorted((C[i],C[(i+1)%6]))) for i in J}
 for mode in range(4):
  if (mode in (0,2))!=(len(M)==6):continue
  for sign in ([1,-1] if mode==0 else [1]):
   for w in V:
    for t in ([None]if mode<=1 else sorted(set(V)-{w})):
     z=dict(base,W=w,T=t)
     if sign<0:z.update(zip("BPEFQ",[base[x]for x in "QEFPB"]))
     def edge(x):return tuple(sorted(z[j]for j in x))
     def tests(s,H):return all(edge(x)in H for x in s.split())
     def low(s):return all(edge(x)not in M|G for x in s.split())
     word=("BPWEFQA" if sign==1 else "BEPWFQA") if mode<=1 else ("BPWTEFQA" if mode==2 else "BPWEFQAT")
     if sum((sign*(z[b]-z[a]))%9 for a,b in zip(word,word[1:]+word[:1]))!=9:continue
     if not tests("WA PQ",G)or not tests("WQ PA",M) or not tests("QA",slots):continue
     if not low("WP QA"):continue
     if mode<=1:
      if not tests("BF",G)or not tests("BW",M)or not low("AB BP BQ FQ FW PF AF"):continue
      if not tests("FQ AB"if mode==0 else "FQ BP",slots):continue
      if sign==1:assert tests("BE",G)and edge("EA")not in G
      else:assert tests("QE",G)and edge("EF")not in G
     elif mode==2:
      if not tests("TA EB",G)or not tests("BT EA",M)or not tests("AB BP",slots):continue
      if not low("AB ET TW TQ TP BW BQ BP EW EQ EP"):continue
     else:
      if not tests("ET EB BF",G)or not tests("WT EA FT",M)or not tests("BP FQ",slots):continue
      if not low("AT EW EQ EP TQ TP BT BP BW BA BQ FQ FW FP FA FE"):continue
     return mode,sign,w,t
 raise AssertionError("uncovered")

counts=Counter()
print('e C D M J mode sign W T')
for e in [6,7,8]:
 for C,V,G,M,cm,S,J in census(0,e):
  mode,sign,w,t=assign(C,V,G,M,cm,S,J)
  print(e,digits(C),show(G),show(M),digits(J),mode,sign,w,t if t is not None else '-')
  counts[mode,sign]+=1
print(sorted(counts.items()))
assert counts=={(0,1):10,(0,-1):5,(1,1):1,(2,1):2,(3,1):3}

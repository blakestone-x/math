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
    for J in combinations(Y-vacant2-{2},10-e):
     if not [{0,3},{1,5}][kind]<=set(J):yield C,V,G,M,cm,S,J

def classify(kind,cm,J):
 legs,crown=[(('04','13'),('15','25')),(('01','25'),('14','04'))][kind]
 edges={cm[i:i+2] for i in range(0,len(cm),2)}
 assert edges<=set(legs+crown)
 assert [{4,5},{3,4}][kind]<=set(J)
 mode=int([3,1][kind] in J)
 assert mode!=int([0,5][kind] in J)
 if len(edges)<3:return -len(edges),mode
 if not set(legs)<=edges:return 3,mode
 if set(crown)<=edges:return 2,mode
 return int(crown[1]in edges),mode


def apply(kind,C,V,G,M,cm,S,J,record):
 base=dict(zip(('BPEFQA','PEFQAB')[kind],C))
 slots={tuple(sorted((C[i],C[(i+1)%6]))) for i in J}
 allrows=[]
 for w in sorted(S[base['A']]):
  z=dict(base,W=w)
  def pair(x):return tuple(sorted(z[h]for h in x))
  def status(x):return 'D'if pair(x)in G else 'd'if pair(x)in M else '.'
  if '.'in (status('WQ'),status('WB')):continue
  assert status('WQ')!= 'D' or status('WB')!='D'
  reverse=status('PA')=='.'and status('EA')=='d'
  if reverse:z.update(zip('BPEQ',[base[k]for k in 'QEPB']))
  sign=-1 if reverse else 1
  variant=kind+2*reverse
  word='BPWEFQA' if not reverse else 'BFPWEQA'
  assert sum((sign*(z[b]-z[a]))%9 for a,b in zip(word,word[1:]+word[:1]))==9
  assert all(pair(t)in slots for t in ['QA','AB'])
  assert all(status(t)=='D'for t in ['WA','PQ','BE'])
  assert all(status(t)=='.'for t in 'QA AB WP BP WE QE'.split())
  assert all(status(t)!='D'for t in 'PA PE EA BQ'.split())
  a,b,c,f=['BEQP','PQEB','QPBE','EBPQ'][variant]
  assert status(a+'F')=='D'
  assert all(status(t+'F')=='.' for t in [b,c,'A'])
  assert status(f+'F')!='D'
  mode=1 if status('WQ')=='D'else 2 if status('WB')=='D'else 0
  allrows.append((int(status('PA')=='d'),mode,variant))
 if not allrows:return False
 record[allrows[0]]+=1
 return True

for kind in [0,1]:
 total=Counter();counts=Counter();left=Counter()
 for row in census(kind,7):
  job,mode=classify(kind,row[4],row[-1])
  covered=apply(kind,*row,total)
  if job>=0:continue
  if not covered:left[row[4]]+=1
  else:assert apply(kind,*row,counts)
 print(kind+1,'all covered',sum(total.values()))
 print('marked,mode,variant',sorted(total.items()))
 print(kind+1,'after center bound excluded',sum(counts.values()),'remaining',sum(left.values()))
 print('marked,mode,variant',sorted(counts.items()))
 print('remaining center marks',sorted(left.items()))

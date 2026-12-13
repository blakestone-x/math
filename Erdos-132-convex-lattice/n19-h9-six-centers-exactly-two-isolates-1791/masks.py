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




def classify2(kind,C,V,G,M,cm,S,J):
 base=dict(zip(('BPEFQA','BQFEAP')[kind],C))
 slots={tuple(sorted((C[i],C[(i+1)%6])))for i in J}
 def pair(x):return tuple(sorted(z[h]for h in x))
 def status(x):return 'D'if pair(x)in G else 'd'if pair(x)in M else '.'
 z=dict(base)
 if any(all(tuple(sorted((w,base[t])))in G|M for t in ('BQ','PE')[kind])
        for w in S[base['A']]):return 'high'
 for x in V:
  z['X']=x
  if status('XF')!='D'or status('XE')!='d'or status('XQ')!='d':continue
  sign=(-1)**kind
  word=['BXPEFQA','BXPAEFQ'][kind]
  assert sum((sign*(z[b]-z[a]))%9 for a,b in zip(word,word[1:]+word[:1]))==9
  assert all(pair(t)in slots for t in ['FQ']+['QA AB','PA AE'][kind].split())
  assert {''.join(t)for t in combinations('BPEFQAX',2)if status(t)=='D'}=={'BE','BF','PQ','FX'}
  further={''.join(t)for t in combinations('BPEFQAX',2)if status(t)=='d'}-{'EX','QX'}
  marked=int('PF'in further)
  if marked:further.remove('PF')
  opts=[['PA','EA'],['QA','BA']][kind]
  assert further<=set(opts)and len(further)==2-marked
  return 'alpha '+str(marked)+' '+str(2*kind+int(opts[0] not in further))
 return 'remaining'


def beta(C,V,G,M,cm,S,J):
 base=dict(zip("BAEFQT",C)); slots={tuple(sorted((C[i],C[(i+1)%6])))for i in J}
 def pair(x):return tuple(sorted(z[h]for h in x))
 def status(x):return 'D'if pair(x)in G else 'd'if pair(x)in M else '.'
 for p in sorted(S[base['Q']]):
  assert p in V
  for x in V:
   if x==p:continue
   z=dict(base,X=x,P=p)
   if status('XF')!='D'or status('XE')!='d'or status('XQ')!='d':continue
   word='BXPAEFQT'
   assert sum((z[b]-z[a])%9 for a,b in zip(word,word[1:]+word[:1]))==9
   assert all(pair(t)in slots for t in ['FQ','QT'])
   assert (pair('AE')in slots)!=(pair('TB')in slots)
   assert {''.join(t)for t in combinations('BPEFQAXT',2)if status(t)=='D'}=={'BE','BF','PQ','FX','AT'}
   extra={''.join(t)for t in combinations('BPEFQAXT',2)if status(t)=='d'}-{'EX','QX'}
   marked=int('PF'in extra)
   extra.remove('PF'if marked else 'PT')
   assert extra in [{'BA','QA'},{'BA','ET'},{'QA','ET'}]
   return marked,sorted(extra)[0],sorted(extra)[-1],int(pair('TB')in slots)
 assert False
rows=Counter()
for row in census(1,7):
 if classify(1,row[4],row[-1])[0]<0 and classify2(1,*row)=='remaining':
  rows[beta(*row)]+=1
print(sorted(rows.items()))

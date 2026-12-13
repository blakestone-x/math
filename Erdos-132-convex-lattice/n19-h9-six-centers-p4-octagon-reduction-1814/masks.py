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
def census(kind,e):
 for cp in combinations(range(1,9),5):
  C=(0,)+cp
  V=tuple(i for i in B if i not in C)
  def edge(i,j):return tuple(sorted((C[i%6],C[j%6])))

  g={edge(i,j)for i,j in G0[kind]}
  for G in extensions(g,[e for e in combinations(B,2)if set(e)&set(V) and all(crosses(e,f)for f in g)]):
   S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
   active={u for u in B if S[u]}
   if len(active)<8:continue
   if not set(C)<=active:continue


   cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
   for L in clique(cand,e,G):
    N={u:{v for v in B if tuple(sorted((u,v))) in L} for u in B}
    yield C,S,N,G,L
G0=[((0,1),(0,2),(1,5)),((0,2),(0,3),(1,3))]

def choose(k,c):
 C,S,N,G,L=c
 O,H,J,T=[C[(2+k+i)%6] for i in range(4)]
 K,V=C[k:k+2]
 if any(S[C[(j+k+2)%6]]&S[C[(j+k+3)%6]] for j in range(3)):return
 for Y in S[H]:
  for Z in S[J]:
   D=[K,Y,Z,V,O,H,J,T]
   assert len(set(D))==8 and D==sorted(D,key=lambda x:(x-K)%9)
   def letter(E):return tuple((a,b)for a,b in combinations(range(8),2)if tuple(sorted((D[a],D[b]))) in E)
   yield letter(G),letter(L)
def digits(a):return ''.join(str(i)+str(j)for i,j in a)

for k in (0,1):
 hits=Counter();tot=sel=0
 possible_marks={(0,5),(1,4),(1,6),(2,5),(2,7),(3,6),((4,7)if k==0 else (0,3))}
 for c in census(k,7):
  tot+=1
  v=list(choose(k,c))
  if not v:continue
  sel+=1
  for g,L in v:
   assert digits(g)==['0304152637','0415263747'][k]
   assert set(L)<=possible_marks and 5<=len(L)<=7
   hits[L]+=1
 assert len(hits)==29
 print('kind',k,'raw',tot,'retained',sel,'octagon choices',sum(hits.values()))
 marks=[]
 for M in sorted(hits):
  if {(0,5),(1,4),(1,6)}<=set(M) or {(2,7),(3,6),(2,5)}<=set(M):continue
  marks.append(digits(M))
 print('remaining',len(marks),*marks)
 assert len(marks)==9

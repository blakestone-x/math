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
G0=[((0,2),(1,3)),((0,2),(1,4)),((0,3),(1,4))]
def rows(k,e):
 for C,S,N,G,L in census(k,e):
  A=set(i for i in B if S[i]); V=set(B)-set(C)
  mid={j for i in A for j in sorted(S[i]|N[i],key=lambda j:(j-i)%9)[1:-1]if j in N[i]}
  if mid&set(C):continue

  dele={j for i in A for j in sorted(S[i],key=lambda j:(j-i)%9)[1:-1]}
  if dele&set(C):continue
  order=sorted(A-dele)
  def edge(i):return tuple(sorted((C[i],C[(i+1)%6])))
  slots={i for i in range(6)if order[(order.index(C[i])+1)%len(order)]==C[(i+1)%6]}
  Z=set(B)-A
  if Z:
   u=min(Z)
   if len(N[u])>2 or not N[u]<=set(order):continue
   if len(N[u])==2:
    x,y=sorted(N[u])
    if (order.index(y)-order.index(x))%len(order) not in [1,len(order)-1]:continue
    slots={i for i in slots if set(edge(i))!=N[u]}
  if len(slots)<10-e:continue
  assert all(not S[i]&S[j]for i,j in G)
  weak={i for i in slots if edge(i) in L or not S[C[i]]&S[C[(i+1)%6]]}
  yield C,S,N,G,L,A,Z,slots,weak

def pair(i,j):return tuple(sorted((i,j)))
def letters(L):return ''.join(map(str,L))
def triples(g):
 for T in combinations(sorted(g),3):
  S=set().union(*T)
  if len(S)==6:yield set(T)

def check(g,m,j):
 for S in triples(g):
  U=sorted(set().union(*S))
  for r in range(6):
   for direction in (1,-1):
    b,p,k,f,q,o=V=[U[(r+i*direction)%6]for i in range(6)]
    J={pair(b,p),pair(f,q),pair(p,k)}
    assert {pair(b,f),pair(p,q),pair(k,o)}==S
    if J<=j and not J&(g|m) and ({pair(b,q),pair(p,f)}&m):
      yield ('1838',letters(V))

import sys

def tests(k,e,t,strict=False):
 for C,S,N,G,L,A,Z,S0,W in rows(k,e):
  if strict and len(S0)<10-e+t or not strict and len(W)<10-e+t: continue
  al=sorted(A)
  def restr(E):return {pair(al.index(i),al.index(j)) for i,j in E if i in A and j in A}
  g=restr(G);m=restr(L)
  for which in combinations(sorted(S0 if strict else W),10-e+t):
   j=restr({pair(C[i],C[(i+1)%6])for i in which})
   if Z and len(N[min(Z)])==2:j|=restr({tuple(N[min(Z)])})
   result='-'
   if strict:
     F={i for i in A if S[i].isdisjoint(C)}
     def count(U):
       return sum(1 for x in U if (x+1)%9 in U and len(S[x])==1 and S[x]==S[(x+1)%9])
     if t==1 and len(F)>count(F)+count(A-F)+len(Z):result='1795'
   if result=='-':result=next(octagon(g,m,j,strict),'-')
   if result=='-':result=next(check(g,m,j),['-'])[0]
   yield C,S,N,G,L,A,Z,S0,W,g,m,j,result,which

def octagon(g,m,j,strict):
 for M in combinations(sorted(g),4):
  U=sorted(set().union(*M))
  if len(U)!=8:continue
  def red(S):return {pair(U.index(i),U.index(k)) for i,k in S if i in U and k in U}
  if len(red(g))>4:continue
  a=red(m); v=red(j)
  if len(a) in (6,7) and len(v)>=3:yield '1794'
  if len(a)==5 and not strict and len(v)>=4 and not any(v<={pair((i+b)%8,(i+b+1)%8) for i in pat} for pat in [(0,2,4,6),(0,7,2,5),(0,1,3,6)] for b in range(8)):yield '1803'

def code(S):return ''.join(letters(x)for x in sorted(S))


def charts(g,m,j):
 marks=['04131535','0413152435','04131524','04132435']
 for edges in triples(g):
  U=sorted(set().union(*edges))
  for u in range(6):
   for step in (1,-1):
    V=[U[(u+step*i)%6]for i in range(6)]
    def restrict(E):return code({pair(V.index(i),V.index(k))for i,k in E if i in V and k in V})
    if restrict(g)!='031425' or restrict(m) not in marks:continue
    b,p,k,f,q,r=V
    if not {pair(b,p),pair(p,k)}<=j:continue
    for a in sorted(verts(g)-set(V)):
     def inc(E):return {v for v in V if pair(a,v)in E}
     for side,(c,o,h,i,s) in enumerate([(b,f,k,r,b),(k,r,b,k,f)]):
      if inc(g)!={o} or inc(m)-{h} or pair(a,c)not in j:continue
      if 0<(step*(a-i))%len(verts(g))<(step*(s-i))%len(verts(g)):
       yield marks.index(restrict(m)),letters(V+[a]),side

def verts(g):return set().union(*g)

def orbit(g,m,j):
 def app(X,t,r):return code({pair((a*t+r)%8,(b*t+r)%8)for a,b in X})
 return min(tuple(app(X,t,r)for X in (g,j,m)) for r in range(8) for t in (1,-1))
def unpack(s):return {tuple(map(int,s[i:i+2]))for i in range(0,len(s),2)}
def main():
 bins=Counter()
 for strict,k,t in [(True,0,2),(True,0,1),(False,0,2),(False,0,1),(False,1,1),(False,2,1)]:
  ct=Counter()
  for C,S,N,G,L,A,Z,S0,W,g,m,j,result,which in tests(k,7,t,strict):
   if result=='-':
    assert strict and t==1 and len(A)==8
    a,b,c=orbit(g,m,j)
    bins[a,b,c]+=1
    if '--ledger' in sys.argv:
     print(k,t,letters(C),code(G),code(L),letters(which),a,b,c)
   ct[result]+=1
  print('strict' if strict else 'weak',k,t,sum(ct.values()),sorted(ct.items()))
 modes=Counter()
 for (a,b,c),n in sorted(bins.items()):
  mode,word,side=min(charts(unpack(a),unpack(c),unpack(b)))
  print(a,b,c,n,mode,word,side)
  modes[mode]+=n
 print('types',len(bins),'labels',sum(bins.values()),'modes',sorted(modes.items()))
 assert len(bins)==11 and sum(modes.values())==170
if __name__=='__main__':main()

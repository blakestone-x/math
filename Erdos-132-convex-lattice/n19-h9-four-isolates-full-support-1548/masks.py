"""One center diameter: strict-gap census. Run with assertions enabled."""
from itertools import combinations
from collections import Counter
H=tuple(range(6))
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
Vsets=[(0,u,v)for u,v in combinations(range(1,9),2)if u<=v-u<=9-v]

ct=Counter();stats=Counter();remaining=Counter();covered=Counter();uncovered=Counter()
def norm(X,t,o):
 return tuple(sorted(''.join(sorted(str((o*i+t)%9)for i in e))for e in X))
def reduce(h,G,M,C,absent):
 J={(C[i],C[(i+1)%6]) for i in H if i not in absent}
 rods=tuple('04 05 16 27 38'.split())
 full=set('03 06 15 17 26 28 37 48'.split())
 for t in B:
  for o in (-1,1):
   a=''.join(norm(G,t,o));b=''.join(norm(M,t,o))
   if (a,b)==('030415162738','05141726283748'):return 5
   if (a,b)==('040515162738','0306141726283748') and set(norm(J,t,o)) & {'67','78'}:return 6
   if norm(G,t,o)!=rods:continue
   mm=set(norm(M,t,o))
   if len(mm)<7:continue
   assert mm<=full
   missing=full-mm
   modes=[{'06'},{'48'},set(),{'37'},{'28'}]
   if missing not in modes:continue
   mode=modes.index(missing)
   jj=set(norm(J,t,o))
   allowed=['12 23 34 67 78','12 23 56 67 78','12 23 56 67 78','01 12 34 56 67 08','01 12 34 56 67 08']
   if len(jj & set(allowed[mode].split())) >= (2 if mode<2 else 1):
    return mode
 return -1
def both(u,v,items):
 a,b=sorted((u,v))
 return any(a<i<b for i in items) and any(i<a or b<i for i in items)

def matching(G):
 for Q in combinations(G,3):
  points=set().union(*Q)
  if len(points)==6 and sum(set(e)<=points for e in G)==3:
   return True
 return False


changes=Counter(); tested=Counter()
def newtest():
 if not (strict and k==3 and b>=1):return None
 occ={frozenset((C[t],C[(t+1)%6]))for t in set(H)-set(absent)}
 near={frozenset(e)for e in M0}
 if any(frozenset(N[v]) in occ & near for v in V):
  if Z:return 'angle'
  assert any(len(S[v])>2 or (len(S[v])==2 and frozenset(S[v])not in occ&near)for v in active-F)
  return 'pivot'
 assert not Z and C==[3,4,5,6,7,8] and E=={4,7}
 assert G=={(0,3),(0,4),(1,5),(1,6),(2,7),(2,8),(3,8)}
 assert M=={(0,2),(0,5),(1,4),(1,7),(2,6),(3,7),(4,8)}
 assert {frozenset((3,4)),frozenset((7,8))}<=occ
 return 'lens'

def cut(G,M,C,absent):
 J={(C[i],C[(i+1)%6]) for i in H if i not in absent}
 for v in B:

  for o in (-1,1):
   for t in range(8):
    rot=lambda X:''.join(sorted(''.join(sorted(str((o*(i-(i>v))+t)%8)for i in e)) for e in X if v not in e))
    g,m,j=map(rot,(G,M,J))
    if g+m=='0304152627'+'020514162537':return 0
    held={j[k:k+2] for k in range(0,len(j),2)}
    if g+m=='0304151627'+'020514172637' and len(held&{'23','45','67'})>=2:return 1
 return None
for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  g={(C.index(i),C.index(j))for i,j in G if i in C and j in C}
  if len(g)!=1:continue
  u,v=next(iter(g));h=min(v-u,6-v+u)
  N={v:set(C)&S[v]for v in B}
  F={i for i in C if not N[i]}
  Z=set(B)-active
  assert len(F)==4 and len(Z)<=1 and matching(G)
  assert not any(S[u]&S[v]for u,v in G)
  assert all(len(S[u]&S[v])<=1 for u,v in combinations(B,2))
  for u,v in combinations(F,2):
   if len(S[u])==len(S[v])==1 and tuple(sorted(S[u]|S[v])) in G:
    a,b=S[u]|S[v]
    assert not Z and both(a,b,C)
  M0={(v,(v+1)%9)for v in B if len(S[v])==1 and S[v]==S[(v+1)%9]}
  E={i for i in F if len(S[i])==1 and any(not both(P,R,set(C)-N[P])
                                             for P in S[i] for R in N[P]-{i})}
  k=len(M0)+len(E)+len(Z)
  assert k<=3
  ct[h,k]+=1

  cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
  for n in range(6,len(cand)+1):
   for M in clique(cand,n,G):
    T={v:{i for i in C if tuple(sorted((v,i)))in M}for v in B}
    if any(not N[v] and len(T[v])>2 for v in B):continue
    for j in range(max(0,10-n),6):
     for absent in combinations(H,6-j):
      if any(not N[v] and len(T[v])==2 and not any(T[v]=={C[g],C[(g+1)%6]} for g in absent)for v in B):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if any(len(N[i])<2 for v in set(V)-W for i in S[v]):continue
      if any(not N[v] and tuple(sorted((v,w)))in M for v in B for w in set(V)-W):continue
      strict=any(len(N[v])==2 and tuple(sorted(N[v])) not in M and
        any(N[v]=={C[t],C[(t+1)%6]} for t in set(H)-set(absent)) for v in V)
      b=n+j-10
      if strict and k+2*b+b*(b-1)//2<5:stats[h,b]+=1
      else:
       stats[h,'strict' if strict else 'other']+=1
       why=newtest();tested[why]+=1
       i=reduce(h,G,M,C,absent)
       if i>=0:continue
       remaining[h]+=1
       if why:changes[h,b,why]+=1
       if why and b==1:continue


       if cut(G,M,C,absent)!=None:continue

       assert h==1 and n in (6,7)
       if not strict:
        assert b==0
        uncovered['full',n,j]+=1
        continue
       assert b==2 and n==7 and j==5
       occ={frozenset((C[t],C[(t+1)%6])) for t in set(H)-set(absent)}
       near={frozenset(e)for e in M0}
       pivots={v for v in V if len(N[v])==2 and frozenset(N[v]) in occ}
       if k==0:
        uncovered['cell',]+=1;continue
       if k==1:
        if M0:
         assert any(frozenset(N[v]) in near for v in pivots)
         assert any(frozenset(N[v]) not in near for v in pivots)
         uncovered['pivot',]+=1
        else:
         assert not Z and len(E)==1 and len(pivots)==3
         sides={frozenset((C[t],C[(t+1)%6])) for t in H}
         assert len({frozenset(N[v])for v in pivots})==3
         assert any(e in G and frozenset(e) in sides for e in combinations(C,2))
         assert all(S[f]<=pivots for f in E)
         uncovered['perimeter',]+=1
        continue

       assert k==3 and len(Z)==1 and not E and len(near)==2
       z=next(iter(Z))
       for f in F:
        assert any(any(R not in {P,f} and tuple(sorted((R,z))) in M and R not in S[P]|S[f]
                       for R in B) for P in S[f])
       assert pivots=={0,1} and {frozenset(N[v])for v in pivots}==near
       L=[0,1]+sorted(N[0])+sorted(N[1])
       assert L==sorted(L) and len(set(L))==6
       edges=lambda X:{(i,j)for i,j in combinations(range(6),2)if (L[i],L[j])in X}
       assert edges(G)=={(0,2),(0,3),(1,4),(1,5)}
       assert edges(M) and edges(M)<={(0,4),(1,3)}
       assert all(frozenset((L[t],L[t+1]))in occ for t in (2,3,4))
       uncovered['chart',2-len(edges(M))]+=1
for key,n in sorted(uncovered.items()):print(*key,n)
assert uncovered=={('cell',):22,('pivot',):2,('perimeter',):2,('chart',0):8,('chart',1):4,
                   ('full',6,4):84,('full',7,3):30}

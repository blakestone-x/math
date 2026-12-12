"""Three isolated centers with a P3: previous chart coverage. Run with assertions enabled."""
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

def oct(G,M,C,absent):
 J={(C[i],C[(i+1)%6])for i in H if i not in absent}
 for lost in B:
  cyc=[v for v in B if v!=lost]
  for shift in range(8):
   for sign in [1,-1]:
    idx={v:(sign*i+shift)%8 for i,v in enumerate(cyc)}
    def word(T):return {''.join(sorted(str(idx[i])for i in pair))for pair in T if lost not in pair}
    g=''.join(sorted(word(G)));m=word(M);j=word(J)
    if g=='0304152627' and ''.join(sorted(m))=='020514162537':return 430
    if g=='0304151627':
     h=set('02 05 14 17 26 37'.split())
     if m==h and len(j&{'23','45','67'})>=2:return 431
    if g=='04152637':
     mask=sum(1<<i for i in range(8)if ''.join(sorted([str(i),str((i+1)%8)])) in j)
     for o,(marks,masks) in enumerate([('0305141625',[11,22,26,52,56,112,131,161,176]),('030514162527',[11,56,97,161,176]),('030514162536',[11,22,131,161]),('051416252736',[7,67]),('030514162736',[13,28,52,133,208])]):
      if ''.join(sorted(m))==marks and any(k&mask==k for k in masks):return 520+o
     if ''.join(sorted(m))=='03051416252736' and len(j&set('01 12 23 34 45 56 67 07'.split()))>=3:return 500
 return -1
for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  g={(C.index(i),C.index(j))for i,j in G if i in C and j in C}
  if len(g)!=2 or len(set().union(*g))!=3:continue
  h=tuple(sorted(min(v-u,6-v+u) for u,v in g))
  N={v:set(C)&S[v]for v in B}
  F={i for i in C if not N[i]}
  Z=set(B)-active
  assert len(F)==3 and len(Z)<=1 and matching(G)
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
  assert k<=3 and not E and h in {(1,2),(2,3)}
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
        any(N[v]=={C[t],C[(t+1)%6]} for t in set(H)-set(absent)) for v in B)
      b=n+j-10
      if strict:continue
      mode=reduce(h,G,M,C,absent)
      if mode<0:mode=oct(G,M,C,absent)
      if mode<0 and n==6:
       assert j==4 and b==0
       J={(C[i],C[(i+1)%6])for i in H if i not in absent}
       key=min(tuple(''.join(norm(X,t,o))for X in [G,M,J])for t in B for o in [-1,1])
       uncovered[key]+=1

def pairs(word):return {word[i:i+2] for i in range(0,len(word),2)}
def induced(F,labels):
 return {''.join(sorted(str(labels.index(v))for v in e))
         for e in F if all(v in labels for v in e)}
def chart(g,m,j):
 assert g=="0405162738"
 G,M,J=map(pairs,(g,m,j))
 if {"01","12","23"}<=J:
  L="0123567"
  if induced(G,L)==pairs("041526") and induced(M,L)==pairs("0305141625"):
   return 'A1'
  for L in ["01235678","32108765"]:
   if induced(G,L)!=pairs("04152637") or not pairs("011223")<=induced(J,L):continue
   if induced(M,L)==pairs("030514162536"):return 'A2'
   if induced(M,L)==pairs("030514162736"):return 'A4'
 for L in ["012345678","087654321"]:
  assert induced(G,L)==G
  a,b=induced(M,L),induced(J,L)
  if (pairs("03061548")<=a and len(a & {"17","26"})==len(a & {"28","37"})==1
     and pairs("0134")<=b):return 'B'
  if pairs("0615283748")<=a and len(a & {"17","26"})==1:
   if pairs("011223")<=b:return 'C0'
   if pairs("566778")<=b:return 'C5'
 raise AssertionError((g,m,j))

assert len(uncovered)==13 and sum(uncovered.values())==26
for i,(key,v) in enumerate(sorted(uncovered.items())):
 print(i,v,*key,chart(*key))

"""Full five-center incidence census and one-dimensional star certificate (Python 3.10+)."""
from itertools import combinations
from collections import Counter
from math import isqrt

H=range(9)
edges=list(combinations(H,2))
D9=[tuple((k+s*i)%9 for i in H) for k in H for s in (1,-1)]

def perm(E,v):
    return tuple(sorted(tuple(sorted((v[i],v[j]))) for i,j in E))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def graphs(G,tail):
    A={i for e in G for i in e}
    if len(A)>=8 and tuple(sorted(G))==min(perm(G,v) for v in D9):
        yield G,A
    for k,e in enumerate(tail):
        after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
        yield from graphs(G|{e},after)

def marks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    auto=[v for v in D9 if perm(G,v)==tuple(sorted(G))]
    for n in [5,6,7]:
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)


def census():
 totals=Counter()
 for G,A in graphs(set(),edges):
  N={i:{sum(e)-i for e in G if i in e} for i in H}
  T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
  C=A-T
  if len(C)<5:continue
  g={e for e in G if set(e)<=C}
  if not any(sum(set(e)<=set(a+b) for e in g)==2 and len(set(a+b))==4 for a,b in combinations(g,2)):
   assert len(C)==5 and all(len(N[i]&C)==2 for i in C)
  if len(C)!=5:continue
  B=sorted(C)
  ring={tuple(sorted((i,j))) for i,j in zip(B,B[1:]+B[:1])}
  F={i for i in C if len(N[i]&C)==2}
  assert all(len(N[i])==1 or i in F for i in A)
  assert not ring&G
  assert all(tuple(sorted(N[i]&C)) in ring for i in F)
  assert all(any((j-i)%9<(k-i)%9 for j in C-{i,k}) and
             any((j-i)%9>(k-i)%9 for j in C-{i,k}) for i,k in G)
  assert all(not (N[i]&N[j]) for i,j in G)
  assert all(len(N[i]&N[j])<=1 for i,j in combinations(A,2))
  cap=sum(max(0,sum(len(N[v])==1 for v in N[i])-1) for i in C)
  for M in marks(G):
   Z={i:{sum(e)-i for e in G|M if i in e} for i in H}
   if any(tuple(sorted((i,j))) in M for i in A for j in sorted(Z[i],key=lambda j:(j-i)%9)[1:-1] if j in C):continue
   if any(len(Z[i]&C)>1 for i in set(H)-A):continue
   e=len(M)
   r0=sum(tuple(sorted(N[i]&C)) in M for i in F)
   assert r0<len(F)
   if len(F)==5:
    assert e<=6 and cap<=r0+(6-e)
    if e==6:assert cap<=2
    if r0==2:assert cap<=7-e
    typ="cycle"
   elif len(F)==3:
    assert e==5 and r0==1 and cap<=3
    assert all(any(j in F for j in N[i]&C) for i in F)
    typ="path"
   else:
    p,=F
    l,r=sorted(N[p]&C)
    u,v=sorted(C-{p,l,r})
    assert {(l,r),tuple(sorted((p,u))),tuple(sorted((p,v)))}<=ring
    assert e==5 and len(N[p])==5 and (u,v) in G and cap==4
    assert {tuple(sorted(q)) for q in [(p,u),(p,v),(u,r),(v,l)]}<=M
    assert not any(set(q)<=C for q in M-{tuple(sorted(q)) for q in [(p,u),(p,v),(u,r),(v,l)]})
    typ="star"
   totals[typ,e]+=1
 print("canonical",sorted(totals.items()))
census()

S=1<<40
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def mul(a,b):
 q=[x*y for x in a for y in b]
 return min(q)//S,-(-max(q)//S)
def half(a):return a[0]//2,-(-a[1]//2)
def sq(a):return mul(a,a)
def rt(a):
 assert a[0]>0
 return isqrt(a[0]*S),isqrt(a[1]*S)+1
def dist(A,B):
 return add(sq(sub(A[0],B[0])),sq(sub(A[1],B[1])))
def star(a,b,k):
 D=a,b
 O=(0,0)
 W=(S,S)
 s=half(D)
 c=rt(sub(W,sq(s)))
 x=mul(sq(D),c)
 y=mul(D,sub(W,half(sq(D))))
 P=O,O
 U=c,s
 V=c,sub(O,s)
 B=x,y
 C=x,sub(O,y)
 X=sub(x,rt(sub(W,sq(y)))),O
 h=rt((3*S//4,3*S//4))
 R=add(half(c),mul(s,h)),sub(half(s),mul(c,h))
 L=R[0],sub(O,R[1])
 vals=[dist(*pq) for pq in [(X,P),(R,V),(B,U),(B,C),(R,B),(R,L),(R,X),(X,U)]]
 if all(u[1]<v[0] for u,v in zip(vals,vals[1:])):return 1
 assert k>0
 w=(a+b)//2
 return star(a,w,k-1)+star(w,b,k-1)
print("star leaves",star(S+S//200,6*S//5+1,24))


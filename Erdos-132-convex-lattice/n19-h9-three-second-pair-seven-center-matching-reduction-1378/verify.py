from itertools import combinations,combinations_with_replacement
from collections import Counter
H=range(9)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N[i] for i in C):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
def allgs():
 global C,V,L,adj
 for u in range(1,5):
  V={0,u};C=set(H)-V
  L=sorted(C)
  adj={pair(i,j) for i,j in zip(L,L[1:]+L[:1])}
  for G,N in graphs((),edges):
   yield G,N
def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def triples(G,N,F):
    for E0 in combinations([e for e in edges if e not in G|F and all(diagonal(e,f,G,2) for f in G)],3-len(F)):
        E=tuple(F)+E0
        if not all(diagonal(e,f,G,2) for e in E for f in G):continue
        if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
        M=set(E)
        for i in H:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(j in C and pair(i,j) in M for j in L[1:-1]):break
        else:
            if any(sum(t in e and sum(e)-t in C for e in M)>=2 for t in V if not N[t]):continue
            yield M

def word(*v):return ''.join(map(str,v))
def witness(G,M,J):
    n=7
    nn=lambda v,s: L[(L.index(v)+s)%7]
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            if not set(edge)<=C:continue
            for s in (1,-1):
                A,P,F=nn(B,-s),nn(B,+s),nn(Q,-s)
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((L.index(v)-L.index(A))*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,l1 in ((P,nn(P,+s)),(F,nn(F,-s))):
                    if l1 in vertices or pair(K,l1) not in J:continue
                    return 'single',word(*vertices),word(K,l1)
    for B in C:
        for F in C:
            P,Q=nn(B,+1),nn(F,+1)
            corners=(B,P,F,Q)
            S,U,E,R=nn(B,-1),nn(P,+1),nn(F,-1),nn(Q,+1)
            if len(set(corners+(S,U)))!=6 or E in corners or R in corners or E==R:continue
            hh={pair(i,j) for i,j in combinations(corners,2)}
            if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q),pair(P,F)}:continue
            if not {pair(S,B),pair(B,P),pair(P,U)}<=J:continue
            if len({pair(E,F),pair(F,Q),pair(Q,R)}&J)<2:continue
            for k in (S,U):
                if k not in (E,R) and all(pair(k,i) not in G|M for i in corners):
                    return 'full',word(B,P,F,Q),word(k)
    return ('open',)

def proj(X,s,inv=False):
 def f(i):return 7 if i not in C else ((L.index(i)-L.index(s))*(-1 if inv else 1))%7
 return tuple(sorted(pair(f(i),f(j)) for i,j in X if i in C and j in C))
def canon7(G,M):
 return min((proj(G,s,r),proj(M,s,r)) for s in C for r in (True,False))

def show(E):return ' '.join(word(i,j) for i,j in sorted(E))
import sys
count=Counter();left=Counter();outgraphs=set()
for tup,N in allgs():
    G=set(tup)
    F={tuple(sorted(y&C)) for y in N if len(y&C)==2}
    assert not F&G and F<=adj
    if len(F)>3 or any(j-i in (1,8) for i,j in F):continue
    for M in triples(G,N,F):
        assert not F
        W=witness(G,M,adj)
        active=sum(bool(t) for t in N)
        count[active,W[0]]+=1
        outgraphs.add((max(V),tup))
        if W[0]=='open':
            D0,M0=canon7(G,M)
            assert D0==((0,3),(1,4),(2,5))
            assert M0 in ((),((2,6),),((2,6),(3,6)))
            left[active,len(M0)]+=1
        if '--ledger' in sys.argv or '--residual' in sys.argv and W[0]=='open':
            print('V',word(*sorted(V)),'D',show(G),'marks',show(M),*W)
print('diameter graphs',len(outgraphs))
print('eligible triples',sum(count.values()))
for a in (8,9):
    print('active',a,'single full residual',*(count[a,k] for k in ('single','full','open')))
    print('active',a,'residual zero one two center marks',*(left[a,k] for k in (0,1,2)))
print('total residual',sum(left.values()))

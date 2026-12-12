"""Six matched centers and one vacancy. Python 3, assertions on."""
from itertools import combinations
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
 for u,v in combinations(range(1,9),2):
  if not (u<=v-u<=9-v):continue
  V={0,u,v};C=set(H)-V
  L=sorted(C)
  adj={pair(i,j) for i,j in zip(L,L[1:]+L[:1])}
  for G,N in graphs((),edges):
   yield G,N

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&set(G))>=need

def order(v,s):
    d=[s*(i-v[0])%9 for i in v]
    return d==sorted(set(d))
def hull(v):
    return set(combinations(sorted(v),2))

def variants(G,N,J,Z,M):
    for s in (1,-1):
        for B in sorted(C):
            k=L.index(B)
            A,P,U=[L[(k+s*r)%6] for r in (-1,1,2)]
            if not {pair(A,B),pair(B,P),pair(P,U)}<=J:continue
            for F in sorted(N[B]):
                for Q in sorted(N[P]):
                    v=(A,B,P,U,F,Q)
                    if not order(v,s):continue
                    if hull(v)&G!={pair(B,F),pair(P,Q),pair(A,U)}:continue
                    if pair(B,Q) not in M:continue
                    if (hull(v)&M)-{pair(B,Q),pair(P,F)}-{pair(A,P),pair(U,B),pair(A,F),pair(U,Q)}:continue
                    y=pair(F,Q) in J
                    x=any(i not in v and {pair(i,F),pair(i,Q)}<=M and not (M&{pair(i,a) for a in [A,B,P,U]}) for i in Z)
                    r=pair(U,F) in J
                    l=pair(Q,A) in J
                    if pair(P,F)in M:
                        if r and l:yield 'double'
                        if r or l:
                            if y:yield 'full'
                            if x:yield 'inactive_full'
                    else:
                        if y:yield 'single'
                        if x:yield 'inactive_single'

def gps(G,N):
 S=[N[i]&C for i in H]
 if any(len(s)==2 and tuple(sorted(s)) not in adj for s in S):return
 for a,b in zip(L,L[1:]+L[:1]):
  W={i for i in V if (i-a)%9<(b-a)%9}
  if any(any(len(S[i])<2 for i in N[t]) for t in V-W):continue
  yield W,pair(a,b)

tag=Counter(); nod=Counter()
ns=0
for graph,N in allgs():


    G=set(graph)
    Z={i for i in H if not N[i]}
    for W,gap in gps(G,N):
        for i in H:
            v=N[i]&C
            if len(v)==2:
                side=tuple(sorted(v))
                assert any(not diagonal(side,e,G,2) for e in G)
        if all(len(n&C)!=2 or tuple(sorted(n&C))==gap for n in N):
            piv=sum(len(n&C)==2 for n in N)
            iso=sum(not(N[i]&C) for i in C)
            nod[piv,iso]+=1
        if any(len(N[i]&C)!=1 for i in C):continue
        ns+=1
        J=adj-{gap}
        possible=[e for e in edges if e not in G and all(diagonal(e,f,G,2)for f in G)]
        possible=[e for e in possible if not(set(e)<=Z and set(e)&(V-W))]
        count=Counter()
        for n in range(5,len(possible)+1):
            for marks in combinations(possible,n):
                if not all(diagonal(e,f,G,1)for e,f in combinations(marks,2)):continue
                M=set(marks)
                if any(len(t:={i for i in C if pair(y,i)in M})>1 and t!=set(gap) for y in Z):continue
                lbl=next(variants(G,N,J,Z,M),'open')
                count[lbl]+=1
                if all(N[i]&C for i in V):
                    assert any(len(N[i]&C)==1 for i in V)
                    assert any(pair(i,L[(k+2)%6]) not in G|M for k,i in enumerate(L))
        assert not count['open'],(V,G,gap)
        tag.update(count)
print('no occupied pivot (pivots, isolates):',sorted(nod.items()))
assert nod=={(0,0):106,(0,2):10}
assert ns==151 and sum(tag.values())==66463
print(ns,sum(tag.values()),sorted(tag.items()))

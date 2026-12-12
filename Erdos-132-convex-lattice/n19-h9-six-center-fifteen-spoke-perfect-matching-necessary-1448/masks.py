"""Six centers with two isolates. Python 3, assertions on."""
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

def test(G,N,J,Z,M):
    # Actual or geometric opposite intersection.
    for s in (1,-1):
        for B in sorted(C):
            k=L.index(B)
            A,P,U,K=[L[(k+s*r)%6] for r in (-1,1,2,-2)]
            if pair(B,P) not in J:continue
            for F in sorted(N[B]):
                for Q in sorted(N[P]):
                    D={pair(B,F),pair(P,Q)}
                    leg=pair(B,Q)
                    if leg not in M:continue
                    if pair(F,Q) in J:
                        if order((A,B,P,F,Q),s) and pair(A,B) in J:
                            h=hull((A,B,P,F,Q))
                            if h&G==D:
                                if h&M in ({leg},{leg,pair(A,F)}):return 'front'
                                if (h&M in ({leg,pair(P,F)},{leg,pair(P,F),pair(A,F)})
                                    and K not in (A,B,P,F,Q) and pair(K,A) in J):return 'opposed'
                        if order((B,P,U,F,Q),s) and pair(P,U) in J:
                            h=hull((B,P,U,F,Q))
                            if h&G==D and h&M in ({leg},{leg,pair(U,Q)}):return 'flip'
    # Three consecutive junctions with an outer continuation.
    for s in (1,-1):
        for B in sorted(C):
            k=L.index(B)
            A,P,U,E=[L[(k+s*r)%6] for r in (-1,1,2,3)]
            if not {pair(A,B),pair(B,P),pair(P,U),pair(U,E)}<=J:continue
            if pair(A,E) not in G or pair(U,E) in G|M:continue
            for F in sorted(N[B]):
                for Q in sorted(N[P]):
                    v=(A,B,P,U,F,Q)
                    if not order(v,s) or E in v:continue
                    if hull(v)&G!={pair(B,F),pair(P,Q)}:continue
                    full={pair(B,Q),pair(P,F)}
                    if not full<=M:continue
                    if (hull(v)&M)-full<={pair(A,F),pair(U,Q),pair(A,U)}:return 'jointD'
    for s in (1,-1):
        for B in sorted(C):
            k=L.index(B)
            A,P=[L[(k+s*r)%6] for r in (-1,1)]
            if not {pair(A,B),pair(B,P)}<=J:continue
            for F in sorted(N[B]):
                for Q in sorted(N[P]):
                    v=(A,B,P,F,Q)
                    if not order(v,s):continue
                    for Y in Z:
                        if Y in v:continue
                        h=hull(v+(Y,))
                        if h&G!={pair(B,F),pair(P,Q)}:continue
                        base={pair(B,Q),pair(Y,F),pair(Y,Q)}
                        if h&M in (base,base|{pair(A,F)}):return 'inactive'
    assert False,(G,J,M,V)

tag=Counter()
ns=0
for graph,N in allgs():
    if any(len(t&C)>1 for t in N):continue
    if sum(not(t&C) for i,t in enumerate(N) if i in C)!=2:continue
    G=set(graph)
    Z={i for i in H if not N[i]}
    for k,a in enumerate(L):
        b=L[(k+1)%6]
        gap=pair(a,b)
        if any(N[x] and (x-a)%9>(b-a)%9 for x in V):continue
        ns+=1
        assert any(len(U:={i for e in E for i in e})==8 and len(hull(U)&G)==4
                   for E in combinations(graph,4))
        J=adj-{gap}
        possible=[e for e in edges if e not in G and all(diagonal(e,f,G,2)for f in G)]
        count=Counter()
        for n in range(5,len(possible)+1):
            for marks in combinations(possible,n):
                if not all(diagonal(e,f,G,1)for e,f in combinations(marks,2)):continue
                M=set(marks)
                if any(len(t:={i for i in C if pair(y,i)in M})>1 and t!=set(gap) for y in Z):continue
                count[test(G,N,J,Z,M)]+=1
        tag.update(count)
        print(''.join(map(str,sorted(V))),''.join(str(a)+str(b)for a,b in graph),
              ''.join(map(str,gap)),sum(count.values()),sorted(count.items()))
print(ns,sum(tag.values()),sorted(tag.items()))
assert ns==10

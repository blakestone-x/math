"""Eight active vertices, seven centers, weak gap. Python 3."""
from itertools import combinations
from collections import Counter
H=range(8)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%8)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
C=set(range(1,8));J0={pair(i,i+1) for i in range(1,7)}|{(1,7)}


def diagonal(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need
def triples(G):
 for E in combinations([e for e in edges if e not in G],3):
  if not all(diagonal(e,f,G,2) for e in E for f in G):continue
  if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
  yield set(E)

n=7
def word(*v):return ''.join(map(str,v))
def witness(M,J):
    nxt=lambda i:1+(i-1)%7
    for edge in sorted(M):
        if 0 in edge: continue
        for B,Q in (edge,edge[::-1]):
            for s in (1,-1):
                A,P,F=nxt(B-s),nxt(B+s),nxt(Q-s)
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,T in ((P,nxt(P+s)),(F,nxt(F-s))):
                    if T in vertices or pair(K,T) not in J:continue
                    return 'single',word(*vertices),word(K,T)


cnt=Counter()
for G0,N in graphs((),edges):
    if len(G0)==4:continue
    cnt['graphs']+=1
    G=set(G0)
    assert not G&J0 and not any(N[i]&N[j] for i,j in G)
    assert any(len(set(sum(M,())))==6 for M in combinations(G0,3))
    B={tuple(sorted(e&C)) for e in N if len(e&C)==2}
    assert B<=J0
    for gap in sorted(J0):
        if any(len(N[i]&C)<=1 for i in N[0]) and gap!=(1,7):continue
        J=J0-{gap}
        for M in triples(G):
            if not (B&J)<=M:continue
            assert G=={(0,4),(1,4),(2,5),(3,6),(4,7)} and gap==(1,7)
            W=witness(M,J)
            if not W:
                if M=={(3,7),(2,4),(1,5)}:B0,P,A,F,Q,R=4,5,7,1,2,3
                else:
                    assert M=={(3,7),(4,6),(1,5)}
                    B0,P,A,F,Q,R=4,3,1,7,6,5
                z=(B0,P,A,F,Q)
                hh={pair(i,j) for i,j in combinations(z,2)}
                assert hh&G=={pair(B0,F),pair(P,Q),pair(B0,A)}
                assert hh&M=={pair(B0,Q),pair(P,F)}
                assert R not in z and {pair(B0,P),pair(F,Q),pair(Q,R)}<=J
                W='armQ',word(B0,P,F,Q,A),word(Q,R)
            cnt[W[0]]+=1
            print(*(word(*x) for x in sorted(M)),*W)
print(sorted(cnt.items()))
assert cnt==Counter(graphs=80,single=18,armQ=2)


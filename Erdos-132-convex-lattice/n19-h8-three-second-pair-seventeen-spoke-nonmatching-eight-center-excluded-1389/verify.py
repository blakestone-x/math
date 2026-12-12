"""Nonmatching, eight centers and all sites supported. Python 3."""
from itertools import combinations
from collections import Counter
H=range(8)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N):
  yield G,N
 for k,(i,j) in enumerate(tail):
  if len(N[i])>=2 or len(N[j])>=2:continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
def canon(G):return min(tuple(sorted(pair((s*i+k)%8,(s*j+k)%8) for i,j in G)) for s in (-1,1) for k in H)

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
n=8
def word(*v):return ''.join(map(str,v))
def witness(M,J):
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            for s in (1,-1):
                A,P,F=(B-s)%n,(B+s)%n,(Q-s)%n
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,T in ((P,(P+s)%n),(F,(F-s)%n)):
                    if T in vertices or pair(K,T) not in J:continue
                    return 'single',word(*vertices),word(K,T)
    for B in range(n):
        for F in range(n):
            P,Q=(B+1)%n,(F+1)%n
            corners=(B,P,F,Q)
            S,C,E,T=(B-1)%n,(P+1)%n,(F-1)%n,(Q+1)%n
            if len(set(corners+(S,C,E,T)))!=8:continue
            hh={pair(i,j) for i,j in combinations(corners,2)}
            if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q),pair(P,F)}:continue
            if not {pair(S,B),pair(B,P),pair(P,C)}<=J:continue
            if len({pair(E,F),pair(F,Q),pair(Q,T)}&J)<2:continue
            for k in (S,C):
                if all(pair(k,i) not in G|M for i in corners):
                    return 'full',word(B,P,F,Q),word(k)
    for B in H:
        for s in (1,-1):
            P=(B+s)%8
            for F in H:
                Q=(F+s)%8
                for A in H:
                    z=(B,P,A,F,Q)
                    if len(set(z))!=5:continue
                    seq=[(i-B)*s%8 for i in z]
                    if seq!=sorted(seq):continue
                    hh={pair(i,j) for i,j in combinations(z,2)}
                    if hh&G!={pair(B,F),pair(P,Q),pair(B,A)}:continue
                    if hh&M!={pair(B,Q),pair(P,F)}:continue
                    R=(Q+s)%8
                    if R in z or not {pair(B,P),pair(F,Q),pair(Q,R)}<=J:continue
                    return 'arm',word(B,P,F,Q,A),word(Q,R)
    z=(2,1,0,5,4)
    hh={pair(i,j) for i,j in combinations(z,2)}
    if hh&G=={(1,5),(0,4)} and hh&M=={(0,2),(1,4)} and {(1,2),(0,1),(4,5),(0,7)}<=J:
        return 'marked','21054','07'
    return None


total=Counter();types=0
J0={pair(i,(i+1)%8) for i in H}
for G0,N in graphs((),edges):
 if G0!=canon(G0) or len(G0)!=5:continue
 types+=1
 G=set(G0)
 gaps={tuple(sorted(k)) for k in N if len(k)==2}
 assert len(gaps)==2 and gaps<=J0
 print("diameters",*(word(*e) for e in G0),"missing",*(word(*e) for e in sorted(gaps)))
 J=J0-gaps
 stats=Counter()
 for M in triples(G):
  W=witness(M,J)
  assert W
  stats[W[0]]+=1
  print(*(word(*e) for e in sorted(M)),*W)
 print('count',sum(stats.values()),sorted(stats.items()))
 total.update(stats)
print('total',types,sum(total.values()),sorted(total.items()))
assert types==3 and total==Counter(single=63,full=5,arm=6,marked=1)


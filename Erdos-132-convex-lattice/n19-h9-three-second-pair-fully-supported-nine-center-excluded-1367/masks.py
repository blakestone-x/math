"""H=0,...,8 in hull order. Edge words ab denote unordered pairs."""
from itertools import combinations

V=range(9)
pairs=set(combinations(V,2))
def graph(s):
    return {tuple(map(int,e)) for e in s.split()}
def pair(a,b):
    return tuple(sorted((a,b)))
def diagonal(e,f,G,need):
    if set(e)&set(f): return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def candidates(G,C):
    for edges in combinations(sorted(pairs-G),3):
        M=set(edges)
        if not all(diagonal(e,f,G,2) for e in M for f in G):continue
        if any(not diagonal(e,f,G,1) for e,f in combinations(edges,2)):continue
        # Only nonsterile neighbors are forbidden in intermediate positions.
        for i in V:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(j in C and pair(i,j) in M for j in L[1:-1]):break
        else:
            if not any(8 in e for e in G) and sum(8 in e for e in M)>=2:continue
            yield M

n=9
G=graph('04 05 16 27 38')
J0={pair(i,(i+1)%n) for i in range(n) if i!=4}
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
    for s in (1,-1):
        B,P,F,Q,A,R,T=[i*s%9 for i in (0,8,4,3,5,2,7)]
        hh={pair(i,j) for i,j in combinations((B,P,F,Q,A),2)}
        if hh&G!={pair(B,F),pair(P,Q),pair(B,A)} or hh&M!={pair(B,Q),pair(P,F)}:continue
        if not {pair(B,P),pair(F,Q)}<=J:continue
        for kind,K,L in (('armQ',Q,R),('armP',P,T)):
            if pair(K,L) in J:return kind,word(B,P,F,Q,A),word(K,L)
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
    return None

from collections import Counter
total=Counter()
for gap in sorted(J0):
    c=Counter()
    for M in candidates(G,set(range(n))):
        w=witness(M,J0-{gap})
        assert w
        print(word(*gap),*(word(*e) for e in sorted(M)),*w)
        c[w[0]]+=1
    assert sum(c.values())==56
    total.update(c)
    print('gap',word(*gap),sorted(c.items()))
print('total',sorted(total.items()))

"""H=0,...,7 in hull order. Edge words ab denote unordered pairs."""
from itertools import combinations

def graph(s):return {tuple(map(int,e)) for e in s.split()}
def pair(a,b):return tuple(sorted((a,b)))

n=8
G=graph('04 15 26 37')
J0={pair(i,(i+1)%n) for i in range(n)}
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
    return None


from collections import Counter
steps=sorted(pair(i,(i+3)%8) for i in range(8))
for gap,expected in [((7,),(50,6,0)),((7,0),(44,8,4)),((7,1),(30,8,18)),
                     ((7,2),(44,8,4)),((7,3),(50,2,4))]:
    J=J0-{pair(i,(i+1)%8) for i in gap}
    c=Counter()
    print('missing',*(word(*e) for e in sorted(J0-J)))
    for edges in combinations(steps,3):
        w=witness(set(edges),J) or ('residual',)
        c[w[0]]+=1
        print(*(word(*e) for e in edges),*w)
    assert sum(c.values())==56
    assert tuple(c[k] for k in ('single','full','residual'))==expected
    print('summary',sorted(c.items()))


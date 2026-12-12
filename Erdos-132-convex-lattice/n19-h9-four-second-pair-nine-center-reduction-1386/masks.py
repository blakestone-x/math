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

def candidates(G):
    for edges in combinations(sorted(pairs-G),4):
        M=set(edges)
        if not all(diagonal(e,f,G,2) for e in M for f in G):continue
        if any(not diagonal(e,f,G,1) for e,f in combinations(edges,2)):continue
        for i in V:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(pair(i,j) in M for j in L[1:-1]):break
        else:yield M

n=9
J0={pair(i,(i+1)%9) for i in V}
def word(*v):return ''.join(map(str,v))

def first(G,M,J):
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

def cross(e,f):
    a,b=e;c,d=f
    return a<c<b<d or c<a<d<b
def enum(G,tail):
    N=[{a+b-i for a,b in G if i in (a,b)} for i in V]
    if all(N):yield G,N
    for k,e in enumerate(tail):
        if any(len(N[i])>=2 for i in e):continue
        yield from enum(G|{e},[f for f in tail[k+1:] if set(f)&set(e) or cross(e,f)])
def canonical(G):
    return all(sorted(G)<=sorted(pair((i*t+p)%9,(j*t+p)%9) for i,j in G) for p in V for t in (-1,1))

def witness(G,M,J):

    w=first(G,M,J)
    if w:return w
    for B in V:
        for s in (-1,1):
            off=lambda i,d:(i+s*d)%9
            S,P,C=(off(B,k) for k in (-1,1,2))
            for f in range(3,8):
                F,Q,A,R,T=(off(B,k) for k in (f,f+1,f-1,f+2,f+3))
                e={pair(B,F),pair(P,Q)}
                if not e<=G:continue
                marks={pair(B,Q),pair(P,F)}
                if not marks<=M:continue
                if pair(B,P) in J and pair(P,C) in J and pair(S,B) in J:
                    sel=(B,P,F,Q,S,C)
                    h=set(combinations(sorted(sel),2))
                    if len(set(sel))==6 and h&G==e and h&M in (marks,marks|{pair(S,F)},marks|{pair(C,Q)}):
                        for i,j in ((S,off(S,-1)),(C,off(C,1))):
                            if j not in sel and pair(i,j) in J:return 'joint',word(*sel),word(i,j)
                sel=(B,P,F,Q,A)
                h=set(combinations(sorted(sel),2))
                if h&G!=e|{pair(A,B)} or h&M!=marks or pair(F,Q) not in J:continue
                if pair(B,P) in J:
                    for k,l,lbl in ((Q,R,'armQ'),(P,C,'armP')):
                        if l not in sel and pair(k,l) in J:return lbl,word(*sel),word(k,l)
                if R not in sel and T not in sel and pair(Q,R) in J and pair(R,T) in J:
                    h=set(combinations(sorted(sel+(R,)),2))
                    if h&G==e|{pair(A,B)} and h&M in (marks,marks|{pair(R,P)}):return 'wing',word(*sel,R),word(R,T)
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
                for K,T in ((A,(A-s)%n),(Q,(Q+s)%n)):
                    if T in vertices or pair(K,T) not in J:continue
                    return 'side',word(*vertices),word(K,T)
    return ('open',)

from collections import Counter
total=Counter()
for G,N in enum(set(),sorted(pairs)):
    if not canonical(G):continue
    flanks={pair(*v) for v in N if len(v)==2}
    if len(flanks)>3:continue
    assert flanks<=J0
    M0=list(candidates(G))
    print('D',*[word(*e) for e in sorted(G)],'flanks',*[word(*e) for e in sorted(flanks)],'mark sets',len(M0))
    c=Counter()
    for gaps in combinations(sorted(J0-flanks),3-len(flanks)):
        J=J0-flanks-set(gaps)
        for M in M0:
            w=witness(G,M,J)
            print(*(word(*e) for e in sorted(J0-J)),*(word(*e) for e in sorted(M)),*w)
            c[w[0]]+=1
            if w[0]=='open':assert G==graph('04 05 16 27 38')
    total.update(c)
    print('subtotal',sorted(c.items()))
print('total',sum(total.values()),sorted(total.items()))
assert sum(total.values())==2130 and total['open']==88

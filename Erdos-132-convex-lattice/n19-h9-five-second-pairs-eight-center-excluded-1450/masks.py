"""Read the 74 unscreened rows of the previous reduction."""
from itertools import combinations
from collections import Counter
import sys
C=range(8)
H=range(9)
J0={(0,7)}|{(i,i+1) for i in range(7)}
def pair(i,j):return min(i,j),max(i,j)
def parse(s):return {(int(i),int(j)) for i,j in zip(s[::2],s[1::2])}
def ordered(v,s,n=9):
    l=[s*(i-v[0])%n for i in v]
    return l==sorted(set(l))
def letters(v):return ''.join(map(str,v))

def cases(G,M,J):
    def check(v,d,m,optional=set()):
        h=set(combinations(sorted(v),2))
        return len(set(v))==len(v) and G&h==d and m<=M&h<=m|optional
    for B in C:
        for s in [1,-1]:
            A,P,V=((B+k*s)%8 for k in (-1,1,2))
            for F in H:
                for Q in H:
                    v=(B,P,F,Q)
                    if not ordered(v,s):continue
                    D={pair(B,F),pair(P,Q)}
                    m={pair(B,Q)}
                    full=m|{pair(P,F)}
                    if not D<=G or not m<=M:continue
                    if F in C and Q==(F+s)%8 and {pair(B,P),pair(F,Q)}<=J:
                        for chart,K,L,O in [('front',A,B,P),('flip',V,P,B)]:
                            if pair(K,L) not in J:continue
                            if not ordered((A,B,P,F,Q) if L==B else (B,P,V,F,Q),s):continue
                            for U in H:
                                w=(*v,K,U)
                                if check(w,D|{pair(L,U)},m|{pair(K,O)}):
                                    yield chart,w
                    if not full<=M:continue
                    if F in C and Q in C and ordered((A,B,P,F,Q),s) and {pair(A,B),pair(Q,A)}<=J:
                        for U in C:
                            w=(*v,A,U)
                            if not check(w,D|{pair(A,U)},full):continue
                            if not ordered((A,B,P,U,F,Q),s):continue
                            if pair(P,U) in J or pair(U,F) in J:
                                yield 'bridge',w
                    if pair(B,P) not in J:continue
                    if F in C and Q==(F+s)%8:
                        E,R=(F-s)%8,(Q+s)%8
                        if ordered((B,P,E,F,Q,R),s,8) and {pair(E,F),pair(Q,R)}<=J:
                            er=pair(E,R)
                            if er in G|M:
                                allow={pair(B,E),pair(P,R),pair(E,Q),pair(R,F)}
                                for U in H:
                                    w=(*v,E,R,U)
                                    for O in (F,Q):
                                        if check(w,D|{pair(U,O)}|({er}&G),full|({er}&M),allow):
                                            yield 'high',w
                    if pair(A,B) not in J or not ordered((A,B,P,F,Q),s):continue
                    af=pair(A,F)
                    ap=pair(A,P)
                    if Q in C and pair(Q,A) in J and (Q+s)%8==A:
                        for U in H:
                            w=(*v,A,U)
                            for O in (B,Q):
                                if check(w,D|{pair(O,U)},full,{af,ap}):
                                    yield 'tied',w
                    for O in (F,Q):
                        if O not in C:continue
                        for sign in (-1,1):
                            E=(O+sign*s)%8
                            if pair(O,E) not in J:continue
                            w=(*v,A,E)
                            if O==F:
                                if sign==1 and check(w,D,full,{af}):yield 'leg',w
                                if sign==-1 and check(w,D,full|{ap}):yield 'reverseF',w
                            elif sign==-1:
                                if check(w,D|{pair(A,E)},full):yield 'reverseQ',w
                            else:
                                for U in H:
                                    if check((*w,U),D|{pair(Q,U)},full|{af}):yield 'plus',(*w,U)

lines=[l.split() for l in open(sys.argv[1]) if l.strip().endswith(' open')]
assert len(lines)==len(set(map(tuple,lines)))==74
counts=Counter()
for p,g,j,m,_ in lines:
    G,M,J=parse(g),parse(m),J0-parse(j)
    hits=list(cases(G,M,J))
    priority=['high','tied','leg','reverseF','reverseQ','plus','front','flip','bridge']
    k,w=min(hits,key=lambda t:priority.index(t[0])) if hits else ('open',())
    print(p,g,j,m,k,letters(w))
    counts[k]+=1
print('total',sum(counts.values()),sorted(counts.items()))
assert not counts['open']

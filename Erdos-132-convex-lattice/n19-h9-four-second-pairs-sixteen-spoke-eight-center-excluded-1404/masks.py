"""Check all 75 remaining cyclic assignments with T = 8."""
import sys
from collections import Counter
from itertools import combinations
from pathlib import Path

def word(*v):return ''.join(map(str,v))
def pair(a,b):return min(a,b),max(a,b)
def parse(z):return {tuple(map(int,z[i:i+2])) for i in range(0,len(z),2)}
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def tests(G,M,J):
    for s in (1,-1):
        for B in range(9):
            P=(B+s)%9
            for F in range(9):
                Q=(F+s)%9
                if not ordered((B,P,F,Q),s):continue
                D={pair(B,F),pair(P,Q)}
                base={pair(B,Q),pair(P,F)}
                if not D<=G or not base<=M:continue
                if 8 in (B,P):
                    S=(Q+s)%8
                    R=(S+s)%8
                    for V in range(9):
                        v=(B,P,F,Q,V,S)
                        if not ordered((B,P,V,F,Q,S),s) or R in v:continue
                        h=hull(v)
                        if h&G!=D|{pair(B,V)} or h&M not in (base,base|{pair(S,P)}):continue
                        if {pair(F,Q),pair(Q,S),pair(S,R)}<=J:
                            yield 'wing',word(*v),word(S,R)
                    continue
                A,U=(B-s)%8,(P+s)%8
                v=(B,P,F,Q,A,U)
                if ordered((A,B,P,U,F,Q),s):
                    h=hull(v)
                    if h&G==D and h&M in (base,base|{pair(A,F)},base|{pair(U,Q)}) and {pair(A,B),pair(B,P),pair(P,U)}<=J:
                        for i,j in ((A,(A-s)%8),(U,(U+s)%8)):
                            if j not in v and pair(i,j) in J:yield 'joint',word(*v),word(i,j)
                v=(B,P,F,Q,A)
                if not ordered((A,B,P,F,Q),s):continue
                h=hull(v)
                if h&G!=D or h&M not in (base,base|{pair(A,F)}):continue
                if not {pair(A,B),pair(B,P)}<=J:continue
                if Q==8 and U not in v and pair(P,U) in J:
                    for E in range(8):
                        if E not in v and pair(F,E) in J:
                            yield 'gapP',word(*v),word(F,E),word(P,U)
                for K in (F,Q):
                    E=(K-s)%8
                    if K==8 or E in v or pair(E,K) not in J:continue
                    g=hull(v+(E,))
                    if K==F and g&G in (D,D|{pair(E,A)}) and g&M==h&M:
                        yield 'leg',word(*v),word(E,K)
                    if K==Q and F==8 and g&G==D|{pair(E,A)} and g&M==base|{pair(A,F)}:
                        yield 'mirror',word(*v),word(E,K)
    for s in (1,-1):
        for B in range(8):
            P=(B+s)%8
            for F in range(8):
                Q=(F+s)%8
                if not {pair(B,P),pair(F,Q)}<=J:continue
                for lab,U,K,L in (('front',(B-s)%8,B,F),('flip',(P+s)%8,P,Q)):
                    if not ordered((U,B,P,F,Q) if lab=='front' else (B,P,U,F,Q),s):continue
                    v=(B,P,F,Q,U)
                    h=hull(v)
                    if h&G!={pair(B,F),pair(P,Q)}:continue
                    if h&M not in ({pair(B,Q)},{pair(B,Q),pair(U,L)}):continue
                    if pair(U,K) in J:yield lab,word(*v),word(U,K)

def main(path):
    counts=Counter()
    order=('joint','wing','gapP','leg','mirror','flip','front')
    J0={pair(i,(i+1)%8) for i in range(8)}
    seen=set()
    for line in Path(path).read_text().splitlines():
        if not line.endswith(' open'):continue
        typ,g,j,m,_=line.split()
        assert typ in ('111','212') and (g,j,m) not in seen
        seen.add((g,j,m))
        G,M,gaps=map(parse,(g,m,j))
        assert len(G)==5 and len(M)==4 and len(gaps)==2 and gaps<=J0
        cases=list(tests(G,M,J0-gaps))
        assert cases,(g,j,m)
        result=min(cases,key=lambda a:order.index(a[0]))
        print(typ,g,j,m,*result)
        counts[result[0]]+=1
    assert len(seen)==75
    print('assignments',len(seen),sorted(counts.items()))
if __name__=='__main__':main(sys.argv[1])

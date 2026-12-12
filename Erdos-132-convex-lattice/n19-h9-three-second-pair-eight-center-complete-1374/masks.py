"""Classify the active-T open rows of the preceding certificate."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import sys

def pair(a,b):
    return str(min(a,b))+str(max(a,b))

def high(sites,G,M):
    hh={pair(*e) for e in combinations(sites,2)}
    return hh&G,hh&M

def word(*sites):
    return ''.join(map(str,sites))

def witness(G,M,gap):
    J={pair(i,(i+1)%8) for i in range(8)}-{gap}
    for B in range(8):
        for F in range(9):
            P,Q=B+1,(F+1)%9
            if P==8:continue
            S,C=(B-1)%8,(P+1)%8
            sites=(B,P,F,Q,S,C)
            if len(set(sites))!=6:continue
            if not 1<(F-B)%9<(Q-B)%9:continue
            d,m=high(sites,G,M)
            if d!={pair(B,F),pair(P,Q)}:continue
            base={pair(B,Q),pair(P,F)}
            if m not in (base,base|{pair(C,Q)},base|{pair(S,F)}):continue
            if not {pair(S,B),pair(B,P),pair(P,C)}<=J:continue
            for K,L in ((S,(S-1)%8),(C,(C+1)%8)):
                if L not in sites and pair(K,L) in J:
                    return 'joint',word(*sites),word(K,L),''.join(sorted(m-base)) or '-'
    for t in (1,-1):
        for i in range(9):
            B,P,F,Q,A,S,R=[(i+t*z)%9 for z in (0,1,5,6,4,7,8)]
            sites=(B,P,F,Q,A,S)
            if 8 not in (B,P):continue
            d,m=high(sites,G,M)
            if d!={pair(B,F),pair(P,Q),pair(B,A)}:continue
            base={pair(B,Q),pair(P,F)}
            if m not in (base,base|{pair(S,P)}):continue
            if not {pair(F,Q),pair(Q,S),pair(S,R)}<=J:continue
            return 'wing',word(*sites),word(S,R),''.join(sorted(m-base)) or '-'
    raise AssertionError((G,M,gap))

def run(path):
    counts=Counter()
    pending=[]
    for line in Path(path).read_text().splitlines():
        s=line.split()
        if s[0]=='gap' and s[-1]=='open':
            pending.append((s[1],set(s[3:-1])))
        if s[0]=='D':
            G=set(s[1:s.index('gaps')])
            assert len(pending)==int(s[-1])
            if any('8' in e for e in G):
                for gap,M in pending:
                    v=witness(G,M,gap)
                    print(''.join(sorted(G)),gap,''.join(sorted(M)),*v)
                    counts[v[0]]+=1
            pending=[]
    assert not pending and counts=={'joint':22,'wing':8}
    print('active T:',*sorted(counts.items()))
if __name__=='__main__':
    run(sys.argv[1])

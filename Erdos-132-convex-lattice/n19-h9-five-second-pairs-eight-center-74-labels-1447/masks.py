"""Read only the 208 open rows of the preceding 8-center reduction."""
from itertools import combinations
from collections import Counter
import sys

C=range(8)
J0={(0,7)}|{(i,i+1) for i in range(7)}
def pair(i,j):return min(i,j),max(i,j)
def parse(s):return {(int(i),int(j)) for i,j in zip(s[::2],s[1::2])}
def pack(G,k,limit):
    for sub in combinations(G,k):
        V={i for e in sub for i in e}
        if len(V)==2*k and sum(i in V and j in V for i,j in G)<=limit:return True
    return False
def ordered(v,s):
    l=[s*(i-v[0])%8 for i in v]
    return l==sorted(set(l))
def letters(*v):return ''.join(map(str,v))

def pick(G,J,M):
    sparse=pack(G,4,5)
    broad=pack(G,4,7) or pack(G,3,3)
    for B in C:
        for s in [1,-1]:
            A,P=(B-s)%8,(B+s)%8
            if pair(B,P) not in J:continue
            for F in C:
                E,Q,R=((F+k*s)%8 for k in [-1,1,2])
                v=(B,P,F,Q)
                if not ordered(v,s):continue
                baseD={pair(B,F),pair(P,Q)}
                baseM={pair(B,Q),pair(P,F)}
                if not baseD<=G or not baseM<=M:continue
                if sparse and ordered((B,P,E,F,Q,R),s) and {pair(E,F),pair(Q,R)}<=J:
                    w=(*v,E,R)
                    h=set(combinations(sorted(w),2))
                    allow={pair(B,E),pair(P,R)}
                    if not (h&M)-baseM<=allow or h&G!=baseD:continue
                    return 'opp',letters(*w)
                if broad and ordered((A,B,P,F,Q),s) and {pair(A,B),pair(F,Q)}<=J:
                    for L in set(range(9))-set(v)-{A}:
                        w=(*v,A,L)
                        h=set(combinations(sorted(w),2))
                        d=baseD|{pair(B,L)}
                        ap=pair(A,P)
                        if (h&G,h&M) in [(d|{ap},baseM),(d,baseM|{ap})]:
                            return 'short',letters(*w)
    return 'open',''

lines=[l.split() for l in open(sys.argv[1]) if l.strip().endswith(' open')]
assert len(lines)==len(set(tuple(u) for u in lines))==208
counts=Counter()
for p,g,j,m,_ in lines:
    G,M,J=parse(g),parse(m),J0-parse(j)
    k,w=pick(G,J,M)
    if k=='open':
        N=[{a+b-i for a,b in G if i in (a,b)} for i in range(9)]
        assert sorted(map(len,N))==[1]*8+[2]
        assert all(N[i]=={8} for i in N[8])
        assert p in ('111','212')
    counts[p,k]+=1
    print(p,g,j,m,k+((' '+w) if w else ''))
for p in sorted(set(p for p,k in counts)):
    print('profile',p,*[counts[p,k] for k in ('opp','short','open')])

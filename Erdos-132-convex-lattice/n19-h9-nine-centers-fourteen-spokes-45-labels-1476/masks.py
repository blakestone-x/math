"""Certificate assignment for the 72 residual labels."""
import sys
from collections import Counter
from itertools import combinations

H=range(9)
J0={(0,8)}|{(i,i+1) for i in range(8)}

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def hull(v):return set(combinations(sorted(v),2))
def decode(s):return set(zip(map(int,s[::2]),map(int,s[1::2])))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def charts(G,M,J):
    assert any(len(U:={x for e in E for x in e})==8 and sum(i in U and j in U for i,j in G)<=5
               for E in combinations(G,4))
    for s in (-1,1):
        for B in H:
            P=(B+s)%9
            if pair(B,P) not in J:continue
            for F in H:
                Q=(F+s)%9
                for E in H:
                    v=B,P,E,F,Q
                    if not ordered(v,s):continue
                    h=hull(v)
                    D={pair(B,F),pair(P,Q)}
                    if (h&G==D and h&M=={pair(B,Q),pair(P,F),pair(B,E)}
                        and pair(E,F) in J and pair(F,Q) not in J
                        and all(pair(Q,i) not in J for i in (B,P,E))
                        and any(E in e and not set(e)<=set(v) for e in G)):
                        yield 'marked',word(*v)
                    if pair(F,Q) not in J:continue
                    if any(pair(E,i) in J for i in (B,P,F,Q)):continue
                    if h&G==D|{pair(B,E)} and h&M=={pair(B,Q)}:
                        yield 'halfD',word(*v)
                    if h&G==D and h&M=={pair(B,Q),pair(B,E)}:
                        yield 'halfU',word(*v)
    if G!=decode('0405162738'):return
    for s in (-1,1):
        B,P,U,E,F,Q,T=(s*i%9 for i in (0,1,3,4,5,6,8))
        v=B,P,U,E,F,Q,T
        if hull(v)&M!={pair(B,Q),pair(P,F),pair(B,U),pair(T,E)}:continue
        if pair(F,Q) not in J:continue
        if pair(U,E) in J:yield 'fork0',word(*v)
        if pair(B,T) in J:yield 'fork1',word(*v)

rows=[tuple(line.split()[:3]) for line in open(sys.argv[1]) if line.endswith(' open\n')]
assert len(rows)==len(set(rows))==72
stats=Counter()
for g,j,m in rows:
    G=decode(g);M=decode(m);J=J0-decode(j)
    hit=min(charts(G,M,J),key=lambda t:['marked','halfD','halfU','fork0','fork1'].index(t[0]),default=('open',))
    assert hit[0]!='open'
    if hit[0]=='fork0':
        B,P,U,E,F,Q,T=map(int,hit[1])
        assert not any(T in e and set(e)<=set((B,P,U,E,F,Q,T)) for e in J)
    print(g,j,m,*hit,*(['open'] if hit[0]=='marked' else []))
    stats[hit[0]]+=1
print('total',sorted(stats.items()))

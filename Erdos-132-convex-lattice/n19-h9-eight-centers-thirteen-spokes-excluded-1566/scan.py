"""Read --open labels after the seventh-letter chart; third field is occupied pairs."""
from itertools import combinations
from collections import Counter
import sys

def pair(i,j):return min(i,j),max(i,j)
def decode(s):return set(zip(map(int,s[::2]),map(int,s[1::2])))
def hull(v):return set(combinations(sorted(v),2))
def word(v):return ''.join(map(str,v))
def ordered(v,s):
    t=[s*(i-v[0])%9 for i in v]
    return t==sorted(set(t))

def matching(G):
    for E in combinations(sorted(G),4):
        V={i for e in E for i in e}
        if len(V)==8 and len(hull(V)&G)==4:return True
    return False

def choose(G,J,M):
    if G==decode('0405152627373848') and J==decode('071256'):
        for k,m in enumerate(('03141628364758','03142528364758')):
            if M==decode(m):return 'path'+str(k),'150483726'
    assert matching(G)
    for B,P in sorted(J|{e[::-1] for e in J}):
        s=1 if (P-B)%8==1 else -1
        for Y,F in sorted(J|{e[::-1] for e in J}):
            if pair(B,F) not in G:continue
            for Q in sorted({sum(e)-P for e in G if P in e}):
                for K,R in sorted(G|{e[::-1] for e in G}):
                    v=B,P,K,Y,F,Q,R
                    if not ordered(v,s):continue
                    D={pair(B,F),pair(P,Q),pair(K,R)}
                    U={pair(B,Q),pair(P,F),pair(P,R),pair(K,Q)}
                    if G&hull(v)!=D:continue
                    if M&hull(v)==U|{pair(Y,R)}:return 'chain0',word(v)
                    if pair(K,Y) not in J:continue
                    for A in range(9):
                        w=(*v,A)
                        if not ordered(w,s):continue
                        if G&hull(w)!=D|{pair(Y,A)}:continue
                        if M&hull(w)==U|{pair(K,A),pair(F,A)}:return 'chain1',word(w)
    raise AssertionError((G,J,M))

seen=set()
hist=Counter()
for line in sys.stdin:
    fields=line.split()
    if len(fields)!=6 or fields[4:]!=['open','-']:continue
    p,g,j,m=fields[:4]
    assert (g,j,m) not in seen
    seen.add((g,j,m))
    G,J,M=map(decode,(g,j,m))
    mode,w=choose(G,J,M)
    print(p,g,j,m,mode,w)
    hist[mode]+=1
assert hist=={'chain0':8,'chain1':4,'path0':1,'path1':1}
print('tests',sorted(hist.items()))

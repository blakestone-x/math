"""Read the --open receipt of 1512 from stdin."""
import sys
from itertools import combinations
from collections import Counter
C=set(range(8))
J0={(0,7)}|{(a,a+1) for a in range(7)}
def word(*v):return ''.join(map(str,v))
def pair(x,y):return min(x,y),max(x,y)
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    z=[s*(i-v[0])%9 for i in v]
    return z==sorted(set(z))
def decode(s):return set(zip(map(int,s[::2]),map(int,s[1::2])))
def clipped(G,n):
    for edges in combinations(G,4):
        verts={i for e in edges for i in e}
        if len(verts)==8 and len(G&hull(verts))<=n:return True
    return False
def words(G,J,M):
    N=[{sum(e)-x for e in G if x in e} for x in range(9)]
    if not clipped(G,5):return
    path=sorted(map(len,N))==[1]*8+[2]
    for a,b in sorted(J):
        for B,P in ((a,b),(b,a)):
            s=1 if (P-B)%8==1 else -1
            for F in sorted(N[B]):
                for Q in sorted(N[P]):
                    u=B,P,F,Q
                    if not ordered(u,s):continue
                    base={pair(B,F),pair(P,Q)}
                    if G&hull(u)!=base or pair(B,Q) not in M:continue
                    if pair(P,F) not in M:
                        if pair(F,Q) not in J:continue
                        for E in sorted(C-set(u)):
                            v=B,P,E,F,Q
                            if not ordered(v,s):continue
                            if any(pair(E,c) in G|M for c in (P,F,Q)):continue
                            if any(pair(E,c) in J for c in u):continue
                            if pair(B,E) in G|M:
                                yield ('halfD' if pair(B,E) in G else 'halfU'),word(*v)
                        continue
                    if (Q-F)*s%9!=1:continue
                    for K,R in sorted(G|{(v,u) for u,v in G}):
                        v=B,P,K,F,Q,R
                        if not ordered(v,s):continue
                        h=hull(v)
                        if G&h!=base|{pair(K,R)}:continue
                        if M&h!={pair(B,Q),pair(P,F),pair(P,R),pair(K,Q)}:continue
                        if (path and (K-P)*s%9==1 and pair(Q,R) in J
                            and F in C and not any(F in e for e in J&h)):
                            yield 'across',word(*v)
                        if not {F,Q,K}<=C:continue
                        if J&h=={pair(B,P),pair(P,K)}:
                            yield 'new2',word(*v)
                        if J&h=={pair(B,P)} and (path or clipped(G,4)):
                            yield 'new3',word(*v)

def run():
    counts=Counter()
    before=Counter()
    after=Counter()
    for line in sys.stdin:
        a=line.split()
        if len(a)!=6 or a[4:]!=['open','-']:continue
        p,g,j,m=a[:4]
        G,J,M=decode(g),J0-decode(j),decode(m)
        assert (len(G)>=4 and len(J)==4 and 6<=len(M)<=8)
        before[len(M)]+=1
        t,w=next(words(G,J,M),('open','-'))
        if t=='open':after[len(M)]+=1
        if '--ledger' in sys.argv or '--open' in sys.argv and t=='open':
            print(p,g,j,m,t,w)
        counts[t]+=1
    assert before=={6:1666,7:120,8:4} and after[8]==0
    print('input',sum(before.values()),sorted(before.items()))
    print('tests',sorted(counts.items()))
    print('remaining',sum(after.values()),sorted(after.items()))
if __name__=='__main__':run()

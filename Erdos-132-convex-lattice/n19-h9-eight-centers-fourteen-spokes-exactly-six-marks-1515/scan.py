"""Read the --open receipt of 1513 from stdin."""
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
    path=sorted(map(len,N))==[1]*8+[2]
    for B,P in sorted(J|{(b,a) for a,b in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]):
            for Q in sorted(N[P]):
                if (Q-F)*s%9!=1:continue
                for K,R in sorted(G|{(a,b) for b,a in G}):
                    v=B,P,K,F,Q,R
                    if not ordered(v,s):continue
                    h=hull(v)
                    if G&h!={pair(B,F),pair(P,Q),pair(K,R)}:continue
                    if M&h!={pair(B,Q),pair(P,F),pair(P,R),pair(K,Q)}:continue
                    occupied=J&h
                    bp,qr=pair(B,P),pair(Q,R)
                    if occupied=={bp,qr} and clipped(G,4) and {F,K}<=C:
                        yield 'mode0',word(*v)
                    if not path:continue
                    if occupied=={bp,qr,pair(K,F)} and (K-P)*s%9==1:
                        for a in sorted(N[K]-set(v)):
                            if not any(pair(a,i) in G|M for i in (B,P,F,Q,R)):
                                yield 'mode1',word(*v,a)
                    if occupied=={bp,pair(P,K)} and (R-Q)*s%9==1 and {F,R}<=C:
                        yield 'mode2',word(*v)
                    if occupied=={bp} and {Q,K,R}<=C:
                        yield 'mode3',word(*v)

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
        counts[len(M),t]+=1
    assert before=={6:1016,7:32} and after=={6:928}
    print('input',sum(before.values()),sorted(before.items()))
    print('tests',sorted(counts.items()))
    print('remaining',sum(after.values()),sorted(after.items()))
if __name__=='__main__':run()

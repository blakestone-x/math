"""Read the --open receipt of 1531 from stdin."""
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

def induced(G,r):
    for D in combinations(sorted(G),4):
        v={x for e in D for x in e}
        if len(v)==8 and len(G&hull(v))<=r:return True
    return False


def words(G,J,M):
    if not induced(G,4):return
    N=[{sum(e)-x for e in G if x in e} for x in range(9)]
    for B,P in sorted(J|{(b,a) for a,b in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]):
            for Q in sorted(N[P]):
                for K,R in sorted(G|{(b,a) for a,b in G}):
                    v=B,P,K,F,Q,R
                    if not ordered(v,s):continue
                    diam={pair(B,F),pair(P,Q),pair(K,R)}
                    unit={pair(B,Q),pair(P,F),pair(P,R),pair(K,Q)}
                    if G&hull(v)!=diam or M&hull(v)!=unit:continue
                    if pair(K,F) in J:
                        for W in sorted(N[F]-set(v)):
                            if all(pair(W,i) not in G|M for i in v if i!=F):
                                yield 'mode0',word(*v,W)
                    for Y in sorted(C-set(v)):
                        if not ordered((*v,Y),s) or pair(R,Y) not in J:continue
                        h=hull((*v,Y))
                        if G&h!=diam:continue
                        if M&h==unit|{pair(F,Y)}:yield 'mode2',word(*v,Y)
                        if M&h!=unit|{pair(F,Y),pair(K,Y)}:continue
                        for W in sorted(N[Y]-set(v)):
                            if all(pair(W,i) not in G|M for i in v):
                                yield 'mode1',word(*v,Y,W)
def run():
    counts=Counter()
    before=Counter()
    after=Counter()
    for line in sys.stdin:
        a=line.split()
        if len(a)!=6 or a[4:]!=['open','-']:continue
        p,g,j,m=a[:4]
        G,J,M=decode(g),J0-decode(j),decode(m)
        assert (len(G)>=4 and len(J)==4 and len(M)==6)
        before[len(M)]+=1
        t,w=next(words(G,J,M),('open','-'))
        if t=='open':after[len(M)]+=1
        if '--ledger' in sys.argv or '--open' in sys.argv and t=='open':
            print(p,g,j,m,t,w)
        counts[len(M),t]+=1
    assert before=={6:39} and after=={6:21}
    print('input',sum(before.values()),sorted(before.items()))
    print('tests',sorted(counts.items()))
    print('remaining',sum(after.values()),sorted(after.items()))
if __name__=='__main__':run()

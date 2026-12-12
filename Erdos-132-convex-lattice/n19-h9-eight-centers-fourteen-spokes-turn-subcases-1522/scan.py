"""Read the --open receipt of 1518 from stdin."""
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

def packed(G,N):
    for D in combinations(sorted(G),4):
        v={x for e in D for x in e}
        if len(v)==8 and len(G&hull(v))<=6:return True
    return len(G)>=5 and all(len(n)<=2 for n in N) and all(
            min(len(N[a]),len(N[b]))==1 for a,b in G)

def words(G,J,M):
    N=[{sum(e)-x for e in G if x in e} for x in range(9)]
    if not packed(G,N):return
    for B,P in sorted(J|{(b,a) for a,b in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]&C):
            E=(F-s)%8
            if pair(E,F) not in J:continue
            for Q in sorted(N[P]):
                for R in sorted(N[E]):
                    v=B,P,E,F,Q,R
                    if not ordered(v,s):continue
                    h=hull(v)
                    if G&h!={pair(B,F),pair(P,Q),pair(E,R)}:continue
                    base={pair(B,Q),pair(P,F),pair(B,E)}
                    if M&h==base:yield 'low',word(*v)
                    if M&h!=base|{pair(F,R)}:continue
                    for S,t in ((Q,'Q'),(P,'P')):
                        for K in sorted(N[S]-set(v)):
                            if any(pair(K,x) in G|M for x in v if x!=S):continue
                            yield 'full'+t,word(*v,K)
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
    assert before=={6:487} and after=={6:172}
    print('input',sum(before.values()),sorted(before.items()))
    print('tests',sorted(counts.items()))
    print('remaining',sum(after.values()),sorted(after.items()))
if __name__=='__main__':run()

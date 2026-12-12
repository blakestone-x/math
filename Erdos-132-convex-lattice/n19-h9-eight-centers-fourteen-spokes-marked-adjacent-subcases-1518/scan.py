"""Read the --open receipt of 1515 from stdin."""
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

def words(G,J,M):
    N=[{sum(e)-x for e in G if x in e} for x in range(9)]
    for B,P in sorted(J|{(b,a) for a,b in J}):
        s=1 if (P-B)%8==1 else -1
        A=(B-s)%8
        if pair(A,B) not in J:continue
        for F in sorted(N[B]&C):
            for Q in sorted(N[P]):
                v=A,B,P,F,Q
                if not ordered(v,s):continue
                h=hull(v)
                if G&h!={pair(B,F),pair(P,Q)}:continue
                if any(F in e for e in J&h):continue
                base={pair(B,Q),pair(P,F)}
                for i,extra in enumerate(([pair(A,P)],[pair(A,F)],[pair(A,P),pair(A,F)])):
                    if M&h!=base|set(extra):continue
                    if i!=1 and (Q not in C or any(Q in e and A not in e for e in J&h)):continue
                    if i==2 and pair(A,Q) in J:continue
                    if i==0 and pair(A,Q) in J:i=3
                    yield "mode"+str(i),word(*v)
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
    assert before=={6:928} and after=={6:487}
    print('input',sum(before.values()),sorted(before.items()))
    print('tests',sorted(counts.items()))
    print('remaining',sum(after.values()),sorted(after.items()))
if __name__=='__main__':run()

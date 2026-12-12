"""Read the --open receipt of 1525 from stdin."""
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

def induced(G,r):
    for D in combinations(sorted(G),4):
        v={x for e in D for x in e}
        if len(v)==8 and len(G&hull(v))<=r:return True
    return False

def words(G,J,M):
    N=[{sum(e)-x for e in G if x in e} for x in range(9)]
    for B,P in sorted(J|{(b,a) for a,b in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]):
            for Q in sorted(N[P]):
                v=B,P,F,Q
                if not ordered(v,s):continue
                base={pair(B,Q),pair(P,F)}
                diam={pair(B,F),pair(P,Q)}
                if M&hull(v)!=base or G&hull(v)!=diam:continue
                A=(B-s)%8
                if pair(A,B) in J:
                    for K in sorted(N[A]):
                        w=A,B,P,K,F,Q
                        if not ordered(w,s) or G&hull(w)!=diam|{pair(A,K)}:continue
                        if M&hull(w)==base|{pair(A,F)} and induced(G,5):
                            yield 'AF',word(*w)
                        if M&hull(w)!=base|{pair(A,P),pair(K,Q)} or not induced(G,6):continue
                        for V in sorted(N[A]-set(w)):
                            if any(pair(V,x) in M|G for x in (K,P,F,Q)):continue
                            yield 'AP',word(*w,V)
                if F not in C or Q not in C:continue
                E,R=(F-s)%8,(Q+s)%8
                w=B,P,E,F,Q,R
                if not ordered(w,s) or not {pair(E,F),pair(Q,R)}<=J:continue
                h=hull(w);er=pair(E,R)
                if G&h==diam and M&h==base|{er} and induced(G,4):
                    yield 'outer0',word(*w)
                opt={pair(E,Q),pair(F,R)}
                if G&h==diam|{er} and (M&h)-opt==base and induced(G,4):
                    for S in (F,Q,E,R):
                        for U in sorted(N[S]-set(w)):
                            ignore={E:F,R:Q}.get(S)
                            if any(pair(U,x) in M|G for x in w if x not in {S,ignore}):continue
                            yield 'outer1',word(*w,U)
                if M&h==base|{er} and (G&h)-opt==diam and len(G&h&opt)==1 and packed(G,N):
                    yield 'outer2',word(*w)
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
    assert before=={6:115} and after=={6:55}
    print('input',sum(before.values()),sorted(before.items()))
    print('tests',sorted(counts.items()))
    print('remaining',sum(after.values()),sorted(after.items()))
if __name__=='__main__':run()

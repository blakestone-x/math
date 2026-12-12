"""Read the --open receipt of 1534 from stdin."""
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



# Complete induced high-pair data; no assumption on the remaining hull letters.
def exact(G,M,v,dd,hh):
    assert len(set(v))==len(v)
    return G&hull(v)=={pair(*e) for e in dd} and M&hull(v)=={pair(*e) for e in hh}

def words(G,J,M):
    from itertools import permutations
    if not induced(G,5):return
    N=[{sum(e)-x for e in G if x in e} for x in range(9)]
    if not N[8]:
        S=[x for x in C if pair(x,8) in M]
        if len(S)==2 and pair(*S) in J0-J:
            A=J|{pair(*S)}
            for B in sorted(C):
                for s in (1,-1):
                    P=(B+s)%8
                    for F in sorted(C):
                        E,Q,R=[(F+i*s)%8 for i in (-1,1,2)]
                        v=B,P,E,F,Q,R
                        if not ordered(v,s):continue
                        if not {pair(B,P),pair(E,F),pair(Q,R)}<=A:continue
                        opt={pair(B,E),pair(P,R)}&M
                        if exact(G,M,v,[(B,F),(P,Q)],[(B,Q),(P,F),*opt]):
                            yield 'opposite',word(B,P,F,Q,E,R)
    for B,P in sorted(J|{(b,a) for a,b in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]&C):
            for Q in sorted(N[P]):
                if not ordered((B,P,F,Q),s):continue
                for mode in (0,1):
                    if mode and not induced(G,4):continue
                    E=(F+(1 if mode else -1)*s)%8
                    if E in (B,P,F,Q) or pair(E,F) not in J:continue
                    for U in sorted(N[E]-{B,P,F,Q}):
                        if not ordered((Q,E,U) if mode else (E,F,U),s):continue
                        for W in sorted(set(range(9))-{B,P,F,Q,E,U}):
                            v=B,P,F,Q,E,W,U
                            for S in ([F] if mode else [P,Q]):
                                if exact(G,M,v,[(B,F),(P,Q),(E,U),(S,W)],
                                         [(B,Q),(P,F),(Q if mode else F,U)]):
                                    yield 'wing'+str(mode),word(*v)
    if not induced(G,4):return
    for B,P,K,V,U,F,Q,R in permutations(range(9),8):
        if not ({pair(K,V),pair(U,F)}<=J):continue
        v=B,P,K,V,U,F,Q,R
        if not any(ordered(v,s) for s in (1,-1)):continue
        if exact(G,M,v,[(B,F),(P,Q),(K,R)],
                 [(B,Q),(P,F),(P,R),(K,Q),(B,U),(R,V)]):
            yield 'arms',word(*v)
def run():
    counts=Counter()
    seen=set()
    for line in sys.stdin:
        a=line.split()
        if len(a)!=6 or a[4:]!=['open','-']:continue
        p,g,j,m=a[:4]
        G,J,M=decode(g),J0-decode(j),decode(m)
        assert len(G)>=4 and len(J)==4 and len(M)==6
        assert (g,j,m) not in seen
        seen.add((g,j,m))
        t,w=next(words(G,J,M),('open','-'))
        print(p,g,j,m,t,w)
        counts[t]+=1
    assert len(seen)==21 and not counts['open']
    print('tests',sorted(counts.items()))
if __name__=='__main__':run()

"""Read the 47-label --open census after the equilateral tests."""
from collections import Counter
from itertools import combinations
import sys

def pair(i,j):return min(i,j),max(i,j)
def decode(s):return set(zip(map(int,s[::2]),map(int,s[1::2])))
def word(*v):return ''.join(map(str,v))
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    t=[s*(i-v[0])%9 for i in v]
    return t==sorted(set(t))

def packed(G,N):
    for D in combinations(sorted(G),4):
        v={x for e in D for x in e}
        if len(v)==8 and len(G&hull(v))<=6:return True
    return len(G)>=5 and all(len(n)<=2 for n in N) and all(
        min(len(N[a]),len(N[b]))==1 for a,b in G)

def words(G,J,M):
    H=set(range(9))
    N=[{sum(e)-i for e in G if i in e} for i in range(9)]
    if not packed(G,N):return
    for B,P in sorted(J|{e[::-1] for e in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]):
            for Q in sorted(N[P]):
                for K,R in sorted(G|{e[::-1] for e in G}):
                    v=B,P,K,F,Q,R
                    if not ordered(v,s):continue
                    if G&hull(v)!={pair(B,F),pair(P,Q),pair(K,R)}:continue
                    if M&hull(v)!={pair(B,Q),pair(P,F),pair(K,Q),pair(P,R)}:continue
                    for Y in sorted(H-set(v)):
                        u=(*v,Y)
                        def available(S):
                            return S!=8 and not any(S in e for e in J&hull(u))
                        for mode,(A,E) in enumerate(((K,F),(R,B))):
                            if not ordered((A,E,Y),s):continue
                            if not all(pair(Y,c) in G|M for c in (A,E)):continue
                            if any(pair(Y,c) in G|M for c in v if c not in (A,E)):continue
                            if all(pair(Y,c) in G for c in (A,E)):continue
                            sign=int(pair(Y,A) in G)-int(pair(Y,E) in G)
                            if sign:
                                if sign<0 or any(map(available,(K,F))):
                                    yield (mode,sign,2,0),word(*u)
                                continue
                            for W in sorted(N[Y]-set(u)):
                                for cen in ((2,3) if mode else (5,)):
                                    C=v[cen]
                                    if not ordered((C,Y,W),s if cen!=3 else -s):continue
                                    if pair(W,C) not in G|M:continue
                                    if any(pair(W,c) in G|M for c in v if c!=C):continue
                                    if pair(W,C) in G:
                                        if any(map(available,(K,F,Q))):
                                            yield (mode,sign,cen,1),word(*u,W)
                                    elif cen!=3:
                                        L,H0=(Q,R) if mode else (P,K)
                                        Z,=H-set(u)-{W}
                                        if not ordered((L,H0,Z),s):continue
                                        if N[Z]=={L,H0} and not any(Z in e for e in M):
                                            yield (mode,sign,cen,0),word(*u,W,Z)

def run():
    hist=Counter()
    left=Counter()
    seen=set()
    for line in sys.stdin:
        t=line.split()
        if len(t)!=6 or t[4:]!=['open','-']:continue
        p,g,j,m=t[:4]
        assert (g,j,m) not in seen
        seen.add((g,j,m))
        G,J,M=map(decode,(g,j,m))
        assert len(M)==7 and len(J)==3
        z=next(words(G,J,M),None)
        if z:
            mode,w=z
            hist[mode]+=1
            if '--ledger' in sys.argv:print(p,g,j,m,*mode,w)
        else:
            left[p]+=1
            if '--ledger' in sys.argv or '--open' in sys.argv:print(*t)
    print('input',len(seen))
    for k,n in sorted(hist.items()):print(*k,n)
    print('remaining',sum(left.values()),sorted(left.items()))
    assert len(seen)==47 and sum(left.values())==14
if __name__=='__main__':run()

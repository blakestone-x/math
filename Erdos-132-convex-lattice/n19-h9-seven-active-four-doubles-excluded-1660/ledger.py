"""Four nonvertex junctions; check the explicit witness table."""
from collections import Counter
from itertools import combinations
import sys

C=(1,2,3,5,6,7,8)
H=tuple(range(9))
def edge(i,j):return tuple(sorted((i,j)))
def pairs(v):return set(combinations(sorted(v),2))
def read(w):return {edge(int(i),int(j)) for i,j in zip(w[::2],w[1::2])}
def show(g):return ''.join(str(i)+str(j) for i,j in sorted(g))
def flip(t):return {edge((4-i)%9,(4-j)%9) for i,j in t}

def allowed(a,b,need,G):
    if set(a)&set(b):return True
    i,j,k,l=sorted(a+b)
    diag={(i,k),(j,l)}
    return a in diag or len(G&diag)>=need

def select(p,M):
    if p==1:
        if read('1726')<=M:return 'D','12567',''
        if (1,7) in M:return 'single','87621','23'
        if (2,6) in M:return 'single','32176','78'
        if read('2837')<=M:
            return 'full',('78236' if read('1448')<=M else '23785'),''
        if (2,8) in M:return 'single','12378','76'
        return 'single','67823','21'
    assert p==2
    if read('1625')<=M:return 'D','21765',''
    if read('2837')<=M:return 'D','23678',''
    assert read('1448')<=M
    if (2,5) in M:return 'single','32165','18'
    if (2,8) in M:return 'front','18732','26'
    return 'single','81256','23'

def check(G,M,J,tag,w,z):
    a,b,c,d,k=map(int,w)
    order=list(map(int,w[:4] if tag=='full' else w))
    step,=[s for s in (1,-1) if [(s*(u-order[0]))%9 for u in order]
           ==sorted(set((s*(u-order[0]))%9 for u in order))]
    def succ(i,n=1):return C[(C.index(i)+n*step)%7]
    aug=set(J)
    if w=='23785':
        assert read('0305')<=M
        aug.add((3,5))
    if w in ('78236','32165','18732','81256'):
        assert read('1448')<=M
        aug.add((1,8))
    assert len(aug-J)<=1 and not aug&(G|M)
    if tag in ('single','front'):
        A,B,P,F,Q=a,b,c,d,k
        h=pairs(order)
        assert h&G=={edge(B,F),edge(P,Q)}
        assert h&M in ({edge(B,Q)},{edge(B,Q),edge(A,F)})
        assert B==succ(A) and P==succ(B) and Q==succ(F)
        assert {edge(A,B),edge(B,P),edge(F,Q)}<=aug
        i,j=map(int,z)
        assert j not in order
        if tag=='single':
            assert (i,j) in ((P,succ(P)),(F,succ(F,-1))) and edge(i,j) in aug
        else:
            assert i==Q and edge(i,j) in G and edge(j,P) not in G|M
    elif tag=='D':
        B,P,E,F,Q=a,b,c,d,k
        h=pairs(order)
        assert h&G=={edge(B,F),edge(P,Q),edge(B,E)}
        assert h&M=={edge(B,Q),edge(P,F)}
        assert {edge(B,P),edge(F,Q)}<=J
        assert all(edge(E,u) not in J for u in (B,P,F,Q))
    else:
        assert tag=='full'
        B,P,F,Q=a,b,c,d
        h=pairs(order)
        assert h&G=={edge(B,F),edge(P,Q)}
        assert h&M=={edge(B,Q),edge(P,F)}
        assert P==succ(B) and Q==succ(F)
        S,U,E,R=succ(B,-1),succ(P),succ(F,-1),succ(Q)
        assert not set(order)&{S,U,E,R} and k in {S,U}-{E,R}
        assert all(edge(k,i) not in G|M for i in order)
        first={edge(S,B),edge(B,P),edge(P,U)}
        second={edge(E,F),edge(F,Q),edge(Q,R)}
        assert not first&second and first<=aug and len(second&aug)>=2
        assert len(aug)==5
    return show(aug-J) or '-'

totals=Counter()
for p,d,j in [(1,'15162738','12236778'),(2,'15262738','12235678'),(3,'15263738','12235667')]:
    G,J=read(d),read(j)
    opts=[q for q in sorted(pairs(H)-G-{(0,4)})
          if all(allowed(q,u,2,G) for u in G) and allowed(q,(0,4),1,G)]
    assert len(opts)==8
    for e in (6,7):
        counts=Counter()
        for marks in combinations(opts,e-1):
            original=set(marks)|{(0,4)}
            rev=p==3 or (p==2 and (not read('1448')<=original
                        or original & pairs(C)=={(3,7)}))
            g,m,t=(flip(u) if rev else u for u in (G,original,J))
            tag,w,z=select(1 if p==3 else p,m)
            add=check(g,m,t,tag,w,z)
            if '--ledger' in sys.argv:
                print(d,show(original),j,int(rev),tag,w,z or '-',add)
            counts[tag]+=1
            totals[tag]+=1
        print('pivot',p,'e',e,'labels',sum(counts.values()),sorted(counts.items()))
print('total',sum(totals.values()),sorted(totals.items()))

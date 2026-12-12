"""Seven-active, all centers: classify all three-double labels."""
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

words='12567 21765 23678 32876 65321 78123 12367 12378 32165 32176 56723 67823 76521 87621 53276 81267 53287 18732 35612'.split()
def local(G,M,J,aug):
    for w in words:
        order=list(map(int,w))
        step,=[s for s in (1,-1) if [(s*(u-order[0]))%9 for u in order]
               ==sorted(set((s*(u-order[0]))%9 for u in order))]
        def succ(i,n=1):return C[(C.index(i)+n*step)%7]
        h=pairs(order)
        B,P,E,F,Q=order
        D={edge(B,F),edge(P,Q)}
        marks={edge(B,Q),edge(P,F)}
        BE=edge(B,E)
        if {edge(B,P),edge(F,Q)}<=J:
            if h&G==D|{BE} and h&M==marks and all(edge(E,i) not in J for i in (B,P,F,Q)):
                yield 'D',w,'-'
            if h&G==D and h&M==marks|{BE}:
                if edge(E,F) in J:
                    yield 'EF',w,'-'
                if all(edge(E,i) not in J for i in (B,P,F,Q)):
                    yield 'unit',w,'-'
        A,B,P,F,Q=order
        D={edge(B,F),edge(P,Q)}
        marks={edge(B,Q),edge(P,F)}
        if h&G!=D or not {edge(A,B),edge(B,P)}<=aug:continue
        assert succ(A)==B and succ(B)==P
        if all(edge(F,i) not in J for i in (A,B,P,Q)):
            if h&M==marks|{edge(A,F)}:
                yield 'af',w,'-'
            if h&M==marks|{edge(A,P)} and edge(A,Q) in J:
                yield 'aq',w,'-'
        if edge(F,Q) not in aug or h&M not in ({edge(B,Q)},{edge(B,Q),edge(A,F)}):continue
        assert succ(F)==Q
        for i,j in ((P,succ(P)),(F,succ(F,-1)),(A,succ(A,-1)),(Q,succ(Q))):
            if j not in order and edge(i,j) in aug:
                yield 'single' if i in (P,F) else 'side',w,str(i)+str(j)
        for j in C:
            if j not in order and edge(j,Q) in G and edge(j,P) not in G|M:
                yield 'front',w,str(Q)+str(j)

def classify(G,M,J):
    assert not J&(G|M)
    if read('03051448')<=M:return 'reciprocal','-','-','-'
    aug=set(J)
    if read('0305')<=M:aug.add((3,5))
    if read('1448')<=M:aug.add((1,8))
    assert not aug&(M|G) and len(aug-J)<=1
    for actual in (J,aug):
        for tag,w,z in local(G,M,J,actual):
            return tag,w,z,show(actual-J) or '-'
    for refl in (False,True):
        g,m,t=(flip(a) if refl else a for a in (G,M,J))
        if g!=read('15262738') or not read('1625')<=m:continue
        assert t in (read('122378'),read('235678'))
        assert m & pairs(C) in (read('162537'),read('162528'))
        return 'turn',str(int(refl)),str(int((2,8) in m)),str(int((5,6) in t))
    raise AssertionError((G,M,J))

totals=Counter()
charts=Counter()
for p,d,j in [(1,'15162738','12236778'),(2,'15262738','12235678'),(3,'15263738','12235667')]:
    G,slots=read(d),read(j)
    opts=[q for q in sorted(pairs(H)-G-{(0,4)})
          if all(allowed(q,u,2,G) for u in G) and allowed(q,(0,4),1,G)]
    assert len(opts)==8
    counts=Counter()
    for marks in combinations(opts,6):
        M=set(marks)|{(0,4)}
        for J0 in combinations(sorted(slots),3):
            J=set(J0)
            tag,w,z,added=classify(G,M,J)
            if '--ledger' in sys.argv:print(d,show(M),show(J),tag,w,z,added)
            counts[tag]+=1
            totals[tag]+=1
            if tag=='turn':charts[z,added]+=1
    print('pivot',p,'labels',sum(counts.values()),sorted(counts.items()))
print('total',sum(totals.values()),sorted(totals.items()))
print('fresh chart (kind,mode)',sorted(charts.items()))
assert sum(totals.values())==336 and totals['turn']==20 and totals['reciprocal']==72

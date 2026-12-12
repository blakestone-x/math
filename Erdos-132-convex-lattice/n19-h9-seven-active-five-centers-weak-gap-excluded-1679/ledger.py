"""Seven-active, five centers: classify all three-double labels."""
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

def classify(G,M,J,T):
    assert not J&(G|M)
    if read('03051448')<=M:
        assert 2 not in T
        assert any(e in J for e in read('1223'))
        return 'reciprocal','-','-','-'
    aug=set(J)
    if read('0305')<=M:aug.add((3,5))
    if read('1448')<=M:aug.add((1,8))
    assert not aug&(M|G) and len(aug-J)<=1
    for actual in (J,aug):
        for tag,w,z in local(G,M,J,actual):
            if tag in ('D','unit') and int(w[2]) in T:continue
            if tag in ('af','aq') and int(w[3]) in T:continue
            return tag,w,z,show(actual-J) or '-'
    for refl in (False,True):
        g,m,t=(flip(a) if refl else a for a in (G,M,J))
        if g!=read('15262738') or not read('1625')<=m:continue

        if t in (read('122378'),read('235678')) and m & pairs(C) in (read('162537'),read('162528')):
            return 'turn',str(int(refl)),str(int((2,8) in m)),str(int((5,6) in t))
    for refl in (False,True):
        g,m,t=(flip(a) if refl else a for a in (G,M,J))
        if g==read('15162738') and t==read('236778') and m & pairs(C)==read('172837'):
            return 'lift',str(int(refl)),'-','-'
    for refl in (False,True):
        g,m,t=(flip(a) if refl else a for a in (G,M,J))
        for tag,w,z in local(g,m,t,t):
            if tag not in ('D','unit') or w not in ('12567','23678'):continue
            if w=='12567' and tag=='D':
                if (7,8) in t:return 'corner0',str(int(refl)),w,'78'
                if (2,3) in t:return 'corner1',str(int(refl)),w,'23'
            if w=='23678' and (1,2) in t:
                return 'corner2' if tag=='D' else 'corner3',str(int(refl)),w,'12'
        if g!=read('15162738') or t!=read('122378') or not read('1448')<=m:continue
        if m&pairs(C)==read('172628'):
            return 'sidepair',str(int(refl)),'81267','18'
    assert False

def link(i,j):return tuple(sorted((i,j)))
def crossing(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
def possible(e,f,G,k):
 if crossing(e,f):return True
 a,b,c,d=sorted(e+f)
 return len({(a,c),(b,d)}&G)>=k
def layout():

 H=set(range(9))
 for y in range(2,5):
  V={0,y};D=H-V
  edges=[e for e in sorted(pairs(D))if crossing(e,(0,y))]
  for k in (4,5,6):
   for sub in combinations(edges,k):
    G=set(sub)
    if not all(crossing(e,f)for e,f in combinations(G,2)):continue
    N={i:{u+v-i for u,v in G if i in(u,v)}for i in H}
    if not all(N[i]for i in D):continue
    for T in combinations(sorted(D),2):
     C=sorted(D-set(T))
     if any(set(sorted(N[i],key=lambda v:(v-i)%9)[1:-1])&set(C)for i in D):continue
     deg=tuple(sorted(len(N[i]-set(T))for i in C))
     slots={link(i,j):set(t for t in H if 0<(t-i)%9<(j-i)%9)for i,j in zip(C,C[1:]+C[:1])}
     gaps={e for e,z in slots.items() if z&V}
     assert len(gaps)==2
     flanks={tuple(sorted(N[i]-set(T)))for i in D if len(N[i]-set(T))==2}
     assert not gaps&flanks and flanks<=set(slots)
     cand=set(e for e in pairs(H)-{(0,y)}-G if all(possible(e,f,G,2)for f in G)and possible(e,(0,y),G,1))
     yield G,C,N,T,slots,flanks,gaps,cand,deg,y

stats=Counter()
calls=Counter()
rows=[]
for G,centers,N,T,slots,flanks,gaps,cand,deg,y in layout():
    assert not flanks&(cand|G)
    stats[len(flanks)]+=1
    if flanks:continue
    assert max(map(len,N.values()))==2 and y==4
    J=set(slots)-gaps
    if any(slots[e] for e in J):continue
    assert not any(set(e)&set(T) for e in J)
    assert 2 not in T
    assert show(G) in ('15162738','15262738','15263738') and len(cand)==8
    rows.append((show(G),T,show(J)))
    for sub in combinations(sorted(cand),6):
        M=set(sub)|{(0,4)}
        tag,w,z,b=classify(G,M,J,T)
        calls[tag]+=1
        if '--ledger' in sys.argv:print(show(G),T,show(M),show(J),tag,w,z,b)
print('profiles by flank count',sum(stats.values()),sorted(stats.items()))
print('G, sterile, nonvertex junctions',len(rows),sorted(rows))
print('label calls',sum(calls.values()),sorted(calls.items()))

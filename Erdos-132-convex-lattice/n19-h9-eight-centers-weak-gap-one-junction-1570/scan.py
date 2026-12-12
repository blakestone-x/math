"""Eight centers, at least eight hull marks, weak gap, two occupied pairs."""
from collections import Counter
from itertools import combinations
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
import sys

def load(path):
    s=spec_from_file_location('incidence',Path(__file__).resolve().parent.parent/path)
    m=module_from_spec(s)
    s.loader.exec_module(m)
    return m

eq=load('n19-h9-eight-centers-thirteen-spokes-equilateral-subcases-1562/scan.py')
ap=load('n19-h9-eight-centers-thirteen-spokes-apex-chain-1564/scan.py')
old=eq.old
a=old.a
pair=a.pair

def rows():
    for G,N in a.diameter_graphs([],a.edges):
        flanks={tuple(sorted(v-{8})) for v in N if len(v-{8})==2}
        if len(flanks)>6:continue
        assert flanks<=a.J0
        masks=[M for M in a.qmarks(G) if len(M)>=8]
        for jj in combinations(sorted(a.J0-flanks),2):
            J=set(jj)
            for M in masks:
                if not N[8]:
                    hit=tuple(sorted(sum(e)-8 for e in M if 8 in e))
                    if len(hit)>=2 and hit not in a.J0-J:continue
                yield G,N,J,M

def matching(G):
    for E in combinations(sorted(G),4):
        v={i for e in E for i in e}
        if len(v)==8 and len(G&a.hull(v))==4:return True
    return False

def chains(G,N,J,M):
    if not matching(G):return
    aug=a.augment(N,J,M)
    for B,P in sorted(aug|{e[::-1] for e in aug}):
        s=1 if (P-B)%8==1 else -1
        for Y,F in sorted(aug|{e[::-1] for e in aug}):
            if pair(B,F) not in G:continue
            for Q in sorted(N[P]):
                for K,R in sorted(G|{e[::-1] for e in G}):
                    v=B,P,K,Y,F,Q,R
                    if not a.ordered(v,s):continue
                    if J!=aug and 8 in v:continue
                    D={pair(B,F),pair(P,Q),pair(K,R)}
                    U={pair(B,Q),pair(P,F),pair(K,Q),pair(P,R)}
                    if G&a.hull(v)!=D:continue
                    if M&a.hull(v)==U|{pair(Y,R)}:yield 'chain0',a.word(*v)
                    if pair(K,Y) not in aug:continue
                    for A in range(8):
                        w=(*v,A)
                        if not a.ordered(w,s):continue
                        if G&a.hull(w)!=D|{pair(Y,A)}:continue
                        if M&a.hull(w)==U|{pair(K,A),pair(F,A)}:yield 'chain1',a.word(*w)

def renamed(edges,perm):return {pair(perm[i],perm[j]) for i,j in edges}
def last(G,N,J,M):
    assert len(M)==8
    for s in (1,-1):
        for k in range(9):
            v=tuple((k+s*i)%9 for i in range(9))
            if (G==renamed(ap.decode('0405151626273738'),v)
                and M==renamed(ap.decode('0306141725283648'),v)):
                assert any(j-i==1 for i,j in J)
                return '1488',a.word(*v)
        for k in range(8):
            v=tuple((k+s*i)%8 for i in range(8))
            if (G==renamed(ap.decode('030414152637'),v)
                and M&a.hull(v)==renamed(ap.decode('05131625273647'),v)
                and J==renamed(ap.decode('1267'),v)):
                return 'path',a.word(*v)
            if (G==renamed(ap.decode('0304152627'),v)
                and M&a.hull(v)==renamed(ap.decode('020514162537'),v)
                and J==renamed(ap.decode('0156'),v)):
                return 'unit',a.word(*v)
            if (G==renamed(ap.decode('04152637'),v)
                and M&a.hull(v)==renamed(ap.decode('03051425273647'),v)
                and J==renamed(ap.decode('1234'),v)):
                return 'extra',a.word(*v)
    return next(chains(G,N,J,M))

def classify(G,N,J,M):
    v=old.classify(G,N,J,M)
    assert v[1] not in ('full','flank')
    if v[0].startswith('1512') and not N[8] and sum(8 in e for e in M)==2:
        assert '8' not in ''.join(v[2:])
    if v[0]!='open':return '1560',*v
    w=eq.choose(G,N,J,M)
    if w[0]!='open':return '1562',*w
    q=next(ap.words(G,J,M),None)
    if q:return '1564','/'.join(map(str,q[0])),q[1]
    return 'final',*last(G,N,J,M)

def run():
    counts=Counter()
    totals=Counter()
    for G,N,J,M in rows():
        v=classify(G,N,J,M)
        counts[v[:2] if v[0] in ('1564','final') else v[:3]]+=1
        totals[len(M)]+=1
        if '--ledger' in sys.argv or '--last' in sys.argv and v[0]=='final':
            print(a.profile(N),a.show(G),a.show(J),a.show(M),*v)
    print('marks',sum(totals.values()),sorted(totals.items()))
    for k in sorted({w[0] for w in counts}):
        sub=sorted(('/'.join(w[1:]),n) for w,n in counts.items() if w[0]==k)
        print(k,sum(n for v,n in sub),sub)
    assert sum(totals.values())==2736
if __name__=='__main__':run()

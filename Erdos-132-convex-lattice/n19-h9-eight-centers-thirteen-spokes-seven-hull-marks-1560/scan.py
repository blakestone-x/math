"""Three occupied, 7 to 10 hull marks; identifiers read clockwise up to reflection."""
from collections import Counter
from importlib.util import spec_from_file_location, module_from_spec
from itertools import combinations
from pathlib import Path
import sys

sources={
 1512:'no-double-base-full', 1513:'at-most-seven-marks',
 1515:'exactly-six-marks', 1518:'marked-adjacent-subcases',
 1522:'turn-subcases', 1525:'shared-pivot-subcases',
 1528:'lift-and-outer-subcases',1531:'alternating-path-subcases',
 1534:'double-full-chain'
}
def load(k):
    name=f'n19-h9-eight-centers-fourteen-spokes-{sources[k]}-{k}'
    path=Path(__file__).resolve().parent.parent/name/('masks.py' if k==1512 else 'scan.py')
    s=spec_from_file_location('incidence'+str(k),path)
    x=module_from_spec(s)
    s.loader.exec_module(x)
    return x

src={k:load(k) for k in sources}
a=src[1512]
pair=a.pair

def rows():
    for G,N in a.diameter_graphs([],a.edges):
        flanks={tuple(sorted(v-{8})) for v in N if len(v-{8})==2}
        if len(flanks)>5:continue
        assert flanks<=a.J0
        masks=[M for M in a.qmarks(G) if len(M)>=7]
        for jj in combinations(sorted(a.J0-flanks),3):
            J=set(jj)
            for M in masks:
                if not N[8]:
                    hit=tuple(sorted(sum(e)-8 for e in M if 8 in e))
                    if len(hit)>=2 and hit not in a.J0-J:continue
                yield G,N,J,M

# The 1512 final() postcondition is particular to its old census.
# Retain only its first three positive tests, no assertion of completeness.
def three(G,J,M):
    if not a.broad(G):return 'open',
    if J&(G|M):return 'open',
    choices=[]
    for (B,P,F,Q),s in a.trapezoids(G,J,M):
        for E in range(8):
            v=B,P,E,F,Q
            if not a.ordered(v,s):continue
            if any(pair(E,c) in G|M for c in (P,F,Q)):continue
            if pair(B,E) not in G|M:continue
            if not any(pair(E,c) in J for c in (B,P,F,Q)):
                choices.append((0 if pair(B,E) in G else 1,a.word(*v)))
            if pair(B,E) in M and pair(E,F) in J and a.sparse(G):
                choices.append((2,a.word(*v)))
    if not choices:return 'open',
    k,v=min(choices)
    return ('D','unit','EF')[k],v

def chain(G,N,J,M):
    for B,P in sorted(J|{e[::-1] for e in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]):
            for Q in sorted(N[P]):
                for K,R in sorted(G|{e[::-1] for e in G}):
                    v=B,P,K,F,Q,R
                    if 8 in v or not a.ordered(v,s):continue
                    h=a.hull(v)
                    if G&h!={pair(B,F),pair(P,Q),pair(K,R)}:continue
                    if M&h!={pair(B,Q),pair(P,F),pair(K,Q),pair(P,R)}:continue
                    rest=(J&h)-{pair(B,P)}
                    if rest=={pair(Q,R)}:return 'split',a.word(*v)
                    if rest!={pair(Q,R),pair(K,F)}:continue
                    for A in sorted(N[F]-set(v)):
                        if pair(A,K) in M and not any(pair(A,x) in G|M for x in (B,P,Q,R)):
                            return 'lift',a.word(*v,A)
    return 'open','-'

def classify(G,N,J,M):
    w=a.choose(G,N,J,M)
    if w[0]!='open':return '1512a',*w
    w=a.pick(G,J,M)
    if w[0]!='open':return '1512b',*w
    w=three(G,a.augment(N,J,M),M)
    if w[0]!='open':return '1512c',*w
    for k,mod in src.items():
        if k==1512:continue
        w=next(mod.words(G,J,M),None)
        if w:return str(k),*w
    w=chain(G,N,J,M)
    return ('new',*w) if w[0]!='open' else w

def run():
    totals=Counter()
    counts=Counter()
    residual=Counter()
    for G,N,J,M in rows():
        v=classify(G,N,J,M)
        assert v[1] not in ('full','flank')
        if v[0].startswith('1512') and not N[8] and sum(8 in e for e in M)==2:
            assert '8' not in ''.join(v[2:])
        totals[len(M)]+=1
        counts[v[:2]]+=1
        if v[0]=='open':residual[len(M),a.profile(N)]+=1
        if '--ledger' in sys.argv or '--open' in sys.argv and v[0]=='open':
            print(a.profile(N),a.show(G),a.show(J),a.show(M),*v)
    print('marks',sum(totals.values()),sorted(totals.items()))
    for code in sorted({k for k,l in counts}):
        sub=sorted((l,n) for (k,l),n in counts.items() if k==code)
        print(code,sum(n for l,n in sub),sub)
    print('residual',sum(residual.values()),sorted(residual.items()))
    assert sum(totals.values())==20118 and sum(residual.values())==164
    assert all(e==7 for e,p in residual)

if __name__=='__main__':run()

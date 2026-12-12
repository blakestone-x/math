"""Read the --open output of 1560. Pair lists are diameters, occupied pairs, marks."""
from collections import Counter
from importlib.util import spec_from_file_location,module_from_spec
import sys
from pathlib import Path

def load(path):
    s=spec_from_file_location('incidence',Path(__file__).resolve().parent.parent/path)
    m=module_from_spec(s)
    s.loader.exec_module(m)
    return m

old=load('n19-h9-eight-centers-thirteen-spokes-seven-hull-marks-1560/scan.py')
wing=load('n19-h9-eight-centers-fourteen-spokes-excluded-1535/scan.py')
a=old.a
pair=a.pair

def choose(G,N,J,M):
    JJ=a.augment(N,J,M)
    if JJ!=J:
        for k in (1513,1518,1522,1528,1531,1534):
            for w in old.src[k].words(G,JJ,M):
                if '8' not in ''.join(w[1:]):return str(k),*w
        w=a.pick(G,JJ,M)
        if w[0]=='opp' and '8' not in w[1]:return '1512',*w
    for w in wing.words(G,J,M):
        if w[0] in ('wing0','wing1'):return '1535',*w
    for B,P in sorted(J|{e[::-1] for e in J}):
        s=1 if (P-B)%8==1 else -1
        for F in sorted(N[B]):
            for Q in sorted(N[P]):
                for A,W in sorted(J|{e[::-1] for e in J}):
                    v=B,P,F,Q,A,W
                    for mode in (0,1):
                        order=(B,P,A,W,F,Q) if not mode else v
                        if not a.ordered(order,s):continue
                        if mode and not old.src[1522].packed(G,N):continue
                        d={pair(B,F),pair(P,Q),pair(F if mode else B,W)}
                        m={pair(B,Q),pair(P,F)}
                        m|={pair(A,i) for i in ((P,F) if mode else (B,Q))}
                        h=a.hull(v)
                        if G&h==d and M&h==m:return 'new',str(mode),a.word(*v)
    return 'open','-'

def run():
    cnt=Counter()
    left=Counter()
    seen=set()
    for line in sys.stdin:
        fields=line.split()
        if len(fields)!=6 or fields[4:]!=['open','-']:continue
        profile,g,j,m=fields[:4]
        assert (g,j,m) not in seen
        seen.add((g,j,m))
        G,J,M=map(wing.decode,(g,j,m))
        assert len(J)==3 and len(M)==7
        N=[{i+k-v for i,k in G if v in (i,k)} for v in range(9)]
        r=choose(G,N,J,M)
        cnt[r[:2]]+=1
        if r[0]=='open':left[profile]+=1
        if '--ledger' in sys.argv or '--open' in sys.argv and r[0]=='open':
            print(profile,g,j,m,*r)
    print('input',len(seen))
    for k in sorted(set(t for t,w in cnt)):
        print(k,sorted((w,n) for (t,w),n in cnt.items() if t==k))
    print('remaining',sum(left.values()),sorted(left.items()))
    assert len(seen)==164 and sum(left.values())==47

if __name__=='__main__':run()

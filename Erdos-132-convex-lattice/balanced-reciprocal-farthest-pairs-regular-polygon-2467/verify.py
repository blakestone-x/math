"""Finite controls, supplementary to the analytic proof. Python 3.10+."""
from itertools import combinations

def rolls():
    # Every abstract nonisolate edge family whose disjoint edges cross.
    # Include small sizes, disconnected families, cycles and common ends.
    totals = []
    simultaneous = 0
    for m in range(2, 10):
        pairs = list(combinations(range(m), 2))
        ct = 0
        def visit(pool, taken, seen):
            nonlocal ct, simultaneous
            if seen == (1<<m)-1:
                rows = sorted((x, y if y>x else y+m) for edge in taken
                              for x, y in (edge, edge[::-1]))
                period = len(rows)
                whole = rows + [(x+m,y+m) for x,y in rows]
                pos = {p:i for i,p in enumerate(whole)}
                spans = [y-x-1 for x,y in whole]
                assert min(abs(m-2-2*d) for d in spans) <= 1
                for idx,(x,y) in enumerate(rows):
                    u,v = whole[idx+1]
                    assert (u-x,v-y) in [(0,1),(1,0),(1,1)]
                    simultaneous += (u-x)*(v-y)
                    final = pos[y,x+m]
                    assert idx<final<idx+period
                    assert spans[final]+spans[idx]==m-2
                    assert any(abs(m-2-2*d)<=1 for d in spans[idx:final+1])
                k=max(spans)
                deg=[sum(x in p for p in taken) for x in range(m)]
                assert max(deg)<=2*k+3-m
                ct += 1
            for idx,(a,b) in enumerate(pool):
                rest=[(x,y) for x,y in pool[idx+1:]
                      if a in (x,y) or b in (x,y) or (a<x<b)!=(a<y<b)]
                visit(rest,taken+[(a,b)],seen|(1<<a)|(1<<b))
        visit(pairs,[],0)
        totals.append(ct)
    print("crossing families m=2..9", totals)
    print("simultaneous advances incl. wrap",simultaneous)

def thresholds():
    ct=0
    for S in range(10001):
        L=(S+1)//2
        for K in [max(31,52*L+11),max(31,52*L+11)+1]:
            M=2*K+2-S
            R=(K-1-L)//2
            assert 2*(2*K+1)<3*M and M>=7
            assert 2*(R-2)>=51*L+5
            for s in [S//2,L]:
                assert K-s-1>=51*s+10 and K-s>S+3
                b=(9*s)//4
                assert 6*s+12+4*b<R-2
            if S>=2:
                assert 3*(S-2)+12+6*S+6*((9*S)//4)<2*(R-2)
            ct+=1
    print("threshold and next K",ct)

def circles():
    cases=[0,0,0]
    for q in range(7, 25):
        for holes in range((q-1)//3+1):
            # Include a representative of every near-full occupancy
            # up to rotations, with duplicates permitted, fixing 0.
            for missing in combinations(range(1,q),holes):
                X=set(range(q))-set(missing)
                n=len(X)
                assert 3*n>2*q
                step=q//2
                delta=max(sum(y in X for y in {(x+step)%q,(x-step)%q}) for x in X)
                assert (delta==1)==(q%2==0)
                if q%6==0:
                    pairs=sum((x+q//6)%q in X for x in X)
                    assert pairs>=2*n-q and n+pairs>n+1
                cases[0 if q%2 else (1 if q%6 else 2)]+=1
    print("dense circles odd, even non-six, six",cases)
    for r in range(21,101):
        m=6*r
        k=m//2
        assert 2*k+2-m==2 and k>=63
        assert 2*m>m+1
    print("center merger examples",80)

if __name__=="__main__":
    rolls()
    thresholds()
    circles()

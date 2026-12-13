"""Finite combinatorial diagnostics for the odd-cycle surplus argument."""
from itertools import product


def path_tests():
    paths = nets = 0
    for n in range(3,19):
        for first in (0,1):
            # zero = low angle, one = high.
            X = [(j+first)%2 for j in range(n)]
            lows = [j for j in range(1,n-1) if not X[j]]
            for marked in product((0,1),repeat=len(lows)):
                R = {j for j,z in zip(lows,marked) if z}
                if not R:
                    continue
                H = {j+s for j in R for s in (-1,1)}
                assert all(X[j] for j in H) and len(H)>=len(R)+1
                assert X.count(1)>=len(R)+1
                assert all(j not in R for j in (0,n-1))
                paths += 1
            if not lows or n>11:
                continue
            # Best net at high interiors / low ends is zero. Lower
            # values only decrease surplus, so test one step below too.
            choices = []
            for j,t in enumerate(X):
                if j in (0,n-1):
                    cap = t
                else:
                    cap = 0 if t else 2
                choices.append(range(cap-1,cap+1))
            for v in product(*choices):
                if 2 not in v:
                    continue
                score = v.count(2)-sum(max(0,1-u) for u in v)
                assert score<=1-2*(2-X[0]-X[-1])
                if score>0:
                    assert score==1 and v[0]==v[-1]==1
                    assert all(v[j]==2*(1-X[j]) for j in range(1,n-1))
                nets+=1
    return paths,nets


def exterior_tests():
    # Contract paths not under inspection to noncritical sites. B
    # denotes a surplus block (with two different ends), G a gamma
    # site, O a site of another angle. Enumerate all short/d masks,
    # a unit exterior step being equivalent here to any non-short step.
    rows = shared = 0
    for n in range(3,8):
        for remaining in product("BGO",repeat=n-1):
            X = ("B",)+remaining
            if X.count("B")<2:
                continue
            for short in product((0,1),repeat=n):
                # An outgoing edge from a surplus end at d sees G.
                ends = [(i,s) for i,x in enumerate(X) if x=="B" for s in (-1,1)]
                def edge(i,s):
                    return (i-(s<0))%n
                if any(not short[edge(i,s)] and X[(i+s)%n]!="G" for i,s in ends):
                    continue
                charged,seen=[],[]
                for i,s in ends:
                    j = (i+s)%n
                    if short[edge(i,s)]:
                        charged.append((edge(i,s),i))
                    elif short[edge(j,s)]:
                        charged.append((edge(j,s),j))
                    else:
                        seen.append(j)
                assert len(charged)==len(set(charged))<=2*sum(short)
                assert all(X[j]=="G" and seen.count(j)<=2 for j in seen)
                targets=sorted(set(seen))
                for losses in product((0,1),repeat=len(targets)):
                    lost={j for j,x in zip(targets,losses) if x}
                    live = [j for j in seen if j not in lost]
                    assert len(live)>=2*(X.count("B")-sum(short)-len(lost))
                    if X.count("B")>=sum(short)+2+len(lost):
                        assert len(live)>=4 and len(set(live))>=2
                    rows += 1
                    shared += len(seen)>len(targets)
    return rows,shared


if __name__=="__main__":
    print("path supports, net assignments:",*path_tests())
    print("cyclic rows, with shared exterior:",*exterior_tests())
    print("PASS")

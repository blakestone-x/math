"""Check outer diagonal masks independently; no coordinate or inner search."""
from itertools import combinations
from collections import Counter

if not __debug__:
    raise RuntimeError("Enable assertions")

V = tuple(range(7))
E = tuple(combinations(V, 2))


def diagonals(x, y):
    if len(set(x + y)) < 4:
        return None
    a,b,c,d = sorted(x + y)
    diag = {(a,c), (b,d)}
    return diag if x not in diag else None


def partner(i, G):
    return {sum(e)-i for e in G if i in e}


def units(D):
    eligible = []
    for e in E:
        if e in D:
            continue
        if all(q is None or q <= D for q in (diagonals(e,x) for x in D)):
            eligible.append(e)
    return eligible


def allowed(i, D, M):
    far = partner(i, D)
    near = partner(i, M)
    ring = lambda S: sorted(S,key=lambda j:(j-i)%7)
    return (set(ring(far)[1:-1]) <= {6}
            and near.intersection(ring(far|near)[1:-1]) <= {6})


def check():
    graphs=Counter()
    six=Counter()
    one=Counter()
    two=0
    for size in range(4,8):
        for edges in combinations(E,size):
            D=set(edges)
            if any(diagonals(x,y) for x,y in combinations(D,2)):
                continue
            deg=[len(partner(i,D)) for i in V]
            if not min(deg):
                continue
            graphs[size]+=1
            for k in (4,5,6):
                for marks in combinations(units(D),k):
                    M=set(marks)
                    if any(q and not q&D for q in
                           (diagonals(x,y) for x,y in combinations(M,2))):
                        continue
                    if k==6:
                        six[size]+=1
                        assert max(deg)<=2
                    elif all(allowed(i,D,M) for i in V):
                        one[k]+=1
                    if k==5:
                        for a,b in M:
                            if all(a in e or b in e for e in M):
                                if (len(partner(a,M))==len(partner(b,M))==3):
                                    two+=1
    print('Crossing diameter masks by size:',sorted(graphs.items()))
    print('Six-mark masks by diameter size:',sorted(six.items()))
    print('One sterile, pre-alignment masks:',sorted(one.items()))
    print('Saturated two-sterile masks:',two)
    assert graphs=={4:7,5:56,6:112,7:57}
    assert six=={4:7,5:7,6:7,7:7}
    assert two==0
    assert one=={4:452,5:167}


if __name__=="__main__":
    check()

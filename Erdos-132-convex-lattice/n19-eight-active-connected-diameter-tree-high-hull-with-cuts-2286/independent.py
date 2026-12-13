"""Independent audit of the cut-tree argument.
Regenerate the full monotone diameter staircases with eight original
vertices. No use of the packet's verify.py as a module. Necessary masks
are not claimed to be geometrically realizable.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, groupby, product
from math import factorial

if not __debug__:
    raise RuntimeError("assertions required")


def guards():
    def cos_lo(x):
        return sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(6))

    root = Q("1.73205")
    assert root**2 < 3
    for D, a, beta, w, mode in [
        ("1.174", ".387", ".808", ".1962", 0),
        ("1.144", ".356", ".738", ".163", 1),
        ("1.14", ".352", ".729", ".16", 2)
    ]:
        D, a, beta, w = map(Q, [D, a, beta, w])
        assert cos_lo(a) > (D+1)/(2*D) and cos_lo(beta) > (3-D*D)/(2*D)
        assert Q("4.898")**2 < 24
        strip = [4*a, 4*a+2*(1-1/D), Q("4.898")*a][mode]
        assert strip+2*beta > Q(22, 7)
        assert D*D-1 < w*(root+w)
        assert D+w < root and 5*w < 1
        if mode:
            assert D+2*w < root and 4*w*(D+w) < 1 and 6*w < 1
    D, m = Q("1.144"), Q(".163")
    # h >= 1-.134m; omitted-leaf angle loss <.28m; gamma/2>.43m.
    h = 1-Q(".134")*m
    assert 1-root/2 < Q(".134")
    assert Q("1.5")*Q(".134")/h < Q(".22")
    assert D/2 + Q(".22")*m < Q(".61")
    assert Q(".22")**2 < Q(".28")**2*(1-Q(".61")**2)
    assert Q(".28") < 1/(2*D) and D*D-D-1 < 0
    assert Q("1.18")**2*(1-1/(2*h)**2) > 1
    assert Q("1.18")*Q(".134")/h < Q(".2")
    # The short fan bound and active cone separation.
    assert (2/root-1)**2 + (2/root)**2*(2-root) < 1
    assert D/2 + Q(".22")*m < Q(".61")
    # Long path bounds; seven-letter terminal and eight-letter distinct palette.
    D = Q("1.14")
    assert D+3*Q(".16") < root and D+Q(".5") < root
    assert 2*Q(".82")**2+2*Q(".82") < 3
    assert D**2-1 < Q(".30")
    x = Q(".19")
    assert 2*(x-x**3/6)>Q(".30")/Q(".82")
    assert 2*Q(".82")*cos_lo(Q(11,21)+x)>1
    delta = Q(22,49)
    Z = Q(".446")
    assert Z*(1+2*cos_lo(2*delta)) > 1
    assert 2*Z/root < Q(".516")
    y = 2*delta
    assert 2*Z*(y-y**3/6+y**5/120)/root < Q(".41")
    assert 2*Q(".59")*cos_lo(delta)>1 and 4-Z**2 > 16*Z**2
    # Uniform palette scale and contraction.
    assert D*(D-1)<Q(".16") and Q("1.021")**2*Q(".96")>1
    assert 1-2*Q("1.021")*(D-1)/D > Q(".74")
    assert (Q("1.021")*(D-1)/D) < Q(".13")
    assert Q("2.85")**2<D/(D-1) and Q(".351")**2>(D-1)/D
    assert Q("2.85")/Q("1.021")-2*Q(".351")>2
    assert Q(".74")*(1+1/D)**2 > 1
    print("independent scale and angle guards OK")


def graph(word):
    # A cell (x,y) is the edge x--y, one step per new original site.
    x, y = 1, -1
    cells = [(x,y)]
    for step in word:
        x += (step==0)
        y -= (step==1)
        cells.append((x,y))
    V = {t for c in cells for t in c}
    adj = {v: set() for v in V}
    for x,y in cells:
        adj[x].add(y)
        adj[y].add(x)
    pivots = []
    for k, s in enumerate(word):
        p = cells[k][1-s]
        if not pivots or pivots[-1]!=p:
            pivots.append(p)
    left = next(z for z in cells[0] if z!=pivots[0])
    right = next(z for z in cells[-1] if z!=pivots[-1])
    path = [left]+pivots+[right]
    r = len(path)
    if r < 6:
        return
    assert len(V)==8 and len(set(path))==r
    assert all(y in adj[x] for x,y in zip(path,path[1:]))
    dropped = V-set(path)
    assert all(len(adj[t])==1 for t in dropped)
    split = {j for j in range(2,r) if adj[path[j-1]] & dropped}
    assert split=={j+2 for j,(_,g) in enumerate(groupby(word)) if len(list(g))>1}
    # Physical diameter witness, using the retained path only.
    inner = frozenset(path[2:4])
    for x,y in cells:
        rest = set(path)-{x,y}-adj[x]-adj[y]
        if not any(adj[t] & rest for t in rest):
            assert r==6 and {x,y}==inner
        if x in (left,right) or y in (left,right):
            U = y if x in (left,right) else x
            for R in adj[U]-{x,y}:
                far = path[-2:] if left in (x,y) else path[:2]
                assert not set(far) & ({R,U}|adj[U]|adj[R])
    # No common mate: a pair with no cross pair at low or unit
    # length must involve an omitted leaf.
    for x,y in combinations(sorted(V),2):
        if y in adj[x] or adj[x] & adj[y]:
            continue
        if all(t in adj[s] for t in adj[x] for s in adj[y]):
            assert len(adj[x])==len(adj[y])==1 and {x,y} & dropped
    eps = sum(max(0,sum(len(adj[t])==1 for t in adj[z])-1) for z in V)
    assert eps == 8-r-len(split-set([2,r-1]))
    slots = set()
    for P in pivots:
        for U in adj[P]:
            if any(len(adj[t])==1 for t in adj[U]):
                slots.add((path.index(P)+1,path.index(U)+1))
    assert len(slots)<=2+2*len(split-set([2,r-1]))
    sides = sorted([sum(z>0 for z in V),sum(z<0 for z in V)])
    return r, split, eps, sides, slots


def masks(data, counts):
    r, split, eps, sides, slots = data
    idx = set(range(2,r))
    gates = range(2,r-1)
    for i in range(10):
        b = 11-i
        for c in range(2,b+1):
            # Relax to all four arms and g=1. Check realizability
            # only at the level of necessary combinatorial conditions.
            for j in range(min(r-2,b-c)+1):
                for e in range(r-2):
                    mu = e + 4 + (c-1)+(b-c)+j
                    if mu < 20:
                        continue
                    assert j>0 and i<={6:1,7:3,8:4}[r]
                    if i==4:
                        assert (r,c,j,e,b)==(8,2,5,5,7)
                        assert (8+c)+(b-c-j)==10
                        assert eps+(b-1)+3+10==19
                    else:
                        assert eps+b-1+3*i+(i==3)<20
                    assert 8-r + 11+2*(8-r)+30-b < 40
                    for ss in combinations(sorted(idx),j):
                        S = set(ss)
                        for mm in combinations(gates,e):
                            M = set(mm)
                            counts["rich marked masks"] += 1
                            if r==7 and i==3:
                                assert S==idx and e==4
                                hits = [{x,x+1}&split!=set() for x in M]
                                assert any(hits) and not all(hits)
                                continue
                            if r==8 and i==4:
                                assert e==5 and j==5
                                counts["eight: all marked"] += 1
                                continue
                            bound = eps
                            if r==6 and i==1:
                                assert S==idx and e==3
                                if any(not ({h,h+1}&split) for h in M):
                                    continue
                                assert sorted(split) in ([2,4],[3,4],[3,5])
                                bound=0
                            # Maximal possible F, weakest k needed, and
                            # maximal combined h+L, respecting selections.
                            for F in range(j,min(8,b-c)+1):
                                for k in range(1,b+1):
                                    if bound+F+b-k+3*i+(i==3)<20:
                                        continue
                                    if r==6 or (r==8 and i<2):
                                        assert k==1 and F==8
                                        if max(sides)+b-F-2<=5:
                                            counts["two short cut arcs"] += 1
                                        else:
                                            assert r==6 and i==0 and len(split)==1
                                            assert split in ({2},{5}) and eps==2
                                            assert not any(x<y<z for x,y,z in product((-1,1),repeat=3))
                                            counts["three leaf offsets"] += 1
                                        continue
                                    h = len(S & {2,r-1})*(1+(c>2))
                                    L = sum(x in S for x,_ in slots)
                                    need = 2*j-2*k-2*(b-F-c)
                                    if need>max(h,L):
                                        continue
                                    if r==7:
                                        assert j==i+2 and e==4 and mu==20
                                        assert need>0 and need==max(h,L)
                                        t, = split
                                        if t in (2,6):
                                            if h>=need:
                                                assert {2,6}<=S
                                                counts["seven: cut contacts"]+=1
                                            if L>=need:
                                                assert {3,5}<=S
                                                assert (5,6) in slots and (3,2) in slots
                                                counts["seven: leaf contacts"]+=1
                                        else:
                                            assert need==4 and L==4 and h<need
                                            assert {t-1,t+1}<=S
                                            assert {(t-1,t),(t+1,t)}<=slots
                                            counts["seven: reflection"]+=1
                                    else:
                                        assert r==8
                                        if e==5:
                                            assert j>=3
                                            assert any({2,3,4}<={abs(t-l) for l in range(1,9)} for t in S)
                                            counts["eight: all marked"]+=1
                                        else:
                                            assert e==4 and j==5
                                            assert any({h,h+1}<=S for h in M)
                                            # The sole unselected angle would
                                            # be tau if incident to a marked edge.
                                            p, = idx-S
                                            if any(p in (h,h+1) for h in M):
                                                continue
                                            assert p in (2,7)
                                            assert set(range(2,7))==S or set(range(3,8))==S
                                            counts["eight: five uniform turns"]+=1


guards()
words = Counter()
counts = Counter()
for word in product(range(2),repeat=6):
    data=graph(word)
    if data is not None:
        words[data[0]]+=1
        masks(data,counts)
assert words=={6:20,7:10,8:2}
print("retained sizes:",sorted(words.items()))
for key, value in sorted(counts.items()):
    print(key, value)

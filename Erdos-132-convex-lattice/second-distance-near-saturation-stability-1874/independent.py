"""Independent finite stress checks for jump stability.

Generate crossing graphs first, not jump words. A hull side that is
already a diameter is treated as long. No metric realizability claim.
The separate abstract charge test ignores geometry except the stated
local consequences; finite tests do not prove the analytic theorem.
"""
from fractions import Fraction as Q
from itertools import combinations, product


def meets(e, f):
    i,j = e
    k,l = f
    return i in f or j in f or (i < k < j) != (i < l < j)


def crossing_graphs(a):
    edges = list(combinations(range(a),2))
    end = [(1<<i)|(1<<j) for i,j in edges]
    compat = [sum(1<<h for h in range(i+1,len(edges)) if meets(e,edges[h]))
              for i,e in enumerate(edges)]
    stars = [sum(1<<j for j,e in enumerate(edges) if i in e) for i in range(a)]

    def recur(mask, need, chosen):
        if not need:
            yield chosen
        while mask:
            rem = need
            while rem:
                p = rem & -rem
                if not (stars[p.bit_length()-1] & mask):
                    return
                rem ^= p
            bit = mask & -mask
            mask ^= bit
            k = bit.bit_length()-1
            yield from recur(mask & compat[k], need & ~end[k], chosen+[edges[k]])

    yield from recur((1<<len(edges))-1,(1<<a)-1,[])


def inspect(a,graph):
    D = set(graph)
    rows = [[] for _ in range(a)]
    for i,j in D:
        rows[i].append(j)
        rows[j].append(i+a)
    for r in rows:
        r.sort()
    # Directly identify the leaves hidden inside a fan.
    hidden = {j%a for r in rows for j in r[1:-1]}
    assert all(len(rows[i])==1 for i in hidden)
    for i in set(range(a))-hidden:
        assert 1 <= sum(j%a not in hidden for j in rows[i]) <= 2
    pairs = [(i,j) for i,r in enumerate(rows) for j in r]
    nxt = pairs[1:]+[(pairs[0][0]+a,pairs[0][1]+a)]
    moves = [(k-i,l-j) for (i,j),(k,l) in zip(pairs,nxt)]
    X,Y,B = (1,0),(0,1),(1,1)
    assert set(moves)<={X,Y,B}
    d = len(D)
    assert all(moves[i+d]==moves[i][::-1] for i in range(d))
    b = sum(moves[i]!=B and moves[i-1]==B for i in range(d))
    assert len(hidden)==sum(moves[i]!=B and moves[i-1]==moves[i] for i in range(d))
    slots = [i for i,m in enumerate(moves) if m[0]]
    assert [pairs[i][0] for i in slots]==list(range(a))
    isB = [moves[k]==B for k in slots]
    def diam(i,j):
        return tuple(sorted((i%a,j%a))) in D
    def sides(k):
        k %= 2*d
        return {(letter%a) for letter,change in zip(pairs[k],moves[k]) if change}
    def short(i):
        return not diam(i,i+1)
    different = isolated = singles = mixed = 0
    affected = [set() for _ in range(a)]
    # Left and right mates of each side are read from direct row incidence.
    for i,k in enumerate(slots):
        l = rows[i][-1]%a
        r = rows[(i+1)%a][0]%a
        assert (r-l)%a==int(isB[i])
        if isB[i]:
            assert isB[l] and rows[l][-1]%a==i
            assert i not in hidden and (i+1)%a not in hidden
            if isB[i-1] and rows[i][0]!=rows[i][-1]:
                different += 1
                assert moves[k-1]==Y
            for j in sides(k):
                affected[j].add(i)
            if short(i) and short(l):
                assert len({i,(i+1)%a,l,r})==4
                assert not diam(i,r) and not diam(i+1,l)
            continue
        if i in hidden or (i+1)%a in hidden:
            continue
        assert moves[k-1] in (Y,B) and moves[(k+1)%(2*d)] in (Y,B)
        if moves[k-1]==moves[(k+1)%(2*d)]==B:
            isolated += 1
        advanced = sides(k-1) | sides(k) | sides(k+1)
        for j in advanced:
            affected[j].add(i)
        if not all(short(j) for j in advanced):
            continue
        singles += 1
        assert l==r
        assert (l-1)%a in sides(k-1) and l in sides(k+1)
        for step in (-1,1):
            other = (l+step)%a
            if moves[(k+step)%(2*d)]==Y:
                assert len({i,(i+1)%a,l,other})==4
                shared = i if step<0 else (i+1)%a
                free = (i+1)%a if step<0 else i
                assert diam(shared,other) and not diam(free,other)
            else:
                mixed += 1
                side = (i+step)%a
                assert isB[side]
                assert len({side,(side+1)%a,l,other})==4
    assert max(map(len,affected)) <= 4
    assert different<=b and isolated<=b
    return different, isolated, singles, mixed, max(map(len,affected))


def graphs():
    count = diff = isolated = singles = mixed = exposure = 0
    totals = []
    for a in range(3,11):
        old = count
        for g in crossing_graphs(a):
            t = inspect(a,g)
            diff += t[0]
            isolated += t[1]
            singles += t[2]
            mixed += t[3]
            exposure = max(exposure,t[4])
            count += 1
        totals.append(count-old)
    print("crossing graphs with all labels active, a=3..10:", totals)
    print("different-mate B adjacencies:",diff,"isolated singles:",isolated)
    print("eligible single sides:",singles,"B adjacencies there:",mixed,
          "maximum impact of one side:", exposure)


def charge():
    count = 0
    # S single, E empty B, F full B, x omitted. Give every permissible
    # internal edge simultaneously; deleting edges cannot worsen the cap.
    for a in range(3,9):
        for status in product("xSEF",repeat=a):
            marked = [i for i,s in enumerate(status) if s!='x']
            g = len(marked)
            order = list(zip(marked,marked[1:]+marked[:1]))
            if g<3:
                order = order[:max(0,g-1)]
            loads = [2*("xSEF".index(s)==1)+4*(s=='F') for s in status]
            initial = sum(loads)
            open_edges = skipped = same_support = internal = 0
            for i,j in order:
                ends = status[i]+status[j]
                if ends in ("FS","SF"):
                    continue
                internal += 1
                if 'E' in ends:
                    loads[i if ends[0]=='E' else j]+=2
                elif ends=="SS":
                    loads[i]+=1
                    loads[j]+=1
                else:
                    assert ends=="FF"
                    open_edges+=1
                    if (j-i)%a==1:
                        same_support+=1
                    else:
                        skipped+=1
            assert max(loads)<=4
            assert sum(loads)+2*open_edges==initial+2*internal
            assert skipped<=a-g
            assert initial//2+internal<=2*g+a-g+same_support
            count += 1
    print("maximal abstract charge cycles, a=3..8:",count)


def constants():
    # cos(pi/8) radical, perimeter, common-sector and trapezoid constants.
    assert 2 > (Q(11,6)**2-2)**2
    assert 4*Q(22,7)*Q(6,5)<16
    m = Q(22,7)*Q(6,5)/60
    assert m<Q(7,100) and (Q(6,5)+m)**2<3
    assert 3*(1-m*m/4)>1
    assert (1+Q(2,8))**2<2
    assert Q(1,4)+Q(1,4)/(16*Q(7,4)**2)<Q(1,3)
    z = 0
    for i in range(1,65):
        x=Q(i,257)
        for j in range(1,65):
            y=Q(j,257)
            l2=1-x*x/4
            L2=1-(x-y)**2/4
            assert min(l2,L2)>Q(7,8)**2
            assert L2+(x+y)**2/4-1==x*y
            assert 4*(L2-l2)==y*(2*x-y)
            assert y>=x or x*x*L2>(x-y)**2*l2
            assert 3*(2*x*y)**2<y*y
            z+=1
    print("rational short-base pairs:",z)


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    graphs()
    charge()
    constants()
    print("PASS: finite probes only")

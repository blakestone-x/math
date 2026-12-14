"""Finite checks for weighted pair sparsity, bond coding and
both kinds of one-blocker recovery. All counts are exact integers.
"""
from collections import defaultdict, Counter
from itertools import permutations, combinations

C = Counter()


def pop(n):
    return bin(n).count("1")


def bond(a):
    return [i for i in range(len(a)-1) if abs(a[i]-a[i+1]) == 1]


def add(a, slot, rank):
    b = tuple(v+int(v >= rank) for v in a)
    return b[:slot]+(rank,)+b[slot:]


def audit(p):
    n = len(p)
    U = 1 << n
    pos = [p.index(v) for v in range(n)]
    masks = range(U)
    typ = [tuple(pop(X & ((1 << v)-1)) for v in p if X >> v & 1)
           for X in masks]
    first = {}
    for X,a in enumerate(typ):
        y = tuple(i for i,v in enumerate(p) if X >> v & 1)
        if a not in first or y < first[a][0]:
            first[a] = (y,X)
    bonds = {a:bond(a) for a in first}
    B = [[pop(X & sum(1 << v for v in p[:g])) for X in masks]
         for g in range(n+1)]
    R = [defaultdict(set) for _ in B]
    for X,a in enumerate(typ):
        for g in range(n+1):
            R[g][a].add(B[g][X])
    Psi = [sum(len(k)-1 for k in r.values()) for r in R]
    psi = max(Psi)
    # The finite aggregate bound, with only one occurrence per type.
    charges = set()
    for a,(indices,X) in first.items():
        for i in bonds[a]:
            x,y = p[indices[i]],p[indices[i+1]]
            Y = X ^ (1 << y)
            Z = X ^ (1 << x)
            g = pos[x]+1
            assert typ[Y] == typ[Z]
            assert B[g][Y] == i+1 and B[g][Z] == i
            sign = int(a[i] < a[i+1])
            assert add(typ[Y],i+1,typ[Y][i]+sign) == a
            key = g,typ[Y],i+1,sign
            assert key not in charges
            charges.add(key)
    many = sum(len(v) >= 2 for v in bonds.values())
    assert len(charges) == sum(map(len,bonds.values())) <= 4*sum(Psi)
    C["simultaneous-bond types"] += many
    C["aggregate charges"] += len(charges)
    C["hosts with multiple bonds"] += int(many > 0)

    E = []
    for i,k in combinations(range(n),2):
        x,y = p[i],p[k]
        mask = sum(1 << v for v in range(n)
                   if i <= pos[v] <= k or min(x,y) <= v <= max(x,y))
        E.append((pop(mask),mask,x,y))
    E.sort()
    selected = 0
    M = []
    for r,mask,x,y in E:
        if not selected & ((1 << x) | (1 << y)):
            selected |= (1 << x) | (1 << y)
            M.append((r,mask,x,y))
    mass = sum(U >> r for r,_,_,_ in E)
    keep = sum(U >> r for r,_,_,_ in M)
    assert mass == sum(len(bonds[a]) for a in typ)
    assert mass <= 275*keep
    covered = set()
    count = 0
    for X in masks:
        active = [(r,mask,x,y) for r,mask,x,y in M if X & mask == 1 << y]
        count += len(active)
        if active:
            covered.add(X)
        load = [sum(mask >> v & 1 for _,mask,_,_ in active) for v in range(n)]
        assert max(load) <= 4
        for r,mask,x,y in active:
            Y = X ^ (1 << x) ^ (1 << y)
            assert typ[Y] == typ[X]
            assert X != first[typ[X]][1]
            large = [a for a in active if a[0] >= r
                     and 2*pop(mask & a[1]) >= a[0]]
            assert len(large) <= 8
            C["matching events"] += 1
    assert count == keep
    assert len(covered)+len(first) <= U

    for r,mask,x,y in E:
        if r > 3:
            continue
        both = (1 << x) | (1 << y)
        samples = {a:X for X,a in enumerate(typ) if X & both == both}
        assert 4*len(samples) >= len(first)-3*psi
        effective = {typ[X] for X in masks if X & mask == both}
        assert len(effective) <= 4*Psi[pos[x]+1]
        C["fixed pair tests"] += 1
        if r == 2:
            continue
        z = (mask ^ both).bit_length()-1
        through = pos[z]+1
        in_position = pos[x] < pos[z] < pos[y]
        # Only the two literal distance-three orientations, not a
        # simultaneous central blocker, are needed for this test.
        if abs(x-y)+pos[y]-pos[x] != 3:
            continue
        for a,X in samples.items():
            if not X >> z & 1:
                assert a in effective
                continue
            Y = X ^ (1 << z)
            u = typ[Y]
            assert u in effective
            i = B[pos[x]+1][Y]-1
            assert i in bonds[u]
            assert len(bonds[u]) <= len(bonds[a])+2
            if in_position:
                slot = i+1
                lower = Y & ((1 << z)-1)
                if lower:
                    w = lower.bit_length()-1
                    rank = u[B[pos[w]+1][Y]-1]+1
                    C["lower proxies"] += 1
                else:
                    rank = 0
                C["position-blocker encodings"] += 1
            else:
                slot = B[through][Y]
                rank = max(u[i],u[i+1])
                C["value-blocker encodings"] += 1
            assert add(u,slot,rank) == a
    C["hosts"] += 1
    return len(first),len(charges),sum(Psi),many,mass,keep


if __name__ == "__main__":
    assert __debug__
    for n in range(1,7):
        for p in permutations(range(n)):
            audit(p)
    for p in ((0,1,2,3,4,5,6,7), (2,3,0,1,6,7,4,5),
              (0,2,1,3,5,4,6,7), (4,7,1,0,5,3,6,2)):
        print("example",p,audit(p))
    for key in sorted(C):
        print(key,C[key])

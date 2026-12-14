#!/usr/bin/env python3
"""Exact diagnostic for 2674. Geometry and all-order bounds are in theorem.md."""
from fractions import Fraction as Q
from itertools import combinations, product

Dcap = Q(231, 200)
assert Dcap**2 > Q(4, 3)
assert 35+10*Dcap-34*Dcap**2 > 0
assert (Dcap+1)*(1-2*Dcap/3) > Q(49, 100)
assert 2*(Dcap+1)/3 < 3-Dcap
assert 2*(Dcap-1) < (Dcap+1)/3
assert Q(1, 4)/Q(7, 9) < Q(3, 5)**2
assert (Q(49, 125)+Q(2, 9)/Q(49, 125))/2 < Q(3, 5)
assert 4*Q(49, 125)*Q(4, 5)**2 > 1
assert (5*Dcap-1)**2 < 27 and (1+Q(2, 9))**2 < 3
assert Q(2, 3) < Q(139, 200) < Q(7, 9)
assert Q(22, 7)/42 < Q(3, 40)
assert 3-Q(9, 2)*Q(3, 40)**2 > Q(29, 10)
assert Q(29, 10)**2 > 7

# In the boundary tuple only the two possible cross pairs are opposite
# disjoint sides, and they each refer to different bare ends.
circle = ((0, 0), (1, 0), (0, 1), (1, 1))
cross = ({(0, 0), (1, 1)}, {(1, 0), (0, 1)})
assert len(cross[0] | cross[1]) == 4
assert all(abs(circle.index(a)-circle.index(b)) % 2 == 1
           for a, b in cross)
nominee_cases = 0
for g, h in product(range(4), repeat=2):
    chosen = {(i, s) for i, mask in enumerate((g, h))
              for s in range(2) if (mask >> s) & 1}
    for actual in product((None, 0, 1), repeat=4):
        # The number is a site label within one support, so duplicate
        # extrema at one support coalesce, and the other support cannot
        # alias that actual single.
        nominees = {(s % 2, v) for s, v in enumerate(actual)
                    if (s//2, s % 2) not in chosen and v is not None}
        assert len(nominees) <= 4-len(chosen)
        if not chosen:
            assert sum(u == 0 for u, _ in nominees) <= 2
        nominee_cases += 1
print("bare repeated-extreme diagnostics", nominee_cases)

# An independent direct charge calculation. For each cyclic component
# word and allowed activation, actually pool both adjacent nominal
# lists of touched bare components and deduplicate bought double jumps.
# The L_ins terms cancel by testing main allowance with zero leaf extras.
states = tuple(product((0, 1), (0, 1))) + ((2, 0),)
checked = tight = shared_bought = wrap_touched = 0
for k in range(3, 7):
    indices = tuple(range(k))
    nxt = tuple((g+1) % k for g in indices)
    prev = tuple((g-1) % k for g in indices)
    for w in product((0, 1), repeat=k):
        beta = sum(w)
        typ = [w[g]+w[nxt[g]] for g in indices]
        for v in product(states, repeat=k):
            js = [z[0] for z in v]
            act = [z[1] for z in v]
            fs = [2-j for j in js]
            f = sum(fs)
            gamma = sum(act)
            touch = {c for c in indices if w[c] and
                     ((js[prev[c]] == 0 and act[prev[c]]) or
                      (js[c] == 0 and act[c]))}
            requests = [g for c in touch for g in (prev[c], c) if js[g]]
            bought = set(requests)
            shared_bought += len(requests) > len(bought)
            wrap_touched += 0 in touch

            path = same_gap = different_bare = added_j1 = 0
            app = apb = abb = 0
            for g in indices:
                jj, flag, typg = js[g], act[g], typ[g]
                if typg == 0:
                    path += (3+flag, 2, 0)[jj]
                elif typg == 1:
                    path += fs[g]
                elif jj == 0 and not flag:
                    different_bare += 1
                if jj == 0 and flag:
                    app += typg == 0
                    apb += typg == 1
                    abb += typg == 2
                same_gap += jj if g in bought else max(0, jj-1)
                if jj == 1 and flag and g not in bought:
                    added_j1 += 1
            mate = between = 0
            for c in indices:
                if not w[c]:
                    continue
                g, h = prev[c], c
                if js[g] == js[h] == 0 and c not in touch:
                    mate += 2
                else:
                    mate += fs[g]+fs[h]
                between += js[g] > 0 and js[h] > 0
            total = path+same_gap+different_bare+added_j1+mate+between
            assert len(touch) <= apb+2*abb
            assert total <= k+f+beta+gamma
            if not gamma:
                slack = sum(w[c] and js[prev[c]] == js[c] == 0 for c in indices)
                assert total <= k+f+beta-slack
            # Check the expanded algebra at variable pin and missing-mark
            # counts; detached Z and L are verified just below.
            i = gamma % 3
            b = 2*gamma+beta % 3
            e, seams = (k+f) % 5, (k+beta) % 4
            a3 = (k-beta)//2
            t = 3*(k-beta)+2*beta+(k+beta) % 7
            j = 2*k-f
            n = t+e+j+i+seams
            unit = t-k+beta-b+e+2*j+2*seams
            retained_surplus = unit-n-seams
            assert retained_surplus == k+beta-f-b-i
            L, L_ins, Z = 2, 1, seams//2
            bound = (t+e+b-(2*k-a3)-L) + (k+f+beta+gamma+L_ins) + 3*i + (seams-Z)
            assert bound == n-2*retained_surplus-(k-a3+b)+3*beta+gamma-(L-L_ins)-Z
            tight += total == k+f+beta+gamma
            checked += 1
assert checked == sum(10**k for k in range(3, 7))
assert shared_bought > 0 and wrap_touched > 0
print("cyclic charge profiles", checked, "ceiling ties", tight,
      "shared double charges", shared_bought, "touched wrap", wrap_touched)

def pair(a, b):
    return tuple(sorted((a, b)))

def minor(a, n):
    return min(a % n, -a % n)

def check_control(lengths, enlarged, normal_doubles, seam_count):
    k = len(lengths)
    sizes = [3 if i == enlarged else 1 for i in range(k)]
    N = sum(lengths)+sum(sizes)
    assert (N % 2) and N >= 21
    m = (N-1)//2
    run = []
    mid = []
    a = 0
    for n, g in zip(lengths, sizes):
        run.append(list(range(a, a+n)))
        mid.append(a+n+g//2)
        a += n+g
    assert a == N
    active = set().union(*map(set, run))
    D = {pair(a, b) for u in run for a, b in zip(u, u[1:])}
    unit = {pair(a, b) for u in run for a,b in zip(u, u[3:])}
    for i, q in enumerate(mid):
        if i != enlarged:
            unit.add(pair((q-2) % N, (q+1) % N))
            unit.add(pair((q-1) % N, (q+2) % N))
    actual = {m:set(), m-1:set()}
    for a,b in combinations(sorted(active), 2):
        step = minor(m*(a-b), N)
        if step in actual:
            actual[step].add((a,b))
    assert (actual[m], actual[m-1]) == (D, unit)
    q = mid[enlarged]
    pin_ray = (2*m*q) % (2*N)
    rays = {pin_ray}

    def farthest(ray):
        ang = {x:minor(2*m*x-ray, 2*N) for x in active}
        f = max(ang.values())
        return f, {x for x, z in ang.items() if z == f}

    def add(ray, shift, loc):
        ray %= 2*N
        assert ray not in rays
        rays.add(ray)
        assert farthest(ray) == (N-shift, {(loc-shift) % N, (loc+shift) % N})
    assert farthest(pin_ray) == (N-3, {(q-3) % N, (q+3) % N})
    add(pin_ray+N, 2, q)
    j = 1
    if normal_doubles:
        for g, v in enumerate(mid):
            if g != enlarged:
                add(2*m*v, 1, v)
                add(2*m*v+N, 2, v)
                j += 2
    if seam_count:
        assert seam_count <= lengths[0]-4
        for u in run[0][2:2+seam_count]:
            assert 2 <= u <= lengths[0]-3
            add(2*m*u, 1, u)
    # Every other selected radius-r4 junction has a different direction
    # from the antipode of the pin; no coincidences are inferred numerically.
    assert len(rays) == 1+j+seam_count
    a3 = lengths.count(3)
    beta = lengths.count(2)
    n = len(active)+j+seam_count+1
    r_ret = len(unit)+2*j+2*seam_count-n-seam_count
    f = 2*k-j
    assert r_ret == k+beta-f-2-1
    assert r_ret+seam_count > 0
    bound = -2*r_ret-(k-a3+2)+3*beta+1-seam_count
    return n, r_ret, bound, len(rays)

mixed = all_bare = rays = 0
for beta in range(16):
    for diff in range(0, 15, 2):
        T = 2*beta+12+(beta % 2)+diff
        s = 2*beta+8
        n, r_ret, bound, rc = check_control(
            [T]+[2]*beta+[3, 3], beta+1, False, s)
        assert r_ret == -5 and bound == 2*beta+8-s == 0
        mixed += 1
        rays += rc
for k in range(7, 44, 2):
    n, r_ret, bound, rc = check_control([2]*k, k-1, True, 0)
    assert n == 4*k and r_ret == 2*k-4 and bound == 7-2*k < 0
    all_bare += 1
    rays += rc
print("real control incidence", mixed, "mixed", all_bare, "all-bare",
      rays, "rays")
print("all diagnostics passed")

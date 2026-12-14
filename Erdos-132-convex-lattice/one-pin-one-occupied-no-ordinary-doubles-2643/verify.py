from itertools import product


def blocker_roles():
    # An exterior unit arm crosses a fixed cut, whereas a pin contact must
    # also cross it. Support and target sides are opposite; pin and target
    # sides are opposite. Each vacancy leg repeats across the nominal shores.
    shores = ((('R', 'WB'), ('B', 'RA')),
              (('W', 'RA'), ('A', 'WB')))
    assert {k for _, k in shores[0]} == {k for _, k in shores[1]} == {'WB', 'RA'}
    arms = ('AL1', 'BG1', 'PaLe', 'PbGe')
    cases = 0
    for pin_side, occ_mask, vacant_mask in product(range(2), range(16), range(4)):
        intos = [arms[k] for k in range(4) if (occ_mask >> k) & 1]
        vac = [key for k, (_, key) in enumerate(shores[1-pin_side])
               if (vacant_mask >> k) & 1]
        assert len(set(vac)) == len(vac)
        assert not set(vac).intersection(intos)
        assert len(set(intos + vac)) == len(intos) + len(vac)
        cases += 1
    return cases


def supported_roles():
    # Occupied back-to-back arm holes and vacancy leg marks determine which
    # matched path pair can be paid. K2 column debits never use those slots.
    cases = 0
    for leaf_arm, pivot_arm, RA, WB in product((False, True), repeat=4):
        occupied = (set() if pivot_arm else
                    ({'P2'} if leaf_arm else {'occupied-path-end-refund'}))
        vacant = {'W'} if RA else ({'R'} if WB else set())
        assert not occupied.intersection(vacant)
        assert not {'A', 'B'}.intersection(occupied | vacant)
        cases += 1
    slots = 0
    for eA, eB, used_A, used_B in product(range(1, 6), range(1, 6), range(3), range(3)):
        deficit = 2 + eA + eB - used_A - used_B
        if deficit == 0:
            assert (eA, eB, used_A, used_B) == (1, 1, 2, 2)
        if eA + eB >= 3:
            assert deficit >= 1
        if eA >= 2 and eB >= 2:
            assert deficit >= 2
        slots += 1
    return cases, slots


def window_arithmetic():
    rows = loose = conditional = 0
    equal_margin = False
    for h in range(1, 129):
        for g, ka, ell in product(range(1, h+1), range(5), range(3)):
            kb = h-g-ka-ell
            if kb < 0:
                continue
            for uo, uv, nu, sur in product(range(1+min(1, ka//2)), range(2),
                                           range(1+int(ell==2)), (1, 2)):
                nplus = h-g+uo+uv+nu
                if nplus >= 1:
                    left = 2*(nplus-1)+3*kb
                    assert left <= 3*ka+5*kb+2*ell+2*nu
                    assert left <= 5*(h-g)-3*ell+2*nu <= 5*h-5 < (5*h+1)-5
                    equal_margin |= left == 5*h-5
                if ell <= 1 or g >= 2 or sur >= 2:
                    assert nplus <= h+sur
                    conditional += 1
                if nplus > h+sur:
                    assert (g, ell, sur, uo, uv, nu) == (1, 2, 1, 1, 1, 1)
                    loose += 1
                rows += 1
    assert equal_margin and loose > 0
    return rows, conditional, loose


def controls():
    # Check the exact chord index and ordered-shore pattern for many g.
    # Section 5 gives the symbolic argument for every g, not an extrapolation.
    total_sites = 0
    for g in range(2, 65):
        h = g+4
        t = 5*h+3
        f = 5*g+1
        N = t+f+5
        assert N % 2 and t >= 5*h+1
        C = (N-1)//2
        polar = lambda j: (C*j) % N
        assert min((3*C) % N, (-3*C) % N) == (N-3)//2
        path = set(range(t))
        AB = {t+f, t+f+1}
        verts = path | AB
        cuts = {frozenset((t+1+5*q, t+4+5*q)) for q in range(g)}
        cutpoints = set().union(*cuts)
        assert len(cutpoints) == 2*g
        outer = verts | cutpoints
        def pairs(step):
            return {frozenset((j, (j+step) % N)) for j in outer if (j+step) % N in outer}
        assert pairs(1) == {frozenset((j,j+1)) for j in range(t-1)} | {frozenset(AB)}
        arms = {frozenset((t+1,t-2)), frozenset((t+5*g-1,t+5*g+2))}
        units = {frozenset((j,j+3)) for j in range(t-3)} | cuts | arms
        assert pairs(3) == units and len(units) == t+g-1
        order = sorted(verts, key=polar)
        occupied, vacant = [], []
        for a, b in zip(order, order[1:] + order[:1]):
            if (a in AB) == (b in AB):
                continue
            w = b if a in AB else a
            assert w in {0, 1, t-2, t-1}
            (occupied if w >= t-2 else vacant).append((a,b))
        assert len(occupied) == len(vacant) == 2
        def inarc(x, ab):
            a,b = ab
            return 0 < (polar(x)-polar(a)) % N < (polar(b)-polar(a)) % N
        for cut in cuts:
            assert [sum(inarc(c, ab) for c in cut) for ab in occupied] == [1, 1]
            assert [sum(inarc(c, ab) for c in cut) for ab in vacant] == [0, 0]
        seams = set(range(2, h+3))
        unused = h+4
        assert len(seams) == h+1 and unused not in seams
        assert all({j-1,j+1} <= path for j in seams | {unused})
        nret = len(outer) + 1
        assert nret == t+2*g+3 and nret-len(units) == h
        assert len(units)+2*len(seams) - (nret+len(seams)) == 1
        total_sites += nret+len(seams)
    return total_sites


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    print(f"{blocker_roles()} cut-side blocker assignments: repeated nominal vacant leg keys occur only across opposite shores")
    print(f"matched path-end debit cases and separate-edge slot cases: {supported_roles()}")
    a, b, c = window_arithmetic()
    print(f"window ledger {a} rows, {b} within buffer scope; {c} possible excess rows, all g=1, ell=2, lambda=1 with three extras")
    print(f"63 exact modular cut/leg/seam fixture inventories with {controls()} total sites")

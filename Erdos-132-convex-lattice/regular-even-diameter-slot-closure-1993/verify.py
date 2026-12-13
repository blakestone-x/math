"""Auxiliary exact checks for the two distance ledgers.

The geometric proof is not an inference from these finite words or flags.
All scalar checks use integers; half-units are counted after doubling.
"""
from itertools import product

# Each contact relation is represented literally, including diameter anchors
# (0,0), (s+1,l+1) on opposite active ends. First locate the mutually
# exposed d-cells by immediately adjoining every row/column contact block.
def flanks(cells, s, l):
    row = [[] for _ in range(s+2)]
    col = [[] for _ in range(l+2)]
    for x, y in cells:
        row[x].append(y)
        col[y].append(x)
    left = set()
    right = set()
    for a, values in enumerate(row):
        assert max(values)-min(values)+1 == len(values)
        for b in (min(values)-1, max(values)+1):
            left.add((a,b))
    for b, values in enumerate(col):
        assert max(values)-min(values)+1 == len(values)
        for a in (min(values)-1, max(values)+1):
            right.add((a,b))
    return {(a,b) for a,b in left & right
            if not (a in (0,s+1) and b in (0,l+1))}

paths = masks = equality = 0
for length in range(8):
    for moves in product(((1,0),(0,1),(1,1)), repeat=length):
        paths += 1
        s = l = 1
        cuts = {(s,l)}
        bad_at_breaks = set()
        for ds, dl in moves:
            if ds and dl:
                bad_at_breaks.update(((s+1,l),(s,l+1)))
            s += ds
            l += dl
            cuts.add((s,l))
        assert len(cuts) == s+l-1-len(bad_at_breaks)//2
        corners = {(0,1),(1,0),(s+1,l),(s,l+1)}
        for flags in product((0,1),repeat=4):
            masks += 1
            marks = {z for z,f in zip(sorted(corners),flags) if f}
            long = cuts | marks | {(0,0),(s+1,l+1)}
            cand = flanks(long,s,l)
            absent = corners-marks
            assert absent <= cand and bad_at_breaks <= cand
            assert not absent & bad_at_breaks
            # Removing any subset of absent corners and both cells at any
            # set of breaks thus spends the corresponding number of positions.
            cap = s+l-1+len(absent)
            assert len(cand) <= cap
            equality += len(cand)==cap
print("cut paths / corner masks / equality before losses:",paths,masks,equality)

occupied = 0
# status per directed slot: 0 neither, 1 active half, 2 marked single.
for flags in product(range(3), repeat=2):
    for loss in product(range(2),repeat=2):
        if any(v==2 and not lost for v,lost in zip(flags,loss)):
            continue
        for rec in range(int(sum(loss)==2)+1):
            # Minimal unused-slot credit (further unused slots only help).
            occupied += 1
            paid = sum(loss)*2 + sum(v!=0 for v in flags)
            need = sum(flags)+2*rec
            assert paid >= need
print("occupied endpoint ledgers:", occupied)

vacant = 0
for flags in product(range(3),repeat=4):
    for rec in range(2):
        # Either no junction, or an unmarked / marked junction on side 0.
        for junction in range(3):
            if junction and (rec or 2 in flags[:2]):
                continue
            if junction==2 and any(flags[:2]):
                continue
            forced = {k for k,v in enumerate(flags) if v}
            if junction:
                forced.update((0,1))
            if rec:
                forced.update(range(4))
            z = flags.count(2) if rec else 0
            for unused in range(len(forced),5):
                vacant += 1
                EA = 4-unused
                cost = sum(flags)+2*(rec+(junction==2))+EA-unused-z
                assert cost <= 2*(2-int(junction!=0))
print("vacant ledgers:", vacant)

# q=occupied jumps; the unit count imposes i+ell+a+3v-j<h.
# Check the two-ledger subtraction with literal sample counts using the
# entire sum of i, ell and a as the only independent defect input.
global_checks = 0
for h in range(3,161):
    for v in range(h+1):
        for j in range(v+1):
            defect = h-1-3*v+j
            if defect<0:
                continue
            for extra in {0,defect//2,defect}:
                i = extra//2
                a = extra-i
                ell = defect-extra
                # subtract c+e from both n and pair counts
                n0 = 2*h+i
                N0 = 3*(h-v)-ell-a+j
                d0 = -(h-v)+a+2*h+2*i+2*v-j
                assert (N0-n0,d0-n0)==(1,-1-ell)
                global_checks += 1
print("global threshold checks:", global_checks)

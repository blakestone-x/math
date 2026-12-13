"""Exact finite diagnostics for the three-disjoint-diameters no-cut proof.

No search over realizations: use the proved implications for each mask.
Run python3 verify.py, without -O. Only the standard library is used.
"""

from fractions import Fraction as F
from collections import Counter
from itertools import combinations, product
from math import comb

assert __debug__
A = set(range(6))
edge = lambda i,j: frozenset((i%6,j%6))
side = {edge(i,i+1) for i in A}
leg = {edge(i,i+2) for i in A}
mate = {edge(i,i+3) for i in A}
assert len(side|leg|mate) == comb(6,2) == 15
next_chords = [e for t in range(3)
               for e in (edge(t+2,t+1),edge(t+4,t-1))]
assert len(next_chords) == len(set(next_chords)) == 6
assert set(next_chords) == side

# Junction i = supports i,i+1. A single and a junction can meet
# on the opposite rows precisely when the mate of the support
# belongs to the junction.
def owners(j):
    return edge(j,j+1)

def opposite_products(j,h):
    return sum((e+3)%6 in owners(h) for e in owners(j))

counts = Counter()
for j,h in combinations(range(6),2):
    offset = min(h-j,6-(h-j))
    mult = opposite_products(j,h)
    assert mult == {1:0,2:1,3:2}[offset]
    counts[mult] += 1
assert list(counts[k] for k in (0,1,2)) == [6,6,3]
print("active sides, legs, diameters:",len(side),len(leg),len(mate))
print("junction pairs at row multiplicities 0,1,2:",[counts[k] for k in (0,1,2)])

# For step r its two legs are r -- (r+4), (r+3) -- (r+1).
jumps = [{edge(r,r+4),edge(r+3,r+1)} for r in range(3)]
assert set.union(*jumps) == leg
assert sum(map(len,jumps)) == len(leg)

def powerset(seq):
    seq = tuple(seq)
    for bits in product(range(2), repeat=len(seq)):
        yield {x for x,b in zip(seq,bits) if b}

def good(c,miss):
    return all(edge(c+3,c+u) not in miss for u in (-1,1))

prog = Counter()
minroom = {}
high = nlow = 0
for miss in powerset(sorted(leg,key=lambda e:sorted(e))):
    k = len(miss)
    if not 1 <= k <= 4:
        continue
    deficit = [len(e & miss) for e in jumps]
    for J in powerset(range(6)):
        j = len(J)
        full = [len({r,r+3} & J) for r in range(3)]
        for i in range(1,j-k):
            assert j>=1+i+k
            if max(full) <= 1:
                assert (k,i,j)==(1,1,3)
                # Only possible singles occur at mates of the leg
                # endpoints, each forcing its own end of that jump.
                bad = [r for r in A if not good(r,miss)]
                assert len(bad)==2
                mleg = next(iter(miss))
                assert {(r+3)%6 for r in bad}==mleg
                affected = deficit.index(1)
                choices = [{(r-1)%6,r}&{affected,affected+3} for r in bad]
                assert sum(bool(L & J) for L in choices)==1
                high += 1

            specials = sum(x==0 and y>=1 for x,y in zip(full,deficit))
            extras = 0
            saving = 0
            possible_exc = []
            for r in range(3):
                rows = [c for c in (r,r+3) if good(c,miss)]
                if deficit[r-1]==deficit[r]==1 and len(rows)==1:
                    c = rows[0]
                    if {(c-1)%6,c}<=J:
                        possible_exc.append(r)

            if max(deficit)<2:
                category = "no E"
            elif all(x==2 or y<2 for x,y in zip(full,deficit)):
                category = "all E endpoints selected"
                assert specials==0 and len(possible_exc)<=1
            else:
                assert deficit.count(2)==1 and k<=3
                assert not possible_exc
                e = deficit.index(2)
                if j==5:
                    category = "E, five endpoints"
                    assert i<=2 and specials==0
                    # E mark plus the internal tie if i=2.
                    extras = 1+comb(i,2)
                else:
                    assert (j,i,k)==(4,1,2)
                    if full[e]==1:
                        category = "E, four, split"
                        assert specials==0
                        # One inactive mark or one active mark.
                        extras = 1
                        empty = [c for c in A if not ({(c-1)%6,c}&J)]
                        lost = next(iter({e,e+3} - J))
                        assert len(empty)<=1 and set(empty)<=owners(lost)
                    else:
                        category = "E, four, together"
                        assert specials==1 and full[e]==0
                        extras = 2
                saving = sum(full[h]==2 and deficit[h]==0
                             for h in ((e-1)%3,(e+1)%3))
            for exc in powerset(possible_exc):
                forced = {h for r in exc for h in (r,(r-1)%3)
                          if full[h]==2}
                room = j-k-i-specials-extras+len(forced)+saving-len(exc)
                assert room>=0,(miss,J,i,category,exc)
                minroom[category] = min(minroom.get(category,99),room)
                prog[category] += 1
                nlow += 1

print("large-deficit reduced masks:",high)
print("small-deficit mask and exception choices:",nlow)
for category in sorted(prog):
    print(category,prog[category],"minimum slack",minroom[category])

# Exact scalar bounds used for the small-deficit vertex argument.
D0=F(231,200)                        # D <= 2/sqrt(3) < D0
d0=2-D0
assert 3*D0**2>4 and 2*d0**2>D0**2
assert d0**2+d0>1 and d0<1          # d(2-d^2)>1 for d0<d<1
# sqrt(3) > 173/100. Check both endpoints of the concave test.
rt=F(173,100)
assert rt**2<3
assert rt-(D0-1)>(D0+1)/rt
assert rt-1>(D0**2-1)/rt

# Near-root determinant identity: after squaring, 4 times the
# difference is d^2(2-z^2)^2 - 1. Sample only as an algebra check.
tests=0
for q in range(85,100):
    d=F(q,100)
    for a in range(1,q+1):
        z=F(a,100)
        det2=(1-z*z/2)**2*(d*d-F(1,4))-z*z*(1-z*z/4)/4
        assert 4*det2==(d*(2-z*z))**2-1 and det2>0
        tests+=1
print("determinant identity samples:",tests)
assert [1+(comb(n,2)-3)//(n+1) for n in (10,11,12)]==[4,5,5]
def spectrum(S):
    def sq(a,b):
        x,y=a[0]-b[0],a[1]-b[1]
        return x*x+x*y+y*y
    c=Counter(sq(a,b) for a,b in combinations(S,2))
    return tuple(c[k] for k in sorted(c))
S={(i,j) for i in range(5) for j in range(5-i)}-{(0,0),(0,4),(4,0)}
assert [spectrum(S-{v}) for v in ((0,1),(0,2),(1,1))] == [
    (21,13,10,9,2),(20,12,10,10,3),(18,12,10,12,3)]
assert spectrum(S)==(24,15,12,12,3)
print("small spectra: 3 deletions and the 12-site triangular set verified")

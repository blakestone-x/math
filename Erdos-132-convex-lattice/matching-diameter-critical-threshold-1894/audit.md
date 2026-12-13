# 1894 independent verification — PASS

Input packet general_132_persistent_2125/critical_match_v1, exact SHA256:

- theorem.md ff6f8ce7f49cd5ba78582d03efe8e757e592b295704f3667809a5c0cc4155b5d
- verify.py 06a7b84e4c6c7cd42c1f36fb08512242fb30deffdb77af4ca7b276776f60d43d
- replay.txt e45ee17cf324c41d288a26079e4fd8958e00abaec8da2681ec7b49807c776f23

I independently checked the geometry against the 1871 dichotomy and
the 1872 leaf-charge proof, and cold-ran python3 -B verify.py with an
exact diff against replay.txt (200 algebraic corner tests and 66,690
charge extremes). These checks are not used to infer the geometric lemma.

1. At the critical identity, D²+m²−1=√3 Dm, and the lens half-angle
   obeys cos(φ−π/6)=√3 m/4+ℓ/2=D/2. Normalize a=(0,0),t=(D,0),
   x on the m-circle at signed angle α. The inequality tx≤1 implies
   |α|≤π/6. On the a-circle lens arc, separation from α is ≤φ, with
   equality only at the opposite arc endpoint and |α|=π/6, forcing
   tx=1. On the t-circle arc the angle from ta to tx is ≤asin(m/D)
   <π/6, so maximum separation (always <π) is attained only at an
   arc endpoint. The squared distance to x has no interior maximum.
   Every possible unit neighbor w other than t is distinct from a
   (ax=m), hence belongs to the lens by the matching. Equality puts
   it at a corner, so x,t,w are equilateral of side one.
2. The three 60-degree generator sectors at the equilateral corners
   and their negatives do cover all directions. The lower projection
   bound at T follows from 2(z−T)·(V−T)≥|z−T|² for each other
   corner V; nonnegative combinations yield the same nonnegative
   sign. The upper bound follows from |z−T|≤1. Thus the common
   disk intersection has diameter ≤1. Since x is not a diameter
   endpoint there are at most two diameters incident with {x,t,w};
   another diameter misses all three, with both ends forced into
   that intersection by the *entire* matching. Contradiction.
   Thus x has only t as a unit neighbor, since x∈B guarantees
   existence. Its nearest active pair is unique by t's unique mate.
3. Independently for the count: 1871's boundary estimate on B and
   critical A–A exclusion apply with the global m even if I is nonempty.
   They give M_H≤b+c≤b+S. Its three-direction inequality gives
   D≤2/√3<√2. On H the two largest levels and all their pairs are
   retained; every point meets one, L=0 and l=S. The last displayed
   derivation in the 1872 leaf charge gives N≤h+q+v with v+2q≤b−S.
   Thus M_H+N≤h+2b, as stated. For I empty both counts exceeding
   h would require b≥a+2 integrally; the n≥13 automatic hypothesis
   follows by the separate perimeter check in 1871. With I nonempty
   these are not bounds for all minimum pairs: at most 6|I|−e_m(I)
   more by the degree-six packing argument. The manuscript keeps
   that distinction and does not claim full critical matching closure.

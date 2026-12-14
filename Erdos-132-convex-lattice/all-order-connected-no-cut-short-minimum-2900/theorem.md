# Order-free short-minimum rarity for a connected no-cut diameter tree (2900)

Let \(S\) be a finite set of \(n\) distinct planar sites. Normalize its two largest realized distances to \(D>1\) and one, put \(m=\min_{X\ne Y}|XY|\), and call a realized distance rare if it occurs on at most \(n\) unordered pairs. Suppose the original diameter graph apart from isolates is one tree. In its extreme-mate reduction, the retained path has \(r\) vertices and \(u\) original strictly intermediate fan mates are suppressed; these are true leaves and are not deleted from any count. Suppose no unit pair joins two diameter-isolates (no cut), and let \(i\) count original diameter-isolates without a unit partner (pins).

For \(j\ge1\) put \(c(j)=\lfloor3j-\sqrt{12j-3}\rfloor\) and put \(c(0)=0\). Define the following sufficient upper bounds, not asserted to be attained:
\[
  (G_0,G_1,G_2,G_3,G_4,G_5)=(0,3,6,10,15,20),\qquad
  G_j=3j+\left\lfloor5c(j)/6\right\rfloor\quad(j\ge6).
\]

**Theorem.** Assume \(m<D-1\).
* If \(r\ge8\) and \(r\ge G_i-i\), the original set has two distinct rare distances. In particular, this holds for \(r\ge8,\ i\le3\), for \(r\ge11,\ i\le4\), or for \(r\ge15,\ i\le5\).
* If \(r=7\), the same conclusion holds for \(i\le2\); for \(i=3\) it also holds if \(D+3m<\sqrt3\). The latter strict inequality is automatic at \(m\le w/\sqrt2\), where \(w=\sqrt{D^2-1/4}-\sqrt3/2\).

Consequently an omission-count condition without any pin-count assumption is \(u\ge r-5\) at \(r\ge8\), and \(u\ge3\) at \(r=7\), in the full stated short range \(m<D-1\). At \(r=7\) in the narrower band \(m\le w/\sqrt2\), \(u\ge2\) suffices.

There is no order restriction, no rank-palette hypothesis and no selected-seam requirement. The range \(m\ge D-1\), unit pairs between isolates, and other component counts are outside the statement.

## 1. The original counts and original angular scale

The original diameter tree gives the rare length \(D\). If the original unit is rare, we are done. Otherwise let \(B=n-r-u-i\) be the number of supported original isolates, \(e\) the original number of active unit marks, and \(J\) the number of original isolates with two unit supports. The original rolling order and supporting disk intersection in [2265 §§1–2][word], before the separate minimum assumption of that source, give \(e\le r-1,\ J\le r\), exactly two supports at a junction, and every remaining supported isolate with one support. The strict feasibility in that argument is by the bounding-box center because it already proves \(D<\sqrt2\) from three genuinely disjoint original diameters. No lower bound on the number of isolates or on the number of actual unit junctions is used. Since there is no cut,
\[
               n+1\le\mu(1)=e+B+J\le n+r-1-u-i,
               \qquad u+i\le r-2.                              \tag{1}
\]
All terms describe the original sites, not the retained path's vertex set on its own.

The original retained diameter vectors rotate positively through successive full turns \(x_1,\ldots,x_{r-2}\), strictly under the half-period. Two adjacent turns satisfy \(x_kx_{k+1}\ge\tau^2\), \(\tau=\arccos((D+1)/(2D))\). The local argument of [2849 §1][angle] uses Ptolemy on the actual original three-edge subpath: the two outer diameters cross, its nondiameter end chord is at most one, and hence \(\sin(x_k/2)\sin(x_{k+1}/2)\ge(1-D^{-1})/4\); log-sine concavity gives the product bound. The two actual nondiameter closing legs give a wrap gap at least \(2\psi\), where \(\psi=\arccos(1/D)\). This is the original angle calculation, not an invocation of the matching conclusion or its hypotheses.

For \(r\ge8\), use the first six turns in three disjoint adjacent pairs, and retain the wrap. It follows that \(6\tau+2\psi\le\pi\). At \(D=1.143\), \(\tau>.3555,\ \psi>.5055\) by exact cosine bounds, and \(6(.3555)+2(.5055)>22/7\). Since the two angles increase with \(D\), \(D<1.143\). Consequently \(D+3m<4D-3<1.572<\sqrt3\).

For \(r=7\), give the four overlapping adjacent products weights \(2/3,1/3,1/3,2/3\). The odd and even turn geometric means have product at least \(\tau^2\), so \(\sqrt{24}\tau+2\psi\le\pi\), as in the scale portion of [2854 §1][seven]. At \(D=1.194\), the rational guards give \(\tau>.4058,\ \psi>.578,\ \sqrt{24}>4.898\), contradicting \(\pi<22/7\). Hence \(D<1.194\), \(D+2m<3D-2<1.582<\sqrt3\), and \(w<.219\) by its defining quadratic. If \(m\le w/\sqrt2\), then \(D+3m<1.194+3(.219)/1.414<1.659<\sqrt3\). The displayed decimal bounds are exact rational comparisons checked in [verify.py](verify.py).

## 2. Supported boundary and pin debit

A minimum pair with an active endpoint is between true sibling leaves. Indeed a diameter mate of either endpoint must be at distance \(>1\) from the other endpoint by \(m<D-1\), and is therefore a diameter mate of both. Symmetry and the absence of a diameter cycle give the same singleton mate set. A minimum sibling pair cannot skip another true leaf along the short mate arc, as the chord increases strictly along it. At most one retained true leaf belongs to any pivot in this nonstar component, so these minimum sibling pairs number at most \(u\), as in the original [2778 Theorem A][contact] argument. In particular **no** mixed active–isolate minimum occurs.

For a supported isolate \(Z\), choose an original unit support \(R_Z\), and let \(N_Z=Z-R_Z\). Every other original isolate \(W\) lies within one of \(R_Z\), so
\[
     N_Z\cdot(Z-W)\ge |Z-W|^2/2,\qquad
     |N_Z-N_{Z'}|\le D+|Z-Z'|.
\]
The first inequality strictly exposes each supported site. If a minimum chord between supported sites skipped a supported vertex on each side, the two endpoint normals would have angular separations exceeding \(120^\circ\) along both complementary arcs: at a skipped vertex each base triangle has angle at the skipped vertex at most \(60^\circ\) (its opposite chord is shortest), and strict exposure makes the normal separation through that side larger than the sum of the other two angles. By \(D+m<\sqrt3\), the minor separation of the two endpoint unit normals is strictly below \(120^\circ\), impossible. This is the supported-boundary comparison of [2249 §2][support]; it does not use pin independence. Thus at most \(B\) supported-to-supported minimum pairs occur (the statement for \(B\le2\) is immediate).

For the same local normal argument, all supported minimum neighbors of one pin are at mutual distances at most \(2m\). Whenever \(D+2m<\sqrt3\), their unit normals fit in one arc shorter than \(120^\circ\). For this elementary arc implication, lift the directions to within \(120^\circ\) of one direction; their lifted spread is strictly below \(240^\circ\), and pairwise minor separations below \(120^\circ\) then force the extreme lifted separation below \(120^\circ\). Their minimum rays at the pin have pairwise angular gaps at least \(60^\circ\); the strict exposure inequality puts each support normal in the angular cell of its own ray. Four occupied cells would traverse at least two whole intermediate cells of width at least \(60^\circ\), impossible. Each pin therefore has at most three supported minimum neighbors.

When \(D+3m<\sqrt3\), the support normals of the two contact triples at any adjacent pins also fit in one such short arc, since a cross pair of contacts is at distance at most \(3m\). The second, local unsupported-site comparison of [2249 §2][support] then shows that pins attaining three supported minimum contacts are independent in the pin minimum graph. Its hypotheses are precisely these common normal arcs, strict exposure, and actual angular cells, all verified here. We do not invoke that independence under the weaker \(D+2m\) condition.

Let \(h\) be the edge count of the original pin minimum graph and \(\tau_P\) its minimum vertex-cover size. Under \(D+3m<\sqrt3\), the pins with fewer than three supported minimum neighbors cover all \(h\) edges by the preceding independence. Thus the number of pin-to-supported minimum pairs is at most \(3i-\tau_P\), and the total count of isolate–isolate minimum pairs incident with pins is at most
\[
                            3i+h-\tau_P.                        \tag{2}
\]
Degree in the pin minimum graph is at most six, since rays to original equal minimum neighbors have angular gaps at least \(60^\circ\); therefore \(h\le6\tau_P\). The radius-\(m/2\) disks centered at the pins have disjoint interiors, and a contact means exactly one pin minimum pair. The upper inequality (5) in [Harborth's primary solution to Problem 664A][harborth] gives \(h\le c(i)\), including the trivial \(i=0,1\) conventions. It follows that
\[
                h-\tau_P\le h-\lceil h/6\rceil
                  =\lfloor5h/6\rfloor\le\lfloor5c(i)/6\rfloor.
\]
Only the contact-number upper bound is used: no existence of its extremal packing for these original pins, or equality in (2), is required. For \(i=0,\ldots,5\), the small-graph bound is sharper or equal: \(c(i)=0,0,1,3,5,7\), and \(h-\tau_P\le0,0,0,1,3,5\). In particular three edges on three vertices form a triangle needing two cover vertices; on four vertices a cover of one accounts for at most three edges, and on five for at most four. This proves the stated \(G_i\) bounds.

## 3. Rarity and scope

Under the \(D+3m\) scale, summing actual minimum pair types now gives
\[
                        \mu(m)\le u+B+G_i=n-r-i+G_i .
\]
It is at most \(n\) whenever \(r\ge G_i-i\), giving the theorem for \(r\ge8\) and its specified \(r=7,i=3\) variant. For \(r=7,i\le2\), use only \(D+2m<\sqrt3\). The crude pin-related upper count \(3i+\binom i2\) then suffices, since \(3i+\binom i2\le7+i\) for \(i=0,1,2\). This proves the larger \(m<D-1\) band there without invoking independence.

For the consequences without a pin-count hypothesis, (1) gives \(i\le3\) when \(u\ge r-5\), and \(i\le2\) when \(r=7,\ u\ge3\). If \(r=7,\ u\ge2\), (1) gives \(i\le3\), and the verified \(m\le w/\sqrt2\) scale suffices. Since \(m<D-1\) and \(D<1.194\), the rare minimum here is distinct from the diameter and unit.

The support-normal local method is from [2249][support], and the direct all-isolate Harborth bound is already recorded in [2778 Theorem A][contact]. This result uses the no-cut boundary population plus a cover debit on the original pins; it does not need the separate \(m<1-d\) hypothesis of the separated-layer result [2106 Theorem 2][layers]. It also preserves the stricter variant when the \(D+3m\) cap fails. No novelty or extremal equality is asserted.

    sha256sum -c 2900.sha256
    python3 -IB verify.py | diff -u replay.txt -

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[angle]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[seven]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[support]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[contact]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[layers]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[harborth]: https://gdz.sub.uni-goettingen.de/download/pdf/PPN378850199_0029/PPN378850199_0029.pdf#page=20

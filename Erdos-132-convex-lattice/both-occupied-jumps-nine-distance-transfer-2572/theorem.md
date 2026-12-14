# Both occupied jumps: a population-independent nine-distance transfer

Let \(S\) consist of \(n\ge19\) distinct Euclidean plane points with
at most nine distinct positive distances. Call a realized length
**rare** if at most \(n\) unordered pairs realize it. Suppose the
diameter graph has exactly two nontrivial components. A **cut**
is a pair of diameter isolates at the second-largest distinct
distance. Use the cyclic word of [1960, §1][count]: a simultaneous
advance of both coordinates, including the wrap with coordinates
exchanged, is a *jump*. A jump is occupied when some cut joins
its two open shores.

**Theorem.** If both jumps are occupied, there are two distinct
rare distances. At \(n=20\), the bound of nine distances is
unnecessary.

This transfers the original-set saturation of [2554][old] using
the population-independent weak-minimum five-vertex-path result
[2566][five]. No minimum condition and no hull size or support
assumption is imposed at entry. Neither a fixed-order global
theorem applied to a subset nor a new checker is used.

## 1. Palette and original-set saturation

Suppose the conclusion fails. A cut makes the diameter graph a
forest by [1960, §1][count]. With \(a\) diameter endpoints and
two nontrivial components the diameter occurs \(a-2\le n-2\)
times, and every nondiameter length occurs at least \(n+1\)
times. In particular the unit rank is rich after normalizing
the top lengths to \(D>1\) and one. The three largest lengths
\(D>1>d\) exist by [2199][forest], which further gives
\(1-d^2<D^2-1\) for such a failure.

By [1319][gap], each rich length below one has next larger
length at most twice it. There are at most seven actual lows,
so pad downward by halving the smallest length until there are
seven permitted lows, then one, then \(D\). These are the nine
slots of [2541][seam], with the ratio bound through one only;
there is no requirement that each permitted slot be realized.

Write \(A\) for the diameter endpoints, \(C\) for the cut sites,
\(E\) for the other diameter isolates with a unit partner, and
\(I\) for the unsupported isolates. Each \(E\)-site has all its
unit partners in \(A\). The midpoint of a cut is strictly inside
all the active unit disks. Thus [2255, §2][arcs] gives their
positive tight arcs at the centers remaining after suppressing
intermediate fan leaves, with no triple contact. These arcs
occur in the cyclic order of their retained centers: the
negative outward normal at a contact strictly exposes its
center among the centers. A double in \(E\) would therefore
select a gap between consecutive retained centers.

Such gaps are jump shores or seams between mates of one pivot,
by the original cell word: suppressing repeated single advances
inside a fan keeps its extremes and does not alter the gap
endpoints at a jump. A seam cannot have a double because its
two ends have distance at most one (a further diameter would
make a triangle), and [2541][seam] forbids the two diameters and
two units with those ends in the nine-slot palette when
\(n\ge19\). An occupied shore cannot have a double because the
cut line separates its two active endpoints, and the two
incident units of the double would both have to cross that cut.
There is no vacant jump, so the number \(j\) of doubles is zero.

With \(N\) the unit count, \(q=2\), \(g\ge q\) cut-graph
components, \(\beta\) multiedge diameter components, \(u\)
repeated single steps, \(i=|I|\), and \(k\) the missing active
marks and cut arms, the original-set identity
[1960, §§1–2][count] now reads
\[
 N-n=2-\beta-\bigl(i+u+k+(g-2)\bigr).
\]
This is the calculation of [2554, §§1–2][old] with the original
population retained. If both components are stars (a single
edge counts), [2215][stars] already gives two rare lengths.
Otherwise \(\beta\ge1\). Richness forces \(\beta=1\),
\(i=u=k=0\), \(g=2\) and \(N=n+1\). With no repeated singles
the nonstar component is a bare path \(P_\ell\) on \(\ell\ge4\)
vertices, and the other component is \(K_2\). Every diameter
isolate has a unit partner, who may be another isolate.

## 2. Numerical scale and the remaining path lengths

The direction argument of [2554, §3][old] is independent of
population. Take two disjoint diameters of the nonstar, the
separate diameter and one cut. They cross pairwise properly, so
there are four distinct directions modulo \(\pi\). Put
\[
 p=D^2-1,\qquad
 \chi=\arccos((2-p)/(2D)),\quad
 \psi=\arccos(1/D),\quad
 \tau=\arccos((1+1/D)/2).
\]
For each projective gap orient its two vectors at the indicated
angle. Exchanging heads keeps their sum, and for the two gaps
incident to the cut the two exchanged lengths are at most one.
The norm inequality for this sum gives each of those gaps at
least \(\chi\). At least one other gap is between diameters
in different components, hence at least \(2\psi\) by the same
inequality. In the last gap the exchanged lengths sum to at
most \(D+1\), because two exchanged diameters would make a
four-cycle. That gap is at least \(2\tau\). The four gaps sum
to \(\pi\), yielding \(\chi+\psi+\tau\le\pi/2\).

Here \(D\le2\) by comparison through a cut endpoint. The three
angle functions are increasing in \(D\) on the realizable
range. At \(p_0=3/10\), \(D_0=\sqrt{13/10}\), the comparison
in [2554, §3][old] gives
\[
\begin{aligned}
 4D_0^2\cos(\chi+\tau)
  &= (2-p_0)(1+D_0)
       -\sqrt{p_0(8-p_0)(3D_0+1)(D_0-1)}\\
  &<\frac{36397}{10000}-\frac{239}{200}
    <4\,\frac{57}{50}\,\frac{547}{1000}
    <4D_0^2\sin\psi .
\end{aligned}
\]
Indeed \(57/50<D_0<1141/1000\) and \(\sqrt{p_0}>547/1000\);
the radicand exceeds
\((3/10)(77/10)(221/50)(7/50)>(239/200)^2\).
Cosine comparison contradicts the projective gap inequality,
so \(p<3/10\) and \(D<8/7<5/4\).

Let \(m\) be the minimum and \(w_*=\sqrt{D^2-1/4}-\sqrt3/2\).

* If \(m\le w_*\), use [2106, Theorem 1, case 1][minimum].
  Its diameter-forest and scale conditions hold. There are
  no sibling leaves: a bare path on at least four vertices has
  different neighbors at its two ends, and a single edge has
  the same property. We have \(i=0\) in the exact convention of
  2106, which counts a unit partner anywhere in the set. The
  third rank exists by the earlier reduction. This gives rare
  minimum, including at equality \(m=w_*\).
* If \(m>w_*\) and \(\ell=4\), use
  [2244, assertion 3][hinge], whose original scope \(n\ge19\)
  allows a bare four-vertex path and any star, including a
  single edge, with arbitrary isolates and unit cuts.
* If \(m>w_*\) and \(\ell=5\), use [2566][five]: the two
  original nontrivial components are exactly \(P_5,K_2\), both
  jumps are occupied and the weak minimum premise holds. Its
  rarity theorem is population-independent.
* If \(m>w_*\) and \(\ell\ge6\), the bare path has graph diameter
  at least five **edges**. Apply [2278][long] in its weak-minimum
  two-occupied-jump branch. The condition \(1-d^2\le p\) of
  its third-rank bound is furnished by [2199][forest] under
  failure, and the unit rank is rich, so its third rank is rare.

All cases contradict failure. At \(n=20\), a failure with at
least ten distinct lengths would have nine nondiameter classes
of at least \(21\) pairs plus at least two diameters, more than
\(\binom{20}{2}=190\). Thus there is no palette restriction at
twenty. \(\square\)

**Two-component corollary.** For \(n\ge19\) with at most nine
distinct lengths, an arbitrary diameter graph with exactly two
nontrivial components has two rare distances. If a cut exists,
[1960, §1][count] gives the two jumps and at least one occupied.
Use [2564, assertion 1][nocut] for no cut,
[2570][onecut] for one occupied jump, and the theorem above for
two. By the same pair count this corollary at \(n=20\) does not
need a palette hypothesis. No assertion about other diameter
component counts is included.

## Reproduction

This deduction needs no new computation. The pinned 2554
certificate records the rational angular comparisons. The other
geometric, algebraic and computer-assisted antecedents are at
the exact sources below. No priority or external peer-review
claim is made.

[old]: https://github.com/blakestone-x/math/blob/315d0d61135b9ebd2e018a6e24130f4dffb9fb93/Erdos-132-convex-lattice/nineteen-site-two-occupied-jumps-two-components-2554/theorem.md
[count]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/7ae0ead15af2076c8516f727b1f456f18850e06d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[five]: https://github.com/blakestone-x/math/blob/8f8e9fd7b26a0de8159f43e8d7b2c5ec3fc615af/Erdos-132-convex-lattice/five-vertex-path-edge-weak-gap-both-jumps-2566/theorem.md
[long]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
[nocut]: https://github.com/blakestone-x/math/blob/e42aeb2a43074b7a7df3457c2845b7e76b7b8e78/Erdos-132-convex-lattice/two-no-cut-and-multiedge-small-palette-2564/theorem.md
[onecut]: https://github.com/blakestone-x/math/blob/1e70c3b7133cf40ce83619925308f08110eb137c/Erdos-132-convex-lattice/one-occupied-jump-nine-labels-all-orders-2570/theorem.md

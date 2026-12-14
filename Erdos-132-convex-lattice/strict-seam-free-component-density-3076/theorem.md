# Batch 3076: all-order exclusion for strict seam-free diameter graphs with many components

Let S be n distinct plane points with two largest positive lengths D>1 and one after scaling, minimum m, and w=√(D²−1/4)−√3/2. In the original diameter graph let h count nontrivial components. Suppose h≥5 and either n≤2h+15, or h≥6 and n≤2h+16. Assume m<w and there is no original diameter-isolate unit-distant from two distinct diameter mates of an original pivot. Then two distinct lengths occur on at most n unordered pairs each. There is no palette, cut, or pin cap. This includes and extends the unbounded-palette h≥5 part of exact published 3072 to arbitrarily large n. It does not resolve the original conjecture.

Proof. Argue from failure. Original diameter graph is a forest by 2199, and every length other than the diameter occurs at least n+1 times. The following scale comparison also ensures that m<1, so in particular μ(1),μ(m)≥n+1. All original star configurations close by 2086, so the original active count a≥2h+2, whence n−a≤14. As in 2954 §1 geometric argument (not its finite theorem), choose two disjoint actual diameter edges of a nonstar plus one each in two further components: the four projective gaps give 3 arccos(1/D)+arccos((D+1)/(2D))≤π/2, with at most one shared-component gap; therefore D<1.1 and m<w<3/25. Four disjoint chords and all comparisons use original vertices. This geometry does not invoke the original rank cap. Boundary strict feasibility holds since D/√2<1.

Use notation from [3072]: i unsupported isolates (pins), B=n−a−i supported isolates, β multiedge components, s⋆ multiedge stars, u suppressed intermediate leaf count, c actual cut endpoints, r occupied jumps, j noncut support doubles and ℓ pin minimum graph E−vc. In particular β−s⋆≥1 and c≥2r. The original contact lemma and the no-selected-seam original unit account, derived in 3072 from 2954's local geometry, give j≥1+β+u+i−r and j≤B−c. These are from the four slot counts and µ(1)≥n+1, not from the order-23/24 theorem; every site is counted on the original set. Thus
 2i ≤ n−1−a−β−u−c+r ≤ n−2−a ≤ 12.

For full rigor on minimum contacts: β≥1 and the cut endpoints or j lower bound give B≥2. A cycle of supported minimum edges must consist of all B consecutive vertices by 2221(a), with perimeter Bm. As detailed in 3072, its chosen original unit-support normals strictly expose their own vertices in cyclic order; adjacent minor gap is <π/2 from D+m<√2, and actual gap is <4π/3 by the normal cones of width ≤2π/3, so the actual gap equals the minor gap. Normal polygon perimeter is ≥4√2 by the chord lower bound on [0,π/2] and ≤Bm+πD by integration of widths. Contradiction: B≤14 and 14(3/25)+(22/7)(11/10)<4√2. Thus supported-only minimum graph contributes at most B−1. The other minimum contact types have bounds u+s⋆ for active-only genuine consecutive sibling pairs (2787), B−c−j for active-supported matched contacts (2221(a), neither cuts nor doubles can pay a matched mixed minimum), and 3i+ℓ for all pairs touching pins (2221 part 2). Substituting the lower bound for j yields 2a+(β−s⋆)+(c−r)≤n−3+ℓ.

If i=6, the population bound forces equality throughout and n=2h+16, a=2h+2, β=1, u=c=r=0. The original nonstar is the bare four-vertex path and all other components are single edges, closed by [2157].

If i≤5, then ℓ≤4. At i≤4 it is at most three, since a planar equidistant K4 is impossible and a graph with at least four edges on four vertices needs a vertex cover of size at least two. At i=5 use Harborth's planar contact bound ([primary source][Harborth], pp. 14–15) to bound the number of minimum edges by seven. With a cover of size at least three this gives ℓ≤4. With a cover of size at most one there are at most four edges. With cover size two, seven edges would require the cover pair to be adjacent and all three remaining sites to be common neighbors of the pair; two distinct circles of radius m have at most two intersections. Thus there are at most six edges in this last case. This proves the bound for every five-pin graph.

The minimum ledger now implies 4h+5≤2a+1≤n+1≤2h+17. Hence h≤6. At h=6, n≤28, so the same bound forces a≤14=2h+2. At h=5 the theorem assumes n≤25, so a≤12=2h+2. In either case equality a=2h+2 means exactly one four-vertex nonstar (a bare P4) and all others single edges. This is again [2157]. No such configuration fails.

## Scope and reproduction

No assertion is made here about h=5 and n=26, h<5, the weak band or the presence of an actual selected seam. The companion checks the numerical comparisons and population implications, not the geometric antecedents. No novelty claim or external verification is implied.

    sha256sum -c 3076.sha256
    python3 -IB verify.py | diff -u replay.txt -

[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[2954]: https://github.com/blakestone-x/math/blob/c067e0e3bc50aeba1867dba4f721aaac85c3c324/Erdos-132-convex-lattice/n22-strict-no-seam-higher-components-2954/theorem.md
[2157]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md
[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2086]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[Harborth]: https://www.e-periodica.ch/digbib/view?pid=edm-001%3A1974%3A29%3A%3A20#20

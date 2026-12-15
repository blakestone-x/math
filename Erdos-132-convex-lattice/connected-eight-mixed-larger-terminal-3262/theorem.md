# The larger-terminal strict mixed comparison on a bare four-selector eight-path

Let an original planar set have n=25 or 26 distinct sites, with greatest and second-greatest distinct realized distances D>1 and one. A rare distance occurs on at most n original unordered pairs. Assume the original diameter graph is a single bare eight-vertex path P₀,…,P₇ apart from isolates. Exactly four original internal pivots have actual selectors (original isolates unit from both actual diameter mates), and at least one actual selecting displacement equals the original minimum m. Suppose the two remaining original full turns satisfy p<θ<q, where θ is the common selected turn.

**Theorem.** Two rare distances exist whenever the larger exceptional turn q is at a terminal internal pivot (index 1 or 6). Additionally, either of these configurations is impossible in a failure: the smaller exceptional turn p is interior and adjacent to q, or p is terminal and nonadjacent to q. The statements include either original cut status.

A [separate positional table](mixed-positions.md) gives the remaining strict mixed comparison positions. Neither file asserts an unrestricted connected P8, a hidden-leaf result, or another comparison.

## 1. Original marked switches and the actual no-cut roster

Suppose a failure. The original [3218][3218] transfer gives at least one true pin (an original isolate with no unit partner), all actual selectors at displacement m, and exactly twelve original distance values. The selected turn θ is common by the strictly increasing near-displacement formula. The scale transfer and [3217][3217] give m>1/10; [3103 §1][3103] gives m<2/13, D<1.143, ρ=√(1−1/D), ψ=2asin(ρ/√2), the angle budget 4θ+p+q+2ψ≤π, and at least ρ² as the product of each adjacent true turn pair. For a real θ,p switch, θp≥ρ². The true selected near relation gives D−1≥m c0 with c0=√(1−D²sin²(θ/2)), and m<2(D−1)/√3 so ρ>.28.

The original [2946 §1][2946] ledger without a cut (an actual unit pair of isolates) is e+J≥9+i, where e counts true active unit marks, i≥1 counts pins, and J≤6 counts actual double-supported isolates. Thus e≥4. There are at most two original unit same-row wraps. With an original cut, all original active marks are switches and e=5−k_A, with g+i+k≤j_E≤4. Here g≥1 is the original cut-graph component count, k_A≤k are respectively active and total missing slots, and j_E is the actual double-supported isolate count among isolates not incident to cut. Hence e≥1+g+i≥3. Both cases require at least one marked switch.

For true adjacent full turns a,b, F(a,b) is the actual three-step chord and has normalized square 1−8sin(a/2)sin(b/2)cos((a+b)/2), strictly decreasing in either turn in the true range (0,π/3) [2265 §3][2265]. Every literal switch is an original nondiameter and at most one. If the two exceptional pivots are nonadjacent, the longest switch class is exactly θ,p and only it can be marked. It has one literal mark when p is terminal, or two when p is interior. If they are adjacent and p is interior, its other neighbor is θ, and its one θ,p switch strictly exceeds p,q, θ,q and θ,θ; again only one mark is possible. With only one mark a no-cut e≤3 and a cut e≤1, contradictions. This proves both analytic exclusions.

For the larger-terminal theorem, use reversal to place q at P₁. The remaining p index is j∈{3,4,5}: j=2 has already been excluded by adjacency with an interior p, and j=6 by nonadjacency with a terminal p. Both θ,p switches actually mark, with exactly two active switch marks, excluding a cut. The no-cut e≥4 now forces both actual unit same-row wraps A=P₀P₆ and B=P₁P₇. Thus e=4 and the ledger gives precisely i=1,J=6. The four real internal doubles are the actual selectors, and both true original ordinary doubles occur with the support pairs {P₀,P₇} and {P₆,P₁}, by the original rolling description in [3254 §§3–4][3254]. There are no optional doubles in the measured board.

The scalar count uses .295<θ<.49. Indeed q>θ>p forces 4θ+p+q≥4θ+2p≥4θ+2ρ²/θ. On the actual adjacent θ,p switch θ>ρ. Starting with 4θ+2ψ≤π and ρ>.28 gives θ<.588. Then c0>.941, ρ>.293, and at θ=.5 the increasing lower bound 4θ+2(.293)²/θ+2(1.414)(.293)>22/7. Hence θ<.5, giving c0>.958, ρ>.295, and the same comparison with .295 at θ=.49 gives θ<.49. This is the [3257 §1][3257] angular bootstrap applied to this strictly mixed original budget, not its equal-smaller positional theorem.

## 2. One scalar for all three larger-terminal positions

Work with core P₁,…,P₇: none of its five advances uses q at P₁. The actual core unit wrap B=P₁P₇ therefore depends only on θ and p. Put z=θ/2, s=sin z, x=cos z, U=sin θ, W=cos θ, V=sin 2θ, W₂=cos 2θ. The actual θ,p switch is unit and its squared normalized length is
    D⁻² = 1+4s²−4sx sin p−4s² cos p.
We show that B=1 equates this to a concrete linear function of (cos p,sin p), once s is fixed.

Take ideal equal-turn coordinates Q_k=(−1)^k R exp(ikθ), R=D/(2x), and align the core prefix to its actual prefix at the sole exceptional pivot. Its actual tail is rotated about that pivot by p−θ. For j=3 or 5, the ideal prefix and tail rays from P_j to the core ends have chord magnitudes D U/x and D V/x, and relative angle π+3θ. This follows from the equal-turn differences with even gaps 2 and 4: the forward ray has complex sine factor +i and the backward one −i, with half-angle difference sum 3θ. Thus the true relative angle is π+2θ+p. The necessary wrap square is
    B²/D² = [U²+V²+2UV cos(2θ+p)]/x².
This is the core computation specialized in [3254 §3][3254], which never uses the omitted terminal turn. Equating to the marked switch and expanding gives a cos p+b sin p=c with
    a=2UVW₂+U²,
    b=2U(x²−V²),
    c=x²(1+4s²)−U²−V².

For j=4 the ideal prefix and tail rays from P₄ each jump three indices to a core endpoint. Their complex cosine factors have the same sign, giving magnitude D cos(3θ/2)/x = D(2W−1), and relative ideal angle 3θ. After the actual tail rotation the angle is 2θ+p, so put K=(2W−1)², t=sin(θ+p/2), u=sin(p/2). Now B²/D²=4K t², and the actual switch normalized square is 1−4u(t−u). Equate and use t=U cos(p/2)+W sin(p/2). The coefficients of a cos p+b sin p=c are
    a=2[K(U²−W²)−W+1],
    b=4K U W+2U,
    c=3−2(K+W).
The radius and phase formulas use the selected blocks only, with all half-angles on their positive branches. Thus the circle-line equation in each row is an exact necessary condition for the same genuine core. Both unit-circle intersection signs preserve every actual angle; degeneracy of a denominator is retained rather than used to exclude any board.

## 3. Actual 48-board exact scalar check

The outer scalar s lies in [.146,.245] by the angle bounds. For each closed dyadic s box and each real index j∈{3,4,5}, the verifier computes both possible circle-line branches. With h=a²+b² the coordinates are
    (cos p,sin p)=((ac±b√(h−c²))/h,(bc∓a√(h−c²))/h).
The scale D is determined by the θ,p switch equation above. The positive denominator can be clipped below at 3/4 because the true D<1.143. A true row satisfies 0<p<θ<π/3. The original minimum is recovered from a genuine θ selector as m=D x−√(1−D²s²).

Set P₁=0 and P₂=D on the real axis. The core actual diameter vectors are generated by the original full advances (using p at its unique core position). The actual P₀ is a circle intersection of radius D around P₁ and radius one around P₆, because their original distances are the first diameter and the marked wrap A. Both true circle signs are included. The oriented rolling convention gives P₀=D exp(−iq) in this core gauge, so the actual bounds q∈(θ,π/3) imply Im P₀<0 and D/2<Re P₀<DW. The verifier imposes only those outward necessary inequalities, not a numerical inferred value of q.

There are four actual selector pivots among P₂,…,P₆, exactly those other than P_j. If C is a true mate midpoint, its near selector has form C+[√(1−D²s²)/(Dx)](P−C). Both actual ordinary double sites are mandatory by §1; try both independent unit-circle intersection signs for each support pair. The center pairs for ordinary intersections and for P₀ placement are pairs of distinct real actives and have separation ≥m>1/10, so their squared separation denominator may safely be clipped below at 1/100. Thus each of three original index rows has 2 line signs, 2 P₀ signs, and 2 signs for each of two actual ordinary doubles, giving 48 boards for the original eight actives and six true doubles. There is no measured pin or conjectured extra site.

The verifier uses outward integer dyadic intervals, including integer-square-root rounding and conservative retention when a denominator is uncertain. It clips each measured squared distance to the genuine bounds at least m and at most D (at most one for original nondiameters). Thirteen pairwise disjoint interval values contradict exactly twelve original lengths. Every unresolved scalar interval is bisected into two closed halves. A live board at a node or depth cap yields OPEN, not successful closure. The exact [verify.py](verify.py) output is:
    CLOSED 48 1541 13 [501, 1034, 562]
The entries are boards, visited boxes, maximum depth, and discard counts for scale/parameter, geometry and rank respectively; see [replay.txt](replay.txt) and [antecedents.tsv](antecedents.tsv). This closes the three genuine no-cut larger-terminal rows and hence the theorem.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3254]: https://github.com/blakestone-x/math/blob/b8dedb801c138266db8ca879c3730b1686696161/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-equal-smaller-three-cases-3254/theorem.md
[3257]: https://github.com/blakestone-x/math/blob/5292e8d024d5f5942ce62f17a9b1ce2285a277ff/Erdos-132-convex-lattice/connected-eight-equal-smaller-shared-hull-debit-3257/theorem.md

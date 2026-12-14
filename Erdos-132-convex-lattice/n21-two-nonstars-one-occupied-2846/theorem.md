# One occupied jump and two nonstar diameter trees at order 21 (2846)

Let \(S\) be a set of 21 distinct planar sites. Normalize the two greatest distances to \(D_0>1\) and one. Call a realized positive distance *rare* if at most 21 unordered pairs realize it. A **cut** is an actual unit pair of diameter-isolates. Occupied jumps are those of the original diameter word [1960][cut]. A selected seam consists of \(UL=UR=D_0\) and \(YL=YR=1\) with \(Y\) a diameter-isolate and \(U,L,R,Y\) distinct.

**Theorem.** If the original diameter graph has two components containing edges, both nonstars, and exactly one ordinary jump is occupied, then there are two distinct rare distances.

Both components may be bare four-vertex paths; the proof requires only **six** diameter pairs. There is no pin, fan-size, or fixed hull-order assumption. The theorem does not treat a star component, zero occupied jumps, or an unrestricted 21-site set.

## 1. Original normalization and upper cutoff

Assume failure. The original diameter graph is a forest, the diameter is rare, every realized nondiameter rank has multiplicity at least 22, and the third rank \(d\) satisfies \(1-d^2<D_0^2-1\) by [2199][forest]. From \(\binom{21}{2}=210\) there are at most ten actual lengths. The no-selected-seam case is [2689][noseam], so fix an actual seam \(U,L,R,Y\). The original reductions [2795][seams] and [2803][span] give exactly ten actual ranks, \(q:=UY=m\), and no other actual label at most \(w=\sqrt{D_0^2-1/4}-\sqrt3/2\). Its actual span \(x_0=LR>w\), so the span rank is not the minimum. The original radial antecedents [2695][radial], [2715][generic] give \(q>1/13\) and [1319][ratio] gives the actual first ratio \(<1.932\), all successive ratios \(<2\), and the squared successor disjunction with rational relaxed constant 3.7321. No padded rank is used here. Each nonstar contains a three-edge diameter path; two such paths already demand six original diameter edges.

The original rolling half-turn contains both intercomponent gaps, each lying outside the internal fan turns. For its vacant jump the charged gap is at least \(2\psi\), \(\psi=\arccos(1/D_0)\), by exchanged heads (cross-component legs have length at most one). At the occupied jump put an actual cut between its two facing diameter directions as in [2718, §1][twocuts]. It contributes at least \(2\gamma\), \(\gamma=\arccos[(3-D_0^2)/(2D_0)]\), since exchanging heads for a diameter and a cut uses two lengths at most one. Their direction insertion is in the original open gap, also at wrap, and does not overlap internal turns [1964][word]. There need not be only one original cut at that jump.

The original seam \(L,R\) must be the extreme mates of \(U\): all other original diameter mates belong to the short \(D_0\)-circle arc cut out by the unit disk about \(Y\), and an intermediate mate is a true leaf [1964][word]. Since \(U\)'s component is a nonstar, at least one of the two extremes extends to another diameter. The resulting actual three-edge path pays \(x_0/D_0+(D_0-1)/x_0\) in internal turns by Ptolemy: its two turn spans have product at least \(D_0(D_0-1)\), and a chord divided by \(D_0\) is a lower bound on its turn. The exterior nonstar's actual three-edge path pays \(2\sqrt{1-1/D_0}\). Together
\[
 2\psi+2\gamma+x_0/D_0+(D_0-1)/x_0+2\sqrt{1-1/D_0}\le\pi .                     \tag{1}
\]
For fixed \(x_0\le1\) this lower condition is strictly increasing in \(D_0\), since the derivative of its two middle terms is \(1/x_0-x_0/D_0^2>0\) and all remaining terms increase. The original seam identity
\[
                     D_0^2=1+2q\sqrt{1-x_0^2/4}+q^2
\]
increases in \(q\) at fixed \(x_0\). The checker first evaluates the lower bound in (1) at \(q=1/10\) with a closed subdivision of \(x_0\in[0,1]\). It bounds \(\psi=\arctan\sqrt{D_0^2-1}\) below by the alternating series through degree seven and \(\gamma=2\arcsin\sqrt{(D_0-1)(D_0+3)/(4D_0)}\) below by the nonnegative terms through degree five, with outward grid arithmetic. Every piece has lower bound exceeding \(22/7\); hence \(q<1/10\). Thus \(10<M=1/q<13\). Neither the angular inequality nor this interval calculation assumes more than six original diameter edges.

## 2. Original radial words and closed boxes

Scale by \(1/q\), and write \(D=D_0/q\), \(M=1/q\), \(X=x_0/q\), \(f=\sqrt{M^2-X^2/4}\), \(H=f+1\), \(P=2f+1=D^2-M^2\). Place
\[
 U=(0,0),\quad Y=(1,0),\quad L=(H,X/2),\quad R=(H,-X/2).
\]
For another site \(T\), set \(r=UT,s=YT\). The radial contraction of [2695, §1][radial] gives \(0<r-s\le1\) and positive first coordinate. The exact signed placement \(T=(a,\pm z)\) and the ordered squared contacts to \(L,R\), denoted \(l,g\), satisfy
\[
 a=(1+(r-s)(r+s))/2,\quad z^2=((r+s)^2-1)(1-(r-s)^2)/4,\quad
 l,g=D^2+r^2-2Ha\mp Xz.
\]
Every optional site uses its two actual radial ranks and sign. Each record has capacity at most two, with two signs possible only if their separation \(2z\) is an actual allowed label. Allowing a second sign at tangency as an overcount is harmless. The four anchors are reserved. There must be 17 distinct optional points. A third \(U\)-mate has \(s<M\), lies strictly inside the common short \(L,R\) arc and has distances to both extremes at most \(X\); the distance to one extreme is strictly increasing along the arc. Thus the entire \(U\)-mate row has capacity at most \(x_i+2\), where \(x_i\) is the rank of \(X\), or its smaller ordinary record bound.

As in [2715, §2][generic], the necessary \(e_i=\min\{j:\lambda_i-\lambda_j\le1\}\) in scaled units starts at \(e_0=0\), is nondecreasing and \(e_i\le\min(i,8)\), since \(D-M\in(.86,1)\). An actual record has \(e_i\le j<i\). Envelopes and incoming prefix bounds follow [2695, §§2–3][radial], with \(R_0=10\) and lower seeds \(C_7=10-1.12,C_8=10,C_9=10+.86\) (zero below). Indeed \(D_0^2-1\le2q+q^2\), \(d>\sqrt{.79}>.888\), and \((1-d)/q<(2+.1)/(1+.888)<1.12\). Upper envelopes with \(A_0=1\) use the successive ratios and e-word inequalities. Division by 10 gives valid unscaled upper envelopes, and the descending lower envelopes give valid unscaled lower bounds through index eight; \(C_9\) only adds a harmless halving or the bound \(\lambda_{e_9}\ge D_0-q>1-.14q\) in original units. Record counts include \(L,R\) in the 19 sites beyond \(U,Y\).

For high ranks with original radius at least \(.8D_0\), basic contraction gives normalized radial gap \(>.39\). A doubled record has original ordinate separation at most \(D_0\), so the doubled gap is at least \(\sqrt{39}/8-q/(1.6D_0)>.71\) for \(q\le.1\). Hence any double in a triangle of records is its long edge and the only double. Removing its endpoints costs at most \(2+2(k-2)\) in a \(k\)-label block, so induction gives internal capacity at most \(\lfloor k^2/2\rfloor\). The top cluster of ranks from \(e_9\) through 8 has width \(<.14\) in scaled units, so no records among them are possible. The small-prefix support count uses injective ordered support pairs on the \(U\) side of \(LR\): reserve \((D,D)\) and also \((M,M)\) when the counted prefix could include radius 1. If \(2Xr<P\) throughout such a prefix, remove the diameter from its support palette, since \(g-l\ge P\) would be required for only one diametral support contact. This removes no ordinary pair. The interval high-block and small-prefix versions may be looser than these coarse word bounds.

The ascending and descending interval passes enforce order, e-word, the ratio disjunction, the original third-rank deficit, \(D^2=M^2+P\), and \(q=m\) at rank zero. At any branch \(x_i\) is separately enumerated in ranks 1 through 7 (the exterior diameter gives \(D_0+x_0<2\) for the two seam mates and hence \(x_0<1\)). Successor disjunctions use the larger bound and backward propagation uses the smaller inverse. Labels certainly below \(D-M\) or definitely at most the original \(w\) may be tagged, but uncertain intervals are not assumed strict. Every interval comparison is outward as in [2715][generic], on exact \(2^{-16}\) grid endpoints (directed arithmetic, integer correction of division/square-root seeds). Each split includes its shared boundary in both children, and a node beyond precision or depth is open, never an exclusion.

## 3. Actual optional masks and exterior witnesses

For ordinary non-\(U\)-mates, both support distances cannot equal \(D\); the second circle intersection besides \(U\) is \(2H>D\) from \(U\). If the farther support is not diametral, then \(g\le M^2\), which forces \(a\ge1+(r^2-1+Xz)/(2H)\) and \(r>1\). If \(g=D^2\), reflect to suppose \(TR=D\) on the upper side. From the three-edge path \(T,R,U,L\), we have \(UT<1\) in original units: \(T,U\) lie on the same side of the other component's diameter, and their chord and that diameter are opposite sides with two cross-component diagonals at most one. Moreover \(UT,TL>w\), since short active pairs are true siblings by [2787][siblings], one of \(U,T\) is the nonleaf \(U\) and \(T,L\) are not siblings. Ptolemy also gives \(Xr\ge D(D-M)\) in scaled units. The additional exact one-diameter contractor uses \(e=r^2/(2D^2)\) and \(k=(r/D)\sqrt{1-r^2/(4D^2)}\); the only nonnegative-ordinate solution for a \(D\)-mate of \(R\) with distance \(r\) from \(U\) is
\[
                  a=eH+kX/2,\qquad z=kH-eX/2,\qquad l=D^2-2Xz .
\]
The other trigonometric sign gives negative ordinate, and reflected slots cover the other side. All permitted support ranks remain masks. These are local exclusions; unforced rank choices never become required ties.

If two optional vertices are forced joined to the mandatory anchor diameter tree, an extra diameter between them would close a cycle. A point definitely in the open triangle \(ULR\) cannot be active, because every diameter endpoint is strictly exposed. A length strictly below \(D-M\) from a known active must share each specified diameter mate, so a mask may remove such a short label only if that specific mate cannot occur at the other end. For two \(U\)-mates the pair length cannot exceed \(X\). A definite-isolate pair of length \(M\) is an actual cut, and cannot have an endpoint in the open triangle \(ULR\), since its segment crosses both marked diameter spokes. In this verification only these weaker globally valid restrictions are imposed on optional pair masks.

### Exterior path role

The exterior nonstar supplies an actual retained three-edge path \(V_0,V_1,V_2,V_3\) in the original set. Each of its diameter edges crosses both marked spokes; since all positions have positive first coordinate, each edge goes between opposite signs beyond the two open sloping rays. Any nonconsecutive chord in that path is at most one and greater than \(w\) unscaled: a diameter would close a cycle, and the two-step pairs contain a nonleaf while the three-step pair cannot have a common mate. Every exterior active distance to \(U,L,R\) is also greater than \(w\) by different components and [2787][siblings]. The chart may overcount uncertain positions and edges, but the actual exterior path is in its signed candidates.

For rigor of the exact flank mask, take the strict active cyclic order \(U,\text{lower exterior arc},R,L,\text{upper exterior arc},U\), allowing intermediate vertices within these arcs. In the upper arc, if \(W,V,U\) occur in that order and \(V,W\) have the same exterior diameter mate \(K\), then \(UW,VK\) are crossing diagonals, giving \(UW+VK>UV+WK\), hence \(UW>UV\). For \(L,R\) the crossing diagonals are reversed and give \(LV>LW,RV>RW\). On the lower arc the direction reverses by reflection. The analogous strict \(YW>YV\) follows because \(Y,U\) are on the same side of the exterior diameter \(VK\): both \(YL,YR\) cross it. Indeed their four exchanged contacts are at most one (\(Y\) isolate, \(L,R\) across components), and if one endpoint lay inside the triangle of the others, strict convexity of squared distance to its mate would contradict its extremal length \(D_0\) or 1; the strict diagonal-sum comparison then forces crossing. The line intersection of \(YW\) with \(VK\) is inside \(VK\) because its endpoints are the unique extrema of projection in that diameter direction. This yields the strict \(Y\)-radial comparisons without assuming \(Y\) is exposed.

Comparing \(V_0V_1\) and \(V_2V_3\), their proper crossing requires the same exterior cyclic order on the two sign arcs. Thus the two same-sign two-step pairs have opposite ascending \(U\)-radius orders, with each \(L,R\)-radius descending opposite its \(U\)-radius. If a mate \(K\) of the larger-\(U\)-radius end \(W\) is not a mate of \(V\), the same strict diagonal comparison now gives \(UW-UV>D_0-VK\ge D_0-1\). If a mate of \(V\) is not a mate of \(W\), the reversed \(L,R\) comparisons give both corresponding \(D_0-1\) gaps. A path's chosen non-neighbor relations are original: no extra diameter can connect nonconsecutive vertices of this actual path. The code requires only strict \(Y\)-radial order when that first gap applies, not a \(Y\)-radius gap of \(D_0-1\). This proves the tested `strong` and `flankStep` implications with all exterior indices original.

### One actual cut and the marked branch

The marked component has an extra diameter from an extreme \(L\) or \(R\), as shown in §1, so a corresponding optional mask is needed. The original cut endpoints are exterior signed slots (not \(Y\), as it is inside triangle \(ULR\)). The cut crosses every diameter and every disjoint unit pair; this is the actual cut lens lemma [1960][cut]. In particular it crosses \(UL,UR,YL,YR\), and crosses any chosen exterior diameter with disjoint endpoints. Thus testing the existence of one possible exterior diameter and one possible actual cut compatible in these senses is necessary. Its strict orientation tests use outward intervals and keep all possible signs; if too many candidates are present the test is explicitly inconclusive. No second cut is demanded.

## 4. Original multiplicities, deletions and cold evidence

The actual 17 optional sites give a clique in the signed supergraph. Iterative degree removal below 16 and proper greedy coloring are upper bounds. Simple possibility counts over all alive slots overcount every rank, retaining only those with at least 22 possible pairs. If a full 17-roster is tested, every subset of rank labels must have at least the combined demands among its possible pairs. The mask histogram's subset transform computes the number of possible pairs in that union; the diameter demand used here is six, and the nine other demands are 22. An exact clique search with an exploration cutoff returns possible on cutoff, so cannot create a proof.

Use the original unconstrained [2675][twenty] and [2560][nineteen] only for one- and two-point deletions. At least one of the two rare realized labels in each smaller set was originally not a diameter label. It must lose at least two original pairs under a one-point deletion or at least three under a two-point deletion, and have at most 20 or 19 respectively among the surviving pairs. The mask counts bound deleted possibilities above (corrected for the possible shared pair) and fixed surviving pairs below. These conditions do not assume the smaller set keeps its diameter or that any rank in it remains rich. They apply to the original site roster rather than to point-deleted charts.

Cold replay with stdlib Node 20 or later:
```sh
env -u NODE_OPTIONS -u NODE_PATH -u MAXVIS node verify.js 10 13 1 1 1 | diff -u replay.txt -
```
The exact safe-six run enumerates 11,934 words, 175 retained words, 1,225 closed roots, and 31,951 splits at maximum depth 22, with zero open leaves. The only diameter-count demand in this invoked chart is \(3+3=6\). These are original floors even for \(P_4+P_4\); no stronger diameter budget or omitted earlier case is used.

[word]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[twenty]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-rare-distances-twenty-sites-2675/theorem.md
[nineteen]: https://github.com/blakestone-x/math/blob/b941e04631667f5c4c82a2aaa0eaa15f4829ef98/Erdos-132-convex-lattice/two-rare-distances-nineteen-sites-2560/theorem.md
[noseam]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[generic]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[twocuts]: https://github.com/blakestone-x/math/blob/a41603d00c45b98761376a92a9e11f37ec85265f/Erdos-132-convex-lattice/two-nonstar-both-cuts-analytic-seam-2718/theorem.md

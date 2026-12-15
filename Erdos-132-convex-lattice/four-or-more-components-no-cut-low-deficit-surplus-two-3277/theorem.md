# Four-component low-deficit no-cut forests with unit surplus at least two (3277)

**Theorem.** Let \(n=25\) or \(26\) original distinct planar sites have three greatest lengths \(D>1>d\), with no original unit pair of diameter isolates. Suppose the original diameter graph is a forest with \(h\ge4\) edge-bearing components, its retained active path has order \(R\ge8\) in some component, and there is no original selected seam. Here one suppresses only the original strictly intermediate leaves of an original diameter fan in describing retention. If \(\delta=1-d^2\le2(D^2-1)/3\), then the diameter and at least one other distance are rare if either \(h\ge5\), or \(h=4\) with \(\mu(1)\ne n+1\). A rare distance has at most \(n\) original unordered pairs. The weak original-minimum condition of [3200][population] supplies the forest and no-seam conditions in a putative failure at these two orders. The remaining \(h=4,\mu(1)=n+1\) roster is only necessary, not excluded.

## Original-set reductions

At n=25/26 with a retained path of order R≥8, weak original minimum and no original cuts, the forest/no-selected-seam hypotheses in a failure are those of 3200. We consider original low deficit δ≤2p/3 and assume failure so all distances but the rare forest diameter are rich. The original actual-cut finite theorem in 3271/3258 is not transferred to no cuts. Instead apply [3202 (4)–(5)][count] with c=q=g=0 to the same original set, and use B_F for its exact disjoint internal item-3 pair count:
\[
 \mu(d)-n\le B_F-\beta-\rho-2h+a_\star+u-L-\Delta,
 \quad B_F\le s,\quad s+u=n-t,\quad t\ge R+2(h-1)+(\beta-1).
\]
Here t is the retained active population, β multiedge components, a★ original multiedge stars, u original omitted leaves, ρ=μ(1)−n≥1, and L,Δ nonnegative. Thus it is at most \(n-R-4h\) (use the weaker \(t\ge R+2h-2\) and \(\beta-a_\star\ge1\)), closing h≥5. At h4, [2678 (1)][transfer] excludes β≥3 because ρ≥4−β then. If β=2 the sharp inequality is n−R−13−2β+a★−ρ, so failure forces exactly n=26,R=8,ρ=1,a★=1,t=15,L=Δ=0. The second multiedge component is an original star with retained order 3; it need not be a true original three-site path if there are hidden leaves. In this β2 row 2678 pre-savings bound is 1 and b−γ≥b/2, forcing b=γ=0. If β=1 the three companions are genuine bare edges and t=R+6, so n=25 allows only R8, n=26 allows only R8/9, and ρ≥2 requires exactly n26,R8,ρ2,L=Δ=0. In this last row 2678 pre-savings bound is again 1, hence b=γ=0, with all genuine vacant crossed legs marked.

## Excluding the full unit-surplus-two row

Use the original role facts of [2678 §§4–5][transfer] and the local bare mate-pool/cross lemma of [3274 §2][no-cut-three]. Every application is to one original bare component and its two actual neighboring vacancies. The reciprocal opposite-support criterion means a cross-vacancy double pair must have a shared actual bare, and thus is charged to exactly one of the three. The original cycle consists of one nonstar component and three actual bare companions. Writing the fills of its four nearest-neighbor jumps as x,y,z,w, the two ends are long/bare and the two middles bare/bare. The original supported-contact bound is therefore
\[
 T=f(x)+g(y)+g(z)+f(w)+S(x,y)+S(y,z)+S(z,w)
\]
where \(f=(2,1,1)\), \(g=(1,0,1)\), and \(S\) has rows \((2,2,1),(2,2,1),(1,1,1)\). Every budget is local: path singles and within-jump doubles are not charged as cross pairs; bare-own mate and cross payments are paid at that actual shared bare only. The same true original support and winding tests of [3274 §2][no-cut-three] apply unchanged when there are four components (adjacent jumps still have different unordered component pairs; a bare has only its two neighbors; hidden constraints remain strict). No aggregate three-component hypothesis of 3274 is invoked here.

The original unit identity is \(j=x+y+z+w=3+u+i\). For j=3,4,5,6,7,8 the maxima of T in the exact 81 quadruple table are 9,9,8,8,7,7 respectively. The bound needed on E-only pairs is \(14-j\), so only j=8 needs refinement. Then all four jumps are full and no single has any bare pool contact, while local path singles have no payment under [2678 §4][transfer]. Let v be the actual number of within-vacancy d-pairs. If v=4, the [3274 §3][no-cut-three] literal shared-bare marked-leg geometry forbids all cross pairs. If v=3, among the four vacancies in their linear order along the three bare shared edges at least one adjacent pair both attains d; that bare has no cross tie by the same local geometry, so at most two crosses. With v≤2 there are at most three crosses regardless. Thus E-only pairs≤5 at j=8, below the target 6. The source of this geometric saving is the local true crossed-leg trapezoid, not the full no-cut theorem at h=3.

All original vacant legs are present, so no original pin has an E-target at d ([2678 §5][transfer]). The actual induced set of pins has all lengths ≤d, hence at most i d-pairs by the planar diameter bound (3202 item 3), independent of i. Therefore \(B_F\le14-j+i=11-u\); substituting in the displayed original bound with h4,β1,a★0,ρ2 gives \(\mu(d)\le n\). This closes every h4 candidate of ρ≥2.

## Explicit remaining original unit-surplus-one roster

Every remaining h4 low-deficit no-cut candidate has exactly ρ=1. Its upper bound in the β1 row requires \(B_F\le10-u\), or \(E\text{-pairs}\le12-j\) when b=0 with no pin-to-E. The exact nominal table does not deliver this for all full runs (e.g. fills (0,2,2,2), j6 give nominal 8 against target 6; the known marked pair-pair comparison saves at least one but does not alone save two). With ρ1, 2678 only forces b−γ≤2 in the β1 row: b≤4 in general, b≤2 if no actual pin insertion. So the blanket absence of pin→E and the actual real mark at every full vacancy cannot simply be reused. The β2 row is exactly n26,R8 with retained P3 star companion, two bare companions, ρ1,b=L=Δ=0 and t=15; it likewise still needs a true additional contact saving. No implication for high deficit, P8 charts, or global #132.

**Replay:** run `node verify.js | diff -u replay.txt -`. This evaluates only the finite integer budget table.

[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[count]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[no-cut-three]: https://github.com/blakestone-x/math/blob/34c039ab608964a2a18fda6d483e95be811ecd0a/Erdos-132-convex-lattice/low-deficit-no-cut-three-components-all-population-3274/theorem.md

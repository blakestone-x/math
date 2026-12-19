# Fixed interior singleton pins in repeated increasing grid stages

December 19, 2026 UTC. Independently cold-audited. Fix \(k,r\ge2\). In each of \(k\) stages arranged from left to right, allow increasing active cells in \(r\) common ordered value rows. Their row cuts may be weak. Insert finitely many singleton pins into prescribed internal positional gaps \((j,t)\), after row \(t\) of stage \(j\), **at most one pin per positional gap**, with prescribed internal value gap \(h\) between rows \(h\) and \(h+1\). Prescribe a total value order of pins using the same \(h\). Let \(U(n)\) count distinct ungridded permutations of total size \(n\). All template parameters are fixed before \(n\) tends to infinity.

Keep every off-diagonal pin (\(t\ne h\)) and every diagonal pin sharing its value gap \(h\) with an off-diagonal pin. Let \(P\) be this marked set. Absorb the other diagonal pins into the active rows, and put \(m=n-|P|\). Define
\[
 S_h=\begin{cases}
 [k],&\text{some kept pin uses value gap }h,\\
 \{j:\text{a kept pin has positional gap }(j,h)\},&\text{otherwise}.
 \end{cases}
\]
Let \(D\) be the number of nonempty \(S_h\). If \(S_h\ne\varnothing\) and \(\ell_h>0\) absorbed pins use level \(h\), set \(q_h=1/(1+|S_h|k^{\ell_h-1})\); otherwise set \(q_h=1\). Then
\[
 U(n)\sim k^m\frac{m^D}{D!}
 \prod_{h:S_h\ne\varnothing}\frac{|S_h|}{k}\,
 \prod_h q_h .
\]
For a uniform distinct output the \(D\) exposed rank positions, divided by \(m\), converge jointly to the order statistics of \(D\) independent uniform \([0,1]\) variables. Interpret the empty products and \(D=0\) in the usual way. No moving-template error bound or general repeated-gap case is asserted.

## Canonical records and the necessary contiguous word

Absorbing an unkept diagonal pin at \((j,h)\) appends it to the increasing row \(h\) in its stage, above all original active values of row \(h\). The unkept pins sharing that value gap form a consecutive rank block: no kept pin uses this value gap and no originally active point lies between these pins. Read the stage labels of the \(m\) reduced active ranks in increasing value order as a word \(w\). Let \(a_h\) be the active rank cut in the reduced template. The canonical cut is
\[
 c_h=\max(\{i\le a_h:w_i\in S_h\}\cup\{0\}),\qquad S_h\ne\varnothing .
\]
When \(S_h=[k]\) this is \(a_h\) itself. Given \(w\) and these cuts, the positions of kept pins within each stage follow from the prefix counts of the stage labels at the relevant \(c_h\); their value ranks follow from the value cuts and their prescribed rank among kept pins. The fixed stage order gives the whole output. This is a sufficient encoding even with empty cells, not a claim of reversibility for every word.

For an absorbed level \(h\) write \(C_h\) for its prescribed word of discarded pin stage labels, ordered by value. These labels are distinct (positional gaps are unique), and none belong to \(S_h\). If \(S_h\ne\varnothing\), in any representation \(C_h\) must occur **consecutively** after \(c_h\) and before the next \(S_h\) letter. In fact the absorbed block is at the very top of its reduced row, but that row cut is free within this gap. For a fresh iid \(k\)-letter word, the expected number of occurrences entirely before the first hit of \(S_h\) is
\[
 k^{-\ell_h}\sum_{j\ge0}(1-|S_h|/k)^j
       =\frac1{|S_h|k^{\ell_h-1}}.
\]
The block cannot overlap itself, since its labels are distinct. Conditional on the first occurrence, the letters after completion are fresh. Therefore the expected number equals the probability of a hit times one plus the unconditional mean. The hit probability is \(q_h\). This calculation is for a contiguous word, not for merely ordered nonconsecutive labels.

## Counting the leading records

There are \(O(m^{D-1})\) cut tuples with a zero or repeated entry when \(D\ge1\). For an inversion \(c_i>c_j\) with \(i<j\), the true row cuts are ordered, so the interval \((c_j,c_i]\) contains no \(S_j\) letter. Its probability is at most \((1-|S_j|/k)^{c_i-c_j}\). Summing geometrically over the gap and bounding the other coordinates trivially again gives \(O(k^m m^{D-1})\) records. Thus only positive strictly increasing tuples contribute to the leading term. Restrict them to be separated by at least \(\epsilon m\) from one another and the endpoints, losing \(O(\epsilon m^D)\) tuples. For a fixed such tuple the forced letter at each cut contributes \(|S_h|/k\) independently; the other letters are iid.

Truncate each relevant contiguous-word search to \(R\) letters after its exposed cut. For fixed \(R\) and large \(m\) these windows are disjoint, with no forced letters, giving independent factors. The truncation error is at most \((1-|S_h|/k)^R\) for each level. This gives the claimed upper constant by first passing to large \(m\), then \(R\to\infty\), and \(\epsilon\downarrow0\). This upper count used necessity of the encoding, with no nonemptiness assumption.

For the matching lower bound, enforce all truncated observed searches and select the first successful block for each. Put the cut just after that block, or at \(c_h\) if there is no absorbed block. This does not change the canonical projection. Place omitted row cuts at regularly spaced ranks between successive known cuts, with separate forward windows of length \(\lfloor\sqrt m\rfloor\). For an unobserved absorbed level, seek its fixed contiguous block in its window, then move that cut to the block's end. Disjoint fixed-size trials give an exponentially small failure probability there. Deterministic middle subintervals between all cut windows have length proportional to \(m\) and independent letters apart from the \(O(DR)\) exposed constraints; with probability tending to one they supply every active label even after removing the fixed-size absorbed blocks. Hence all active cells can be made nonempty. Reclassify each chosen contiguous rank block as the pins at that level. Each has exactly one point in its stage, last in the relevant row; its adjacent nominal positional gap contains no kept pin. Its insertion is legal and preserves the full permutation and the kept marks. For \(D=0\), use the same construction with no observed windows and regularly spaced cuts.

For these good records the map to ungridded outputs is one-to-one. In the reduced gridding there is exactly one descent at each stage seam (top to bottom), exactly one for each off-diagonal kept pin (after it for \(h>t\), before it for \(h<t\)), and none from diagonal pins. The cells are nonempty, so these descents are distinct and occur in the prescribed stage/gap order; they recover the locations and values of every off-diagonal pin. Its value rank minus its known kept-pin rank offset then recovers the value cut \(a_h\), and hence the ranks and locations of every kept diagonal at that same \(h\). After deleting all kept pins the \(k-1\) stage descents recover the stage word; the kept pin coordinates recover the canonical cuts. The good records are therefore intrinsically distinguished even if other, degenerate griddings of an output exist. Their leading count matches the upper bound. The same estimate restricted to any fixed continuity region of the normalized strict cut tuples proves the stated order-statistic limit.

Example: \(k=2,r=3\), off-diagonal pin at \((j,t,h)=(1,1,2)\) and absorbed pin at \((2,1,1)\) give \(S_1=\{1\}\), \(S_2=[2]\) and \(q_1=1/2\). Then \(U(n)\sim m^2 2^m/8\) with \(m=n-1\). A constant genuinely distinguishing contiguity from subsequence matching arises locally with \(k=4,|S_h|=1,\ell_h=2\): the factor is \(1/5\), not \(1/4\).

**Independent verification.** Run `node check-contiguous-replay.cjs`. Independently matched 10,069 distinct outputs across 27 fixtures, enumerating 15,909 original griddings and 826,450 reduced candidates. This included repeated hidden value levels, unobserved levels, reversed within-level orders, jointly retained pins, and \(D=0\); it does not replace the asymptotic proof. The proof extends the repo's [extreme-rank pin work](../extreme-pin-stage-projections-3855/theorem.md). For the general setting and different unpinned assumptions see [Alshammari--Bevan](https://arxiv.org/abs/2408.00607). No priority, external review or Lean claim.

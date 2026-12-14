# Selected seams force at most two diameter components in the ten-label range (2952)

Let \(S\) be \(n\ge21\) distinct planar sites. Call a realized distance rare if it occurs on at most \(n\) original unordered pairs. Normalize the two largest positive lengths to \(D>1\) and one. An **actual selected seam** consists of distinct original sites \(U,L,R,Y\) with \(UL=UR=D\), \(YL=YR=1\), and \(Y\) a diameter-isolate. Let \(h\) count the original diameter components containing edges. The displacement of this seam is \(q=UY\).

**Theorem.** Suppose there is an actual selected seam and at most ten positive realized lengths. If \(h\ge3\), then two distinct distances are rare. There is no required minimum band, pin count, omission count, or number of actual cuts. At \(n=22\) the at-most-ten hypothesis is automatic in a putative failure with \(h\ge3\), so the statement covers the full selected-seam sector with at least three diameter components at that order.

The original three-component range is already an order-free theorem of [2713][2713], which permits virtual comparison slots. This proof uses it directly there. In the four-component case it gives the precise population transfer of the *unchanged* exact local [2699][2699] checker from its stated order 21 to all larger original orders with this palette. With at least five components the earlier low-radial population bound and a simple projective gap argument suffice. No new computational search or unrestricted order-22 result is claimed.

## 1. Original rank inputs and an order-neutral radial bound

Assume fewer than two distances are rare. The public [2199][2199] forest and top-deficit theorem applies to the original set. Thus the third-largest length \(d\) exists, \(d^2>1-(D^2-1)\), the diameter itself is rare, and every other actual label is rich (at least \(n+1\) original pairs). At the actual rich minimum and successive actual rich lengths, [1319][1319] gives first ratio at most \(\sqrt{2+\sqrt3}<1.932\) and subsequent ratios at most two, including up to the actual top length \(D\).

In any of the branches with \(h\ge3\), a diameter in another component properly crosses both \(UL\) and \(UR\). The strict active quadrilateral thus has \(LR\) and this exterior diameter as opposite sides; the two cross-component diagonals are at most one. Hence \(x=LR<2-D<1\). In coordinates with \(U=(0,0)\), \(L,R=(H,\pm x/2)\), \(H=\sqrt{D^2-x^2/4}\), the selecting isolate is \(Y=(q,0)\) with
\[
 q=H-\sqrt{1-x^2/4}
     <w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
The other unit intersection is farther than one from \(U\). This strict \(x<1\) also gives \(m\le q<w\) where a source theorem genuinely needs the smaller original minimum. The proof does not assume any relation between the minimum and \(q\) beyond this necessary inequality.

If there are at most nine positive labels, pad the comparison list (not the data) with permitted halvings at the bottom through the unit rank and apply [2541][2541] to the actual marked four sites. The original ratios through one are at most two, the shared mate chord is at most one, and its local nine-slot theorem then permits at most eighteen sites. Thus there are exactly ten **actual** labels here.

The \(q>1/18\) proof of [2695 §§1–2][2695] keeps its original hypotheses when the population exceeds 21. Its radial record for \(T\ne U,Y\) uses the two actual radii \(r=UT,s=YT\) with \(r>s>0,\ r-s\le q\). Each ordered rank pair holds at most two original sites. Its only lower population input is that at least nineteen actual sites remain beyond \(U,Y\); hence at least ten radial cells are needed. The upper/lower rank envelopes and every prefix cap there are uniform bounds on possible records, with no actual occupation required of a missing optional record. The [published exact program][2695verify] has maximum final capacity eighteen after this same lower filter. Thus it excludes \(q\le1/18\) here without changing the input cutoff or requiring any point subset to have rich lengths. The [exact published transcript][2695replay] is unchanged. Also [2715][2715] expressly applies to an ambient set of **at least 21** points in the radial band \(1/18<q\le1/13\), and its recurrence and third permitted rank hypotheses hold from the actual ten rich ranks above. Therefore \(q>1/13\) here.

## 2. Three and four original components

For \(h=3\), directly apply the published [2713][2713] theorem. It states exactly the original \(n\ge21\) scope with three original nontrivial components, an actual selected seam, and the alternative of two rare lengths or at least eleven realized lengths. The latter is excluded by this theorem's actual palette assumption.

For \(h=4\), use the following preserved invariants of [2699 §§1–3][2699] on the same original points. Choose one actual diameter from each of the other three components, in addition to the two shared spokes \(UL,UR\); these are actual distinct-component directions. The gap between the shared spokes and the four external exchange gaps give the original angular scale
\[
  8\arctan\sqrt{p}+x/D\le\pi,\quad p=D^2-1,\qquad
  p\le\tan^2(\pi/8)=3-2\sqrt2<.172.
\]
Thus \(D<1.1\). It follows that \(q<1/11\): if \(q\ge1/11\) and \(x\le1/2\), use \(p=2q\sqrt{1-x^2/4}+q^2>2(.96)/11+1/121>.172\); if \(x>1/2\), use \(p>2(.86)/11+1/121>.16\), so the first displayed angular lower sum already exceeds \(8(.4-.4^3/3)+.5/1.1>22/7\). The corresponding exact chart uses \(M=1/q\in(11,18)\), the two actual rank indices of \(q\) and \(x\), and the same rank ratios, deficit seed and original forest over all \(n\) sites.

The two actual flank chains of three sites each are the endpoints of the three exterior diameters. Their relative order, same-side gaps, and reversed across-flank diameter pairing follow from the strict original active convex order and proper diameter crossings in [2699 §2][2699]. Their existence depends on actual components and geometry, not on a prescribed total site count. They give the same necessary middle and extreme opposite-flank pairs checked there. Likewise the cap on actual \(U\)-mates on their short arc uses the number of distinct original allowed contact ranks, and the two-circle record multiplicities, prefix caps and strict radial gap comparisons are all upper bounds independent of the population.

In particular in the exact [2699 source][2699verify], \(\texttt{nneed=19}\) occurs only as a lower demand: reject if the upper record capacity, or the final prefix cap in either main or coarse contractor, is below 19. The other independent population guard in the main contractor demands six actual exterior flank points, two from each outside component, which remain supplied by the same actual six endpoints. The coarse count \(\sum_i(i-e_i)\ge10\) still follows since \(n-2\ge19\), even when some record cells contain two sites. No test assumes the equality \(n-2=19\) or a complete realization of all capacity bounds. Thus every original \(n\)-point configuration here survives into exactly the necessary domains already covered by that source: 82 coarse words, 1,008 roots, and zero open boxes, as its [literal exact replay][2699replay] shows. The same contradiction applies at the larger original order. No actual site has been dropped, and no rarity or ratio theorem is applied to a subset.

## 3. Five or more original components

Choose one actual diameter in each of five distinct original components. Their direction lines are distinct, as the actual disjoint diameters cross properly. In a projective half-period the five successive gaps \(\theta\) sum to \(\pi\). Exchange the heads of the two diameter vectors oriented at any one such gap, with the same orientation convention at wrap. The resulting two cross-component pairs both have lengths at most one, so \(2D\cos(\theta/2)\le2\). Each gap is at least \(2\psi\) with \(\psi=\arccos(1/D)\). Thus \(10\psi\le\pi\).

But \(q>1/13\) and \(x<1\) imply \(D^2=1+q^2+2q\sqrt{1-x^2/4}>1+1/169+\sqrt3/13>(10673/10000)^2\). The rational lower cosine estimate \(1-(.32)^2/2>1/(10673/10000)\) now gives \(\psi>.32\), contradicting \(10\psi\le\pi<22/7\). Only those five actual components are used, even when there are more. No minimum or cut assumption enters this contradiction.

At \(n=22\) the actual original \(h\ge3\) gives at least three diameter pairs. Eleven or more actual distances would require at least \(3+10\cdot23=233>\binom{22}{2}=231\) pairs in a failure. This proves the stated automatic palette implication.

## Reproduction

    sha256sum -c 2952.sha256
    python3 -IB verify.py | diff -u replay.txt -

This companion is a rational endpoint and original pair-count check. The radial and four-component interval sources are pinned public antecedents, not altered or rerun with a larger population count. Their unchanged literal published outputs are sufficient and were independently reproduced when preparing this transfer. No external peer review, priority, formal verification or unrestricted conjecture claim is made.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2541]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2699]: https://github.com/blakestone-x/math/blob/82aa43ea9b84f57c7e17f1e12e81e693ee0d17a6/Erdos-132-convex-lattice/twentyone-four-component-selected-seam-2699/theorem.md
[2713]: https://github.com/blakestone-x/math/blob/a0efded13cfece7f0bc775a8cebc8ac0e2f1639b/Erdos-132-convex-lattice/three-component-seam-virtual-ten-ranks-2713/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2695verify]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/verify.py
[2695replay]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/replay.txt
[2699verify]: https://github.com/blakestone-x/math/blob/82aa43ea9b84f57c7e17f1e12e81e693ee0d17a6/Erdos-132-convex-lattice/twentyone-four-component-selected-seam-2699/verify.js
[2699replay]: https://github.com/blakestone-x/math/blob/82aa43ea9b84f57c7e17f1e12e81e693ee0d17a6/Erdos-132-convex-lattice/twentyone-four-component-selected-seam-2699/replay.txt

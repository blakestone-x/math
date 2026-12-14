# Two selected-roster obstructions and the full connected P7 three-omission family (2934)

Normalize the two largest distinct distances of a finite planar set to \(D>1\) and one. Suppose the original diameter graph apart from isolates is one tree and its extreme-mate reduction retains seven vertices \(P_0,\ldots,P_6\). The description suppresses only strictly intermediate original true leaf mates; no original point or pair is deleted. A selected pivot has an original diameter-isolate unit from its two actual extreme diameter mates. The original closing legs are \(P_0P_6\) and \(P_1P_5\); an actual closing mark means that the given pair has length one.

**Theorem A.** Four actual selected internal pivots of one common displacement \(q\ge1/13\), with at least one actual closing mark, force at least eleven distinct original lengths. This does not assume \(q\) is the minimum.

**Theorem B.** Suppose three actual selected internal pivots have common displacement \(q>1/13\) equal to the original minimum. If both actual closing legs are unit and both ordinary double supports are present (original isolates unit from the pairs \(P_0,P_5\) and \(P_1,P_6\), respectively), then there are at least eleven distinct original lengths.

Neither statement assumes any ambient population, omitted-leaf count, pin count, or cut count. In the stated order-21 application a cut is an original unit pair of diameter-isolates, and a pin is an original diameter-isolate with no unit partner.

**Corollary at order 21.** Assume there is no cut, \(u\) original omitted leaves, \(i\) original pins. If \(u+i\ge3\) and either \(u\ge2\) or \(i\le3\), then two distinct original distances each occur on at most 21 unordered pairs. In particular this includes the full original three-omission case, with or without pins, as well as larger omitted counts. The result is not a complete theorem for all connected retained-seven cases or for unrestricted order 21.

## 1. Original scales and actual roster

Use only the original geometry in [2265 §§1–3][word]: the even and odd retained rows occur in increasing order, their two active closing legs are precisely the pairs above, the retained mate spans are strictly below one, and their mutually oriented diameter vectors \(E_j=(-1)^j(P_{j+1}-P_j)/D\) turn positively through a total angle less than \(\pi\). The ordinary support pairs are the two gaps between the retained rows. The positive boundary arc comparison gives at most two original active unit supports of an isolate; all selected and ordinary sites named here have different support pairs and are distinct. Let \(a\) denote the common physical half-turn of the named equal selected pivots. This follows from strict increase in the actual near-seam function \(q=D\cos a-\sqrt{1-D^2\sin^2a}\); the other intersection is outside the pivot's unit disk. All physical half-turns are in \((0,\pi/6)\).

The original seven-vertex angular argument of [2854 §1][scale] is independent of its matching hypotheses. The retained Ptolemy products and terminal angular wrap give \(\sqrt{24}\arccos((D+1)/(2D))+2\arccos(1/D)\le\pi\), hence \(D<1.194\) by its rational cosine bounds. Also, with actual selected span \(\ell<1\),
\[
 D^2=1+q^2+2q\sqrt{1-\ell^2/4} ,
\]
so \(q\ge1/13\) gives \(D>16/15\), and \(q<w<.219\) for \(w=\sqrt{D^2-1/4}-\sqrt3/2\). No use of \(q\) as minimum is made here.

In a putative at-most-ten palette an actual common four-run with \(q\ge1/13\) would give at most six original active sites, not just fourteen total. Indeed [2822][shape] gives the exact normalized heptagonal core, and [2827][complete] gives the two-heptagon/center completion as in [2926 §1][plateau]. The seventh outer site would create the true diameter cycle. The mixed square is at most \((1-\lambda)^2+\lambda D_0^2<D_0^2\) for outer diameter \(D_0>1\) and contracted radius \(0<\lambda<1\), and inner or center distances are also smaller. Thus only six outer sites can be active, contrary to seven actually retained. This exclusion did not use a closing mark. All four named selected pivots in A are therefore represented, modulo path reversal, by 11011 and 10111.

## 2. One actual closing mark and four selectors

Normalize \(P_0=0,E_0=1\). For mode 11011 the half-turns are \((a,a,b,a,a)\), for mode 10111 they are \((a,b,a,a,a)\), and \(T=4a+b\in(0,\pi/2)\). Let
\[
       U=e^{-\mathrm iT}(P_5-P_1)/D .
\]
The other closing leg with this normalization is \(U-2\mathrm i\sin T\), because the extra signed directions are \(1-E_5\). The two exact original signed sums in [2926 §2][plateau] give respectively
\[
 U=4\mathrm i\sin a\cos(a+b),\quad
 U=2\mathrm i\bigl(\sin(2a+b)-\sin a\,e^{\mathrm i(b-a)}\bigr).
\]
These formulas do not require the second mark even though the earlier theorem used both. For each of the two possibilities for the actual unit leg, its squared normalized length equals \(D^{-2}\), and the other original nondiameter leg has normalized length squared at most the same value. Equality is permitted. Thus for each mask and actual marked leg, \(D\) is determined by the two parameters \((\sin a,\sin b)\); the checker does not set the other leg equal to one.

The directed four-chart checker uses the closed \([0,1/2]^2\) parameter square. It keeps the original angle, total wrap, span and q/D conditions above. It computes the seven original retained positions from the signed spokes and four original selected positions from the inward formula
\[
        P_j+\frac{q}{2D\cos a}(P_{j-1}+P_{j+1}-2P_j).
\]
Any pair on these eleven measured points other than a retained path edge is an original nondiameter (the path is induced in the tree and each selected site is an isolate), and hence is at most one. It rejects a strictly over-one lower bound on such a pair. Otherwise it encloses all measured squared distances and rejects once eleven closed brackets are pairwise strictly disjoint. Neither an unrealized root nor an optional site is counted. The exact author replay closes the four cases in 3,839, 59,767, 18,935 and 77,613 visits respectively; largest depth 25, zero unresolved.

## 3. Two marked closing legs, three selectors and the two original ordinary doubles

The six possible selections of three internal indices, modulo reversal, are 123, 124, 125, 134, 135 and 234. The other two half-turns are called \(b,c\) in order, with \(c\) at position four or five in every named orientation. Throughout this part \(q\) is the actual original minimum. Let \(T_0\) be the sum of the four retained half-turns other than \(c\), so \(T=T_0+c<\pi/2\). Write
\[
 P_5/D=P+Qe^{2\mathrm ic},\qquad P'=e^{-\mathrm iT_0}P,\quad Q'=e^{-\mathrm iT_0}Q.
\]
Here \(P,Q\) are the two signed-spoke sums obtained by splitting \(P_5/D\) before and after the turn \(c\); the displayed factor is removed from the terms after that turn. Both marked closing legs have equal norms, so the same closing identity as in §2 says \(\operatorname{Im}\big(e^{-\mathrm iT}P_5/D\big)=0\). Equivalently
\[
 \mathcal A\cos c+\mathcal B\sin c=0,\qquad
 \mathcal A=\operatorname{Im}(P'+Q'),\quad
 \mathcal B=\operatorname{Re}(Q'-P').
\]
The nonzero denominator is certified before inversion, not assumed on a generic parameter set. If \(c\) is at position five then \(Q=0\), and \(|P|=P_0P_5/D\ge q/D\). If it is at position four, \(|Q|=1\) and \(|P|=P_0P_4/D\le1/D\) by the original nondiameter. Thus \(\sqrt{\mathcal A^2+\mathcal B^2}=|Q'-\overline{P'}|\) is at least \(q/D\) or \(1-1/D\), respectively. The actual equation and the positive \(\cos c>\sqrt3/2\) give \(|\mathcal B|>1/20\) in both cases, using \(q>1/13,\ D<1.194,\ D>16/15\). The checker covers each sign separately, intersects the corresponding signed \(\mathcal B\) interval with this necessary bound, and uses \(\tan c=-\mathcal A/\mathcal B\) and its positive cosine to recover an outward interval for \(\sin c\).

For the two fourth-position masks there is a tighter literal algebraic contractor. With \(s=\sin a,\ x=s^2,\ c_a=\cos a\), expanding the signed sums gives \(\mathcal B=(1+4x)\cos(a+b)>0\) in both masks. In 125 it gives \(\mathcal A=-(1-4x)\sin(a+b)\); in 135 it gives \(\mathcal A=-s(3-4x)\cos b+c_a(1+4x)\sin b\). The negative-sign chart for either of these two masks is therefore empty for an exact mathematical reason. The companion roster checks these expansions as Laurent identities.

The remaining two scalar parameters are \((\sin a,\sin b)\in[0,1/2]^2\). Use coordinates scaled by the actual \(D\), so the retained edges have length one in these auxiliary coordinates. Their two normalized closing squared chord enclosures both contain the same true unit square \(d=D^{-2}\); intersect these with each other and the original diameter range. For physical spans check \(4\sin^2 a,4\sin^2 b,4\sin^2c<d\) and that all these actual squared spans are at least \((q/D)^2\). The common measured displacement in these coordinates is \(q/D=\cos a-\sqrt{d-\sin^2a}\), with the known numerical limits on \(q\) carried over by the same interval \(\sqrt d\). The true direction enclosure uses the forward half-period as before.

Measure the seven original retained sites and the three actual inward selected sites. Global coordinate differences are intersected with the equivalent relative-frame squared-length enclosures: rotate out the common initial signed direction and add only the remaining retained spokes and, when applicable, the true selected offsets. Known normalized labels \(1,d,(q/D)^2\) are retained once; the measured unordered pairs that realize one of these by their actual retained path, actual closing marks or named selected incidences need not be measured twice. The original minimum and non-diameter bounds permit the closed interval \([(q/D)^2,d]\) for other measured pairs. If the eleven-label test has not yet closed the box, include both true ordinary sites. For each given pair of supports of normalized chord vector \(v\), the two available interval enclosures are the midpoint plus or minus \(\sqrt{d/|v|^2-1/4}\) times the right-angle rotation of \(v\). Take both signs independently, so the checker does not need to orient their actual inward choices. The two sites and all their measured pairs are actual whenever that sign choice occurs; reject a parameter box only when each sign choice violates the original bounds or yields at least eleven strictly disjoint actual squared-distance brackets. No test assumes both ordinary choices are present simultaneously at one junction.

Both checkers use exact outward \(2^{-23}\) arithmetic with signed checked integer division, BigInt products if needed and integer-corrected square roots. Children are closed and cover the parent. A width/depth/visit stop is unresolved, never an exclusion. The normalized checker covers all twelve mask/sign charts in 106,432 visits at maximum depth 22, with zero unresolved. The separate integer roster checks both mask sets, their reversal roles and the normalized closing algebra.

## 4. Original order-21 application

In a putative failure the original tree makes \(D\) rare, so \(\mu(1)\ge22\). In the normal range \(m>w/\sqrt2\), [2793][normal] gives the original ten labels and common \(q=m>1/13\) for actual selected seams. By the original no-cut count [2882 §1][omitted], \(\mu(1)=e+14-u-i+J\), \(e\le6\) (four actual switch slots and two closing legs), and \(J\le b+2\) for \(b\) actual internal selections and at most two ordinary doubles. A four-run is impossible as above, so \(b\le4\). If \(u+i\ge3\), then \(e+J\ge11\). Thus \(b\ge3\). For \(b=4\), \(e\ge5\) and at least one original closing leg is unit, so A applies. For \(b=3\) one has \(e=6,J=5\): all actual closing legs and both ordinary doubles are present, so B applies. None of these cases assumes any unit relation across an omitted mate that was not an original mark.

In the remaining range \(m\le w/\sqrt2\), the separate short-minimum corollary of [2882][omitted] applies whenever \(u\ge2\) or \(i\le3\). This proves the stated all-minima corollary; no numerical chart is extrapolated to another retained order or to an unrelated unit count.

    sha256sum -c 2934.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=128 four.js | diff -u four.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=128 three.js | diff -u three.replay.txt -

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[shape]: https://github.com/blakestone-x/math/blob/3491fbf8d9a6505e05ea3e4365b859d70cfd056b/Erdos-132-convex-lattice/four-equal-seam-run-heptagon-2822/theorem.md
[complete]: https://github.com/blakestone-x/math/blob/1b7d8aca03fcdeaa09ace2247d9c7459b59eecb2/Erdos-132-convex-lattice/heptagon-sharp-fourteen-completion-2827/theorem.md
[plateau]: https://github.com/blakestone-x/math/blob/0b4f7e855749375da2e6c6ab538edd9eeec53be5/Erdos-132-convex-lattice/retained-p7-four-selector-closing-plateau-2926/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[omitted]: https://github.com/blakestone-x/math/blob/003211d45f4222878c9a92614e707e584f983dae/Erdos-132-convex-lattice/n21-retained-p7-large-omissions-no-cut-2882/theorem.md

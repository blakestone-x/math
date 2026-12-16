# The split-omission diagonal case is empty in the low P8 three-selector branch

Normalize the second original distance to one. At \(n=25,26\), consider a putative Erdős–Pach rarity failure with one original diameter tree of retained order eight, no actual cuts, exactly three original selected pivots of common-minimum displacement \(m\), scale \(1/m\le9\), and exactly two original omitted leaves. Use the same true original unit-mark angle \(c\) and selected full turn \(\theta\) as in [3294][old].

**Theorem.** If the two omissions are in different original fans, then \(\theta\ne c\). Together with [3294][old], this excludes the diagonal branch for any placement of two omissions in the stated original common-minimum three-selector regime. It does not exclude \(\theta\ne c\), other numbers of omissions or selectors, or all connected P8.

## Original angle and chain reductions

The genuine original counts, actual five unit switches and both real unit wraps are exactly as in [3294][old], using [2946][ledger] and [3218][ranks]. In particular no actual switch is replaced by a retained virtual chord. In the diagonal branch, [3294][old] gives
\[
 5/16<c<1/3,\quad k=1/D=2\cos c-1,\quad
 \varrho=2\sin(c/2),\quad
 \Phi\le\pi-2\arccos k\le\pi-2\sqrt2\,\varrho .
\]
Here \(\Phi\) is the sum of all six original full turns and of all eight true atoms. Every genuine original atom is bigger than \(8/81\): its chord is \(\ge m\), no greater than \(D\) times the atom, and \(D<9/8,\ m\ge1/9\). The two split affected fans each have two atoms, so the chain of actual marked switches breaks into three chains, one for each segment of the eight-atom word separated by those fan splits. If the affected run indices are \(1\le i<j\le6\), the chain sizes are \(i,j-i+1,7-j\). Each marked step in a chain alternates a true atom with its mate under the strictly decreasing symmetric involution \(F(t,f(t))=1\). If a chain contains an untouched actual selected turn, its atoms are all \(c\). Call that chain fixed.

Pair disjoint neighbors in each chain. Their genuine marked switch forces sum \(\ge2c\), by [3294][old]. An odd chain not fixed leaves one atom of length \(>8/81\); a fixed odd chain instead contributes \(c\) at that leftover. If at most one odd chain is not fixed, the total angle is greater than \(7c+8/81\) (or at least \(8c\) when there is no such odd chain). This contradicts the upper angular budget, using \(c>5/16\), \(\varrho>2((5/32)-(5/32)^3/6)\) and the exact rational guard in [verify.py](verify.py). Thus both non-fixed odd chains must be present.

The exact [sign and chain ledger](sign-chain-check.js) repeats the necessary sign rules and strict ideal-wrap test of [3294][old], and now applies this parity-of-chain-size filter to each previously surviving diagonal subcase. Exactly twelve labelled relaxed rosters remain in two geometric templates up to reflection. This enumeration uses no real-number feasibility test and none of the remaining rosters is asserted realizable:
* **A:** affected runs 1 and 6, with all selected turns in untouched middle runs. The central chain is fixed and the full turns are \((x,c,c,c,c,y)\), \(x,y>c+8/81\). The genuine external first and last atoms are \(x-c,y-c\).
* **B:** affected runs 4 and 6. The initial chain through the first atom of run 4 is fixed. Let \(a>0\) be the second atom of run 4 and \(b>0\) the second atom of run 6. The actual individual run-4/5 and run-5/6 marks give \(F(a,y)=F(y,a)=1\) with actual full turn \(y\) of run 5 and first atom \(a\) of run 6. The full turns are \((c,c,c,c+a,y,a+b)\). An actual selection at run 6 would impose \(a+b=c\), but we will not need it.

## Template A: original ranks exceed twelve

Use the signed normalized diameter vectors \((-1)^i e^{i\phi_i}\) for the seven true retained edges, with first phase zero and the six actual full turns as successive corrected gaps. By reversal the two ordinary wrap squared moduli for A are \(G_1(x),G_1(y)\), where the first four \(c\)-turns followed by \(v\) give
\[
 G_1(v)=K^2+4\sin^2(v/2)+4K\sin(v/2)\cos((5c+v)/2),
 \qquad K=4\sin(c/2)\cos c.
\]
This is the same real geometric sum as in [3294][old], without assuming either end atom is zero. On \(v\in[2/5,\pi/3]\) its derivative is \(2\sin v+2K\cos(5c/2+v)>2\sin(2/5)-K>0\). Indeed \(K<2/3\) and \(5c/2+v<2\pi/3\). The actual \(x,y>5/16+8/81>2/5\), and the extreme mate chord cannot itself be a diameter edge, so each is strictly below \(\pi/3\). Both marked wraps have squared modulus \(k^2\), hence \(x=y\).

Write \(z=e^{ic}\), \(G=1-z+z^2-z^3+z^4\), \(N=|G|^2\), \(W=e^{i(4c+x)}\), \(T=(N+1-k^2)/2\). The wrap with four \(c\)-turns followed by \(x\) is \(G-W\). Its length equation gives
\[
 W=G\frac{T+i\sqrt{N-T^2}}{N}.
\]
The sign is forced by \(0<\arg W-\arg G<\pi\): \(\arg G\) is positive and less than \(5c\), since \(G=1+iK e^{5ic/2}\) and
\(\Im(G e^{-5ic})=\cos(5c/2)(K-2\sin(5c/2))<0\).
Here \(2\sin(5c/2)>K\) follows from \(\sin(5c/2)>\sin(3c/2)-\sin(c/2)=2\sin(c/2)\cos c\). Meanwhile \(\arg W=4c+x>5c\) and is strictly below \(\pi\) by the actual angle budget.

Write \(X=W\bar z^4=e^{ix}\). Construct the true normalized retained points \(P_i\) with the signed vector sum for gap multipliers \((X,z,z,z,z,X)\). The omitted original points (numbered 8 and 9 below) are
\[
 Q_8=P_1-X\bar z,\qquad Q_9=P_6+Wz.
\]
Indeed the first fan's first original atom is \(x-c\) from the ray toward \(P_0\), and the last fan's first atom is \(c\) from the ray toward \(P_5\). These are the two original points, not artificial rank witnesses. Normalizing by the common factor \(D\) preserves distinctions.

The exact interval checker [verify.py](verify.py) covers \(944/1000\le u=\cos c\le9516/10000\), using \(z=u+i\sqrt{1-u^2}\). At every final interval either the genuine first-atom angle \(x-c\) has cosine larger than the upper Taylor bound for \(\cos(8/81)\), forcing that atom to be shorter than its original minimum bound, or at least thirteen distinct squared distances are certified among these ten actual points. To certify distinction it selects pairwise disjoint closed intervals by increasing right endpoint from the fourteen pair indices
\[
 08,\ 07,\ 13,\ 09,\ 02,\ 89,\ 15,\ 05,\ 04,\ 16,\ 19,\ 03,\ 06,\ 01.
\]
The exact interval result is enough even if the remaining interval overlaps: every chosen interval contains its actual pair distance and is strictly disjoint from the other chosen intervals. But there are exactly twelve original ranks in a putative connected P8 failure at these orders, by [3218 §0][ranks]. So A is impossible.

## Template B: the actual last atom is too small

Write \(H=1-e^{ia}+e^{i(a+y)}\), \(|H|=k\) from the true marked switch at the affected fan and next run. The actual first wrap is \(W_1=G-z^4H\), with the same \(G,N,z,k\) as in A. Put \(V=z^4H\). From \(|W_1|=|H|=k\),
\[
 V=G\bigl(1/2\ \pm i\sqrt{k^2/N-1/4}\bigr).
\]
Both signs are tested, not assumed equivalent. For each let \(J=1-H\), \(q=|J|^2\). In a physical geometry \(J=e^{ia}(1-e^{iy})\) with \(0<y<\pi/3\), so \(q<1\). If an entire interval has \(q>1\) it is excluded. Otherwise the checker proves \(0<q<1\) on the interval and forms
\[
 Y=e^{iy}=1-q/2+i\sqrt{q(1-q/4)},\qquad A_1=e^{ia}=J/(1-Y).
\]
The sign is positive because the actual \(y\) is positive below \(\pi/3\). With \(Z=W_1-1\), both unit wraps and \(W_2=Z+e^{i\Phi}\) force \(Z e^{-i\Phi/2}\) real, so \(e^{i\Phi}=Z^2/|Z|^2\); \(Z\ne0\) because \(k<1\). Since \(\Phi=4c+2a+y+b\), compute
\[
 e^{ib}=\frac{Z^2}{|Z|^2}\,\overline{z^4 A_1^2Y}.
\]
These identities use both real wrap marks and the genuine switch; they do not assign an atomic angle to a retained mark. The verifier bounds the imaginary coordinate strictly below \(49/500\) in every remaining parameter interval, for every non-rejected sign. But the actual atom satisfies \(8/81<b<\pi/3\), so \(\sin b>\sin(8/81)>49/500\). This contradiction excludes B.

## Exact computations and scope

The interval checker uses rational lower and upper endpoints, rounds every constructed interval outward to \(10^{-14}\), and encloses square roots by exact integer square roots at a rational grid. It starts with 760 contiguous cosine cells and bisects only when a certificate is not yet established. It verifies 1290 terminal cells (536 A-cells exclude a short atom, the others certify thirteen disjoint distances; maximum additional bisection depth two), and both B signs on each terminal cell. No floating point decides a sign, distance comparison or roster step. Run \`node sign-chain-check.js\` and \`python3 -IB verify.py\`; exact standard output is [replay.txt](replay.txt). No same-fan branch is reopened, and no non-diagonal branch is asserted solved.

[old]: https://github.com/blakestone-x/math/blob/59084cc5308cf4bb8182904e820e703346966a2a/Erdos-132-convex-lattice/p8-low-same-fan-diagonal-wrap-3294/theorem.md
[old-js]: https://github.com/blakestone-x/math/blob/59084cc5308cf4bb8182904e820e703346966a2a/Erdos-132-convex-lattice/p8-low-same-fan-diagonal-wrap-3294/wrap-sign-check.js
[ledger]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[ranks]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md

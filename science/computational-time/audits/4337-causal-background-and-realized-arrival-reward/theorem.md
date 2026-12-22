# Rare first entrance: causal background after removing the entire winning initial family

Use the two 4311 lattice models, \(L=\log_2N\), \(K=3\log_2L+O(1)\), fixed \(T=\lfloor bL^2\rfloor\), initial top 0, weights \(w_j=2^{-j}\) (with repeated root indices counted separately), \(W=\sum_jw_j\), \(S=W2^{-K}\). On an actual first selected hit at \(\tau\le T\), choose its initial root \(J\), and remove **all** selected descendants of \(J\) (not merely particles at \(K\)); call the remaining cloud \(B_\tau\). Use the monotone clipped test \(g=g_{K+1,\lfloor L\rfloor}\) of 4327. Let \(X^{(-j)}\) be the cap-\(N\) background from the other initial roots, run from generation zero on their common full forest. Entire \(X^{(-j)}\) is independent of root \(j\)'s full tree conditional on the initial cloud. Fix tie-breaking by the same deterministic label order when needed.

**Theorem.** Uniformly over deterministic starting clouds with \(S=o(1)\), for every \(\epsilon>0\),
\[
 \Pr\bigl(\tau\le T,\ |\langle g,B_\tau\rangle-\langle g,X^{(-J)}_\tau\rangle|>\epsilon W\mid\text{initial}\bigr)=o(S).
\tag{1}
\]
If the start is stationary, then, using the [uniform principal projection theorem](../4336-uniform-projection-and-winning-packet/theorem.md),
\[
 \frac{\Pr\bigl(\tau\le T,\ |\langle g,B_\tau\rangle/W-(\pi/4)e^{-\kappa\tau/L^2}|>\epsilon\mid\text{initial}\bigr)}{S}
 \ \longrightarrow\ 0
\tag{2}
\]
in stationary probability. Here \(\kappa=\pi^2/2\). The additive sine mass conclusion is for the causal background at the actual entrance instant. It does not identify its full profile or log reward over a full regenerative cycle, and does not assert an untruncated annealed Palm bound.

## Common forest comparison

Fix \(B>7\), \(a_\pm=\lfloor L\pm B\log_2L\rfloor\), \(H=K+1\). Run the full forest of all root labels and both selection processes as its genuine subtrees. Let \(Z^{\pm,(-j)}_t\) be the surviving unselected forest of all roots other than \(j\), killed at upper \(H\) and lower \(-a_\pm\) (roots starting at or below the lower wall are excluded). Since the initial cloud is at most \(N\), on the event \(\sup_{t\le T}\sum_{\text{full at }t}2^x\le N2^{-a_-}\) all particles in each narrow-killed forest are genuinely retained in the corresponding cap process, by the same labelwise induction as 4334: fewer than \(N\) full particles lie strictly above \(-a_-\) at any generation. Consequently \(Z^{-,(-j)}_\tau\) is a subset of both \(X^{(-j)}_\tau\) and the actual background with root \(j\) omitted. The failure probability is at most \(W2^{a_-}/N=O(SL^{3-B})\).

At the actual first hit, all actual selected ancestors are below \(H\) through that time. Except for descendants of a first selected crossing at or below \(-a_+\), the actual background is a subset of \(Z^{+,(-j)}_\tau\). For \(X^{(-j)}\), the same upper bound holds whenever no full background subtree has hit \(H\) by \(T\), apart from its own deep first-crossing descendants. On the event root \(j\) yields an actual entrant it must have an unrestricted \(K\)-hit. Conditional on initial cloud, this is independent of upper hits of the other root trees. Thus the union, over possible \(j\), of the root hit and background upper-crossing events costs at most
\[
 \sum_j (w_j2^{-K})\,W2^{-H}\le S^2/2 .
\]
Deep first crossings in an actual or specified counterfactual selected genealogy launch disjoint unrestricted subtrees. Their cumulative mass across generations, including newly injected roots, is a nonnegative submartingale, with terminal expectation at most \((T+1)N2^{-a_+}\) because at most \(N\) roots enter per time each with weight at most \(2^{-a_+}\). This also covers initially deep roots and controls the supremum of their projected mass since \(0\le g(x)\le2^x\). For the actual process, the failure probability at level \(\epsilon W\) is at most \(O_\epsilon(L^{2-B}/W)=o(S)\) uniformly since \(W\ge1\) and \(2^K=O(L^3)\). For the counterfactual \(j\), the deep error event depends only on the background forest and is independent of root \(j\)'s full hit. Its uniform probability bound \(O_\epsilon(L^{2-B}/W)\), summed against \(w_j2^{-K}\), also costs \(o(S)\). Selection labels remain genuinely coupled in each of these comparisons.

## Width change costs \(o(W)\) independently of the marked root

The only remaining difference is the common wide-killed forest minus the narrow-killed forest of the other roots. Couple them by shared labels; their difference originates at the first narrow-lower contact, or at an initial excluded root. Continue from each such root in the full forest killed only at the wide lower wall (drop the upper kill here for an upper bound). Define its harmonic mass by \(h(x)=2^x(x+a_+)/L\) for \(x>-a_+\). This has exact martingale mean under lower-only killing by the additive simple-symmetric tilt; the sum of these disjoint forests with injections is a nonnegative submartingale. Total expected injected **raw** mass is at most \(W\), by additive many-to-one at the stopping line of first narrow-lower contacts (upper killing, if present, only decreases this) including initial roots. Each injection starts at \(-a_-\), or initially between the two walls at \(x\le-a_-\), so its harmonic mass is at most \((a_+-a_-)/L\) times its raw mass. Therefore Doob's inequality and
\[
 g(x)\le C h(x)\qquad(x>-a_+)
\]
bound the probability that the wide-minus-narrow projected supremum exceeds \(\epsilon W\) by \(O_\epsilon(\log L/L)\). The pointwise comparison follows from \(\sin u\le u\) measured from the lower endpoint of the \(g\) strip, and for the constant clip above \(K\) is immediate. These estimates depend only on the other roots and so may be multiplied by the independent mark bound \(w_j2^{-K}\), then summed over \(j\). Combining all failure bounds gives (1). In particular it avoids a rate assumption on typical stationary behavior versus a rare entrance.

## Transfer of uniform stationary sine projection to the marked time

Unconditionally on a hit, the same common-forest estimates compare the nominal full cap process and \(X^{(-j)}\), simultaneously in the sense that the PROBABILITY bound is uniform in which index is removed. The global safe-retention and deep-charge failures have the same unconditional bounds above. The event some full root hits \(H\) costs at most \(W2^{-H}\). The wide-minus-narrow probability is \(O_\epsilon(\log L/L)\); the additional root's total raw contribution through \(T\) exceeds \(\epsilon W\) with probability at most \(w_j/(\epsilon W)\le1/(\epsilon W)\) by its full additive martingale. Thus for each index \(j\) the probability of uniform projection discrepancy exceeding \(\epsilon W\), relative to the nominal cap projection, is bounded by a common deterministic function of \(W,N\) tending to zero for typical stationary starts (where \(S\to0\), \(W\to\infty\)). No union bound over the \(N\) possible indices is used.

In stationary probability, the conditional probability (given initial cloud) that the nominal uniform principal projection theorem fails tends to zero: its expectation tends to zero by the theorem. If that theorem is formulated with the zero extension of \(2^x\sin(-\pi x/L)\) on \([-L,0]\), replacing it by \(g\) costs at most \(O(K/L)\sup_{t\le T}\sum_{\rm selected} 2^x/W=o_P(1)\), by the full additive maximal inequality. Hence there is an initial-measurable bound \(q_N=o_P(1)\) for the unconditional-on-hit probability that any specified counterfactual \(X^{(-j)}\) fails uniform stability. For a genuine choice \(J=j\), root \(j\) has an unrestricted \(K\)-hit, and the counterfactual stability test depends only on other roots. Summing the product of independent probabilities gives
\[
 \Pr(\tau\le T,\ X^{(-J)}\text{ is unstable}\mid\text{initial})
 \le\sum_j w_j2^{-K}q_N=S q_N .
\]
Combine with (1) and evaluate the unmarked uniform projection at the random time \(\tau\); this proves (2). By the finite-window time law, the hit probability is asymptotic to a strictly positive constant times \(S\) on typical stationary starts, so the same statements hold in genuine quenched hit conditioning. This gives a strictly positive lower principal baseline on compact reciprocal-\(W/L^2\) Palm sets at entrance, not log uniform integrability at smaller exceptional masses.


## Strengthening: the comparison is uniform before and after actual entrance

Fix an entrance horizon \(T_0\le T\), with both of diffusive order (for example \(T_0=\lfloor b_0L^2\rfloor\), \(T=\lfloor(b_0+b_1)L^2\rfloor\)). On \(\{\tau\le T_0\}\), define \(B^{(-J)}_t\) for **every integer** \(0\le t\le T\) by removing every descendant of the retrospectively chosen initial winning root \(J\) from the actual selected cloud at time \(t\). Then (1) holds with \(\tau\le T_0\) and with the discrepancy replaced by
\[
 \sup_{0\le t\le T}|\langle g,B^{(-J)}_t\rangle-\langle g,X^{(-J)}_t\rangle|.
\]
Indeed, for each candidate \(j\), on the already charged event of **no full nonwinning-root upper hit of \(H\) through \(T\)** every actual background genealogy with original label different from \(j\) is contained in the same wide background forest, unless it crossed the wide lower wall. The previous upper-bound proof at \(\tau\) extends to all times by this event; it does not constrain the winning root's descendants or require the actual front to stay below \(H\) after \(\tau\). The exception cost is still at most \(\sum_j w_j2^{-K} W2^{-H}=O(S^2)\), by independence over initial roots, even when the successful root is identified retrospectively. Track deep first contacts over the whole actual selected genealogy through \(T\); the same unrestricted injected-mass submartingale controls the supremum. The lower containment in the actual and counterfactual uses the full-tree mass supremum through \(T\) **including** the successful family, and therefore remains valid after the front moves. The common wide-minus-narrow estimate is already uniform through \(T\). All exponents are unchanged: safe retention failure relative to \(S\) is \(O(L^{3-B})\), actual deep-contact probability at tolerance \(\epsilon W\) relative to \(S\) is \(O_\epsilon(L^{5-B}/W^2)\), and the weighted counterfactual deep and width errors after division by \(S\) are \(O_\epsilon(L^{2-B}/W+\log L/L)\).

Consequently (2) strengthens to a uniform bound with \(\sup_{t\le T}|\langle g,B^{(-J)}_t\rangle/W-(\pi/4)e^{-\kappa t/L^2}|\). In particular, this independently controls the ordinary old-root-only baseline at \(\tau\) and at \(\tau+\lfloor b_1L^2\rfloor\). No limiting reward of the winning family is presumed: its entrance siblings and future already-crossed descendants are separate from this controlled background.

The two-label inclusions and rare-event uniformity passed independent cold audit.
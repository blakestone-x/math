# Sharp log-log branching width beyond factorial moments by a bridge Jensen bound

**Theorem.** In the discrete fixed-\(N\) branching-selection walk, let \(J\ge1\) a.s., \(1<\mathbb EJ<\infty\), and conditional on \(J\) let the labeled child displacements be iid with a fixed law \(X\) independent of the count. Families are iid over parents and time. Assume \(\mathbb E[J(\log_+J)^3]<\infty\) and \(\mathbb E[(X_*^-)^2]<\infty\) for the best child \(X_*=\max_{i\le J}X_i\). Suppose \(\psi(t)=\log[(\mathbb EJ)\mathbb E e^{tX}]\) is finite in a neighborhood of the positive critical tilt \(\theta\), \(\psi(\theta)=\theta\psi'(\theta)\) and \(\sigma^2=\theta^2\psi''(\theta)>0\). Set \(v=\psi'(\theta)\), \(L=\log N\), \(W=L+3\log L\), \(K=\pi^2\sigma^2/2\). Then the fixed-\(N\) long-time speed satisfies
\[
 \theta(v-v_N)=K/W^2+O(W^{-3}),\qquad
 \sqrt{K/[\theta(v-v_N)]}=W+O(1).
\]
Jump laws may be unbounded, nonsymmetric or lattice. There is no factorial second-moment assumption. In particular one may take non-Gaussian two-sided exponential displacements and \(J\) with a mass proportional to \(j^{-5/2}\) on \(j\ge2\), together with any mass at 1: then \(\mathbb E J^2=\infty\) and the weighted factorial moment of 4246 is infinite as well. The treatment of infinite third marked log moment for unbounded jumps is not asserted here.

## Free strip inputs and marked pruning

Use the tested speed \(v_w\), centered tilt, \(K_h=e^{\gamma h}P^h\), \(D(x)=1+\min(x,w-x)\), and \(f_h=(1+\min(h,w^2))^{-3/2}\) of [4241](https://github.com/blakestone-x/math/blob/3f90e0e4ae9cf950e14afe907ebc89aba39a40e7/science/computational-time/audits/4241-independent-light-tail-width/theorem.md). In particular \(\gamma=K/w^2\), \(v_w=v-K/(\theta w^2)+O(w^{-4})\); \(P\) kills the centered step outside \([0,w]\). For \(h\le5w^3\) the unit-bin bound is \(K_h(x,I_i)\le C D(x)D(i)f_h\); macroscopic separation replaces \(f_h\) by \(Cw^{-3}\); terminal interval \(T=[0,A_*]\) gives \(K_h(0,T)\ge c w^{-3}\) when \(w^3/2\le h\le4w^3\). These first-moment walk facts in 4241 use only the tilted mgf and critical variance, not any pair or raw negative moment.

At parent coordinate \(x\in[0,w]\), discard the entire family if \(J>\Lambda(x)=e^{A+x}/(1+x)^{12}\). Keep the usual spatial killing. The first marked moment loss is \(V(x)=\mathbb E[J\,1_{\{J>\Lambda(x)\}}]/\mathbb EJ\). The positively bounded-below \(e^x/(1+x)^{12}\) allows fixed large \(A\) with \(\sup V\le 1/2\), by integrability of \(J\). Let \(V_i=\sup_{x\in I_i} V(x)\) over unit bins. Then
\[
 B_V=\sum_{i\ge0}(1+i)^2 V_i<\infty.
\]
Indeed \(x-12\log(1+x)\ge x/2\) for all sufficiently large \(x\); exchange sum and expectation and bound \(\sum_{i\le 2\log_+J+C}(1+i)^2\le C'(1+(\log_+J)^3)\). Constants are for a fixed law and cutoff. Count/jump independence implies that the discounted pruned mean walk kernel is
\[
 K_h^V(x,dy)=e^{\gamma h}\mathbb E_x\Big[1_{\{\text{walk stays in }[0,w]\text{ through }h,\ S_h\in dy\}}\prod_{t=0}^{h-1}(1-V(S_t))\Big].
\]
Actual pruned particle mean adds \(e^{\lambda(y-x)}\) as in 4241. All upper strip bounds transfer by domination.

## Endpoint return without a killed-potential spectral comparison

Under the free strip walk from 0, condition on survival through \(h\) and landing in \(T\) (discount is constant at fixed \(h\)). For \(w^3/2\le h\le4w^3\), the discounted numerator for conditional expected cumulative loss is, by the Markov property,
\[
 \sum_{t<h}\int K_t(0,dy)\,V(y)\,K_{h-t}(y,T)
 \le C\sum_i D(i)^2 V_i\sum_{t<h} f_t f_{h-t}
 \le C' B_V w^{-3}.
\]
Here \(D(y)\le C D(i)\) in a unit bin, the terminal interval requires only a fixed number of bins, and the \(t=0\) bound is simply the point mass. At least one of \(t,h-t\) is at least \(h/2\gg w^2\), which contributes \(O(w^{-3})\), and the sum of the remaining \(f_s\) through \(5w^3\) is \(O(1)\). Divide by \(K_h(0,T)\ge c w^{-3}\). Since \(0\le V\le1/2\), the survival factor is at least \(\exp[-2\sum_{t<h}V(S_t)]\). Jensen under the conditioned free bridge yields
\[
 K_h^V(0,T)\ \ge\ K_h(0,T)\exp(-2C'B_V/c)\ \ge\ c_V w^{-3}.
\]
This proves exactly the required lower return bound with no conditional overshoot or small perturbation assumption on \(V\).

## Split moments and the first-deletion charge

Conditional on a retained count, distinct children and their subsequent trees are independent. At a split parent \(x\), we may ignore all later count pruning and upper-bound the contribution by
\[
 C\frac{e^x}{(1+x)^{12}}
 \times \text{product of the two free killed descendant mean kernels from }x .
\]
This holds for equal or unequal positive descendant times: the ratio of the first-step ordered pair intensity to the product of first-step intensities is exactly \(\mathbb E[J(J-1)1_{\{J\le\Lambda(x)\}}]/(\mathbb EJ)^2\le \Lambda(x)/\mathbb EJ\). Using *full* descendant time in each free kernel avoids truncating or conditioning on a single child jump and gives the separated bound even for time one. For hits in a window \(\mathcal J\), expected completions from \(y\) are \(\le C e^{-\lambda y}D(y)\) by the free estimate and \(\sum_{t\le5w^3} f_t=O(1)\). A pair of distinct-child completions uses the preceding factor with the product of these mean bounds (or the mean counts with time zero excluded). Summing the ancestor means over bins \(i\) and split times bounds the contribution by
\(\sum_{i\le w} C e^{(1-\lambda)i}(1+i)^{-9}=O(1)\).
An ancestor hit contributing to its own descendant pair is controlled by the bounded mean completions near \(T\); identical hits contribute the first moment. The endpoint return gives \(\mathbb E\#\mathrm{hits}\ge c_V|\mathcal J|/w^3\), hence one-tree success probability \(\ge c'(|\mathcal J|/w^3)^2\).

For selection in a forest use the first-deletion charge of 4240/4246: when a full pruned candidate is first deleted by selection it has at least \(N\) competitors no farther left, themselves full pruned particles. Divide the ordered pair charge by \(N\) and multiply by the conditional candidate completion mean. The same-seed upper bound becomes
\[
 \frac C N\sum_{i\le w}(1+i)^{-9}
 \sum_{l\le b\le w}e^{\lambda l}D(b)^2D(l)\sum_{h\le5w^3} f_h^2 .
\]
Here \(e^{(1-\lambda)i}=O(1)\), bin \(i\) is the split, \(b\) the candidate, \(l\) the competitor, and \(D(i)^3\) is absorbed into \((1+i)^3\). If \(i\le w/4\) and \(b\ge w/2\), one kernel gains \(O(w^{-3})\) and the other \(f_h\) still sums to a constant. If \(i>w/4\), summing the ancestor weight gives \(O(w^{-8})\). If \(b<w/2\), the bin factors cost only a polynomial in \(w\) times \(e^{w/2+O(1)}\). In every case the charge is \(O(e^w/(Nw^3))\), since summing \(b\ge l\) first bounds the unrestricted bin sum by \(C e^w\): near the far edge both \(D(b),D(l)\) and the number of bins \(b\ge l\) are at most \(1+w-l\). Separate-seed pairs use the independent product with \(i=0\) and no count factor; the same separated and near-candidate cases work. Thus the expected lost hits from \(M\) seeds are at most \(CM^2e^w/(Nw^3)\). For the lower comparison the rank coupling uses full actual offspring lists; pruning can only remove children from the forest, and dominance of sorted locations is preserved by selection.

The free/pruned hit and charge bounds are precisely the forest window estimates used in [4246](https://github.com/blakestone-x/math/blob/dd7b1fe8e1d9962e27b89e035ccf44e8e1665180/science/computational-time/audits/4246-dependent-sibling-width/theorem.md). For clarity: \(M=r^6,\ w=W-r,\ R=\lfloor L^{1/4}\rfloor\), and window \(r\) has test ages in \([w^3/2,4w^3]\) and at least \(cw^3/r^2\) tests. Seed for \(H=O(M)\) generations before testing, keeping the best children and an additional second-best child of one designated parent on a fixed positive-probability event with second jump \(\ge-B\); this seeding is in the actual walk comparison, not inside the pruned strip. The aggregate squared negatives estimate gives floor \(-r^{26}\) with failure \(O(r^{-34})\) including count failures. Forest failure is \(O(e^{-cr})\) since \(e^w/(Nw^3)\le Ce^{-r}\). Success costs \(O(1+r^{26})\) relative to \(v-K/(\theta W^2)\); reaching that window requires failure of its predecessor, so expected success cost per block is bounded. Total failure costs \(O(L^3 R^{-17})=O(1)\) in expectation by Cauchy–Schwarz on the sum of negative best-child steps. Stop by \(\lceil2L^3\rceil\); the final unfinished piece at time \(n\) costs \(O(L^3)\) in expectation via the last deterministic \(O(L^3)\) generations' negative best-child increments. Fixed-\(N\) subadditive speed existence and the other speed inequality follow from 4238, since \(\mathbb E X_*^-<\infty\). Divide by \(n\) first, then apply the \(N\)-asymptotic.

## Comparison and scope

The bounded-displacement threshold is in v8 and audit 4230; here the bridge estimate and use of full free descendant kernels transplant the finite third marked logarithm regime to unbounded light jumps, with independence of child displacements and the offspring count. The cutoff and pair-loss geometry are inherited from v8; the Jensen bound avoids the nonlocal spectral potential problem. [Mallein's alpha-stable-spine theorem](https://arxiv.org/abs/1503.03762) and [Bérard–Gouéré](https://arxiv.org/abs/0811.2782) supply leading-law context, and [Mallein Habilitation Eq. (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) records the sharper prediction. Targeted search did not locate a primary reference subsuming this remainder and moment regime. No external peer review or exhaustive priority assertion.

## Conditional-mean/pair extension to dependent siblings

Replace the theorem’s iid conditional displacement assumption by the following two assumptions, for all \(j\) in the support of \(J\):
\[
 \mathbb E[\textstyle\sum_{i\le j}\delta_{X_i}\mid J=j]=j\mu,
\qquad
 \mathbb E[\textstyle\sum_{i\ne l}\exp\{\theta(X_i+X_l)+\epsilon(|X_i|+|X_l|)\}\mid J=j]\le C j(j-1)
\]
for a fixed probability law \(\mu\), constants \(\epsilon>0,C<\infty\). All remaining assumptions/notation of the theorem are unchanged (\(X\) is now a draw from \(\mu\)). The first condition asks only that the *average* marginal intensity be count-independent, not the individual labels. The second is a uniform conditional pair moment **per ordered pair**, not an integrable unconditional pair intensity. Thus the unconditional weighted factorial moment may still be infinite.

The pruned first intensity is identical to the independent-displacement proof, so precisely the same conditioned-bridge Jensen proof gives \(K_h^V(0,T)\ge c w^{-3}\) and all upper kernel bounds hold. At split parent coordinate \(x\), the conditional pair bound with \(J\le\Lambda(x)\) gives weighted pair intensity at most \(C\Lambda(x)\mathbb EJ\). As in 4246, after reserving some part of \(\epsilon\), the same bound for the tilted weight multiplied by \((1+|Z_i|)(1+|Z_l|)\) is \(C'\Lambda(x)\); on \(|Z_i|>w/16\) it is \(C'\Lambda(x)e^{-cw}\). Here \(Z_i=\theta(v-X_i)-a\) in original-law coordinates, and \(e^{-\lambda Z_i}\) is bounded by a constant times \(e^{\theta X_i+\epsilon |X_i|/4}\) uniformly at large \(w\). The polynomial factor absorbs less than another fixed part of \(\epsilon\). Descendant trees after the split are conditionally independent given the whole first list. This gives
\[
 C\Lambda(x)e^{\lambda(b+l-2x)}D(x)^2D(b)D(l)f_{h-1}^2 .
\]
For \(x\le w/4+1,b\ge w/2\), small \(|Z_i|\le w/16\) keeps the candidate subsequent kernel separated; at \(h=1\) it is a zero-step point mass and contributes zero. The complementary weighted tail pays \(e^{-cw}\le Cw^{-3}\) and \(f_{h-1}^2\le f_{h-1}\). Consequently the improved separated estimate is the same expression with \(f_{h-1}^2\) replaced by \(w^{-3}f_{h-1}\). The same factorial bound applies to arbitrary unequal positive completion times, or directly to the product of the two completion means at the first children. Everything in the forest charge remains unchanged, including \(e^{(1-\lambda)i}(1+i)^{-9}\), the \(O(w^{-8})\) high-ancestor sum, and \(\sum f\le C\). Seeding in 4246 uses only the best-child negative second moment plus a bounded acceptance trial for an extra child, so no label-independent jump marginals are needed there. This proves the same conclusion with these two substitute hypotheses.

Explicit example: let \(J\) independent of a standard Gaussian \(G\); give all \(J\) siblings the same jump \(G\). Take \(\Pr(J=j)\) proportional to \(j^{-5/2}\) for \(j\ge2\), with possible mass at 1. The conditional intensity hypothesis holds, the conditional weighted pair average is a single finite Gaussian moment, and \(\mathbb E[J(\log_+J)^3]<\infty\). However \(A_\epsilon\) in 4246 is infinite because \(\mathbb E J(J-1)=\infty\). This case has maximally dependent sibling displacements and still satisfies the sharp width law under these hypotheses.
Independent internal audit reconstructed the bridge/Jensen step, conditional intensity factorization, weighted cutoff split and the infinite-variance examples. Not externally peer reviewed.

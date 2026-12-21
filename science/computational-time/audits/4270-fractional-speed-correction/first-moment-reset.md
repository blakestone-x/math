# First-moment virtual population reset for branching-selection strips

An independent internal audit checked the conditional leave-one-parent-out estimate and its applicability to the earlier cap proofs. This supplies the only change needed in the forward profiles of 4266, 4267, and [4270](theorem.md) to remove the negative-best square-moment hypothesis, while keeping the existing finite family count and \(1<\mathbb EJ<\infty\) assumptions. The corresponding nonlinear converse and mean speed argument need only the negative best first moment ([4259](../4259-leading-law-tail-criterion/theorem.md)). Do not attribute an improved hypothesis to the original Mallein theorem; for the negligible family-tail regime one can use the 4267 forward comparison with arbitrarily small potential and exact-top-\(N\) upper-speed comparison under first moment.

## Lemma: rescue by a bounded count of modest children

In an \(N\)-particle branching-selection process, suppose the current true top \(n\le N\) particles each dominate, rank-by-rank, the \(n\) virtual particles in a shape contained in \([z,z+w]\). In centered normalized coordinates let \(D_i=-Y_i\) be original jumps and \(S=\max_i D_i\) the best one; assume \(\mathbb E S^-<\infty\). Every original family is finite and nonempty. Families are identical in distribution and independent across parents conditional on the past, but dependence within one family is arbitrary.

Choose fixed constants \(T_0,J_0>0\) such that
\[
 G=\min(J_0,\#\{i:D_i\ge -T_0\}),\qquad \mathbb E G>1 .
\]
This is possible by monotone convergence because \(\mathbb EJ>1\). Here \(J_0\) is an integer and \(T_0\) is chosen nonnegative. Expose the original families of all \(n\) parents matched to the virtual profile, even if some are discarded by the auxiliary caps. On the event that the proposed profile fails at one or more bins, use this reset:

1. If \(\sum_{r=1}^n G_r\ge n\), at least \(n\) original distinct children are at or above \(z-T_0\). Their parents lie at or above \(z\). Keeping the \(N\) rightmost true children guarantees the top \(n\) are all \(\ge z-T_0\), so resetting the virtual origin to \(z-T_0-w\) preserves rank domination.
2. Otherwise take one original best child per matched parent; they exist and are distinct by genealogy. Their minimum is \(\ge z+\min_r S_r\). Reset the origin to \(z+\min_r S_r-w\).

If \(E_0=\{\sum_r G_r<n\}\), the exceptional loss in reset rule 2 is bounded by
\[
 \begin{aligned}
 \mathbb E\big[\mathbf 1_{E_0}(\min_r S_r)^-\mid\mathrm{past}\big]
 &\le\sum_{r=1}^n\mathbb E\big[\mathbf 1_{\{\sum_{s\ne r}G_s<n\}}S_r^-\mid\mathrm{past}\big]\\
 &\le n e^{-c n}\,\mathbb ES^- .
 \end{aligned}
\]
The first inequality uses \((\min_r S_r)^-\le\sum_r S_r^-\) and that \(G_s\ge0\). The leave-one-out event is independent of \(S_r\) given the past; the distribution over the other matched parents is iid. Since \(\mathbb EG>1\), bounded iid concentration gives the same \(\exp(-cn)\) upper bound for the other \(n-1\) summands falling below \(n\), for large \(n\). This bound does not require independence between failure at a profile bin and any of its own parents' jumps, nor independence of \(G_r,S_r\).

If successful virtual origin translation is \(-a\), all failures together therefore incur expected extra negative displacement at most
\[
 (T_0+w+|a|)\,\mathbb P(\mathrm{profile\ fail}\mid\mathrm{past})
       +n e^{-cn}\mathbb ES^-.
\]
The original proofs bound profile failure by \(o(N^{-b})\) for all \(b\) and have \(n\) much larger than every power of \(L=\log N\) (in fact one left/interior bin suffices; each proof gives superpolynomial lower bounds even at the sparsest positive bin). Thus the extra loss is negligible against every fixed inverse power of \(L\). Rank coupling and expected speed convergence then give the same conclusions with \(\mathbb E S^-<\infty\), not a second moment. The fractional theorem's drift margin, cap counts and Chernoff probability are otherwise unchanged. The same extension applies to the positive finite crossover and arbitrary regularly varying leading-law cases; the \(c=0\) forward comparison uses 4267's proof itself with arbitrarily small positive comparison potential rather than Mallein's existing square assumption.


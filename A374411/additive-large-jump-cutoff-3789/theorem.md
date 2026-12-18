# Exact additive deletion cutoff under a double continued-fraction jump

Let \(R_\theta(k)\) be the eventual translation-rigidity cutoff of [3771](https://github.com/blakestone-x/math/blob/9806cdde3f6d965687c03e6759ce8eb7d0950e71/A374411/rotation-deletion-rigidity-3771/theorem.md): for every \(n\ge R_\theta(k)\), equal standardized cyclic rank patterns of two \(n-k\) element subsets of \([n]\), ordered by multiples of \(\theta\), imply that the subsets are integer translates.

**Theorem.** Let \(2\le q\le k<Q\), where \(q,Q\) are successive convergent denominators of irrational \(\theta\). Put \(r=k-q\), \(m=r+2\), \(L=\|q\theta\|\), \(\ell=\|Q\theta\|\), \(\delta=\min_{1\le j<q}\|j\theta\|\), \(\eta=\max(\ell,L-\ell)\). Suppose
\[
 (k+1)\eta+\lfloor k/q\rfloor L\le \delta. \tag{I}
\]
If \(m\ell<L\), then **\(R_\theta(k)=mQ+q\)**. Independently of \(m\ell<L\), if \(mL<1/q\) then
\[
 mQ+q\le R_\theta(k)\le m(Q+q).
\]
In particular, for any fixed \(r\), along jumps \(Q/q^2\to\infty\) the cutoff is \((r+2)Q+O_r(q)\), including arbitrary following partial quotients. In the different regime \(r\to\infty,\ q/Q\to0\) under (I), the bounds of §4 below give \(R_\theta(k)\sim rQ\). This is strictly stronger than the prior \(q=o(k)\) scale in that it allows \(q\) and \(k\) to be comparable, or \(k/q\to1\) with \(k-q\to\infty\). The theorem does not assert the cutoff for arbitrary unbounded-type slopes.

## 1. Any collision forces a long run of deletions

Reflect angle if needed, so \(q\) has signed step \(+L\) and \(Q\) signed step \(-\ell\). The corresponding convergent numerators are denoted \(p,P\). The determinant identity reads \(QL+q\ell=1\); \(0<\ell<L\). For \(n\ge 2Q+q\), a label \(z\le Q\) has clockwise neighbor \(z+Q+q\) at angle \(L-\ell\), and \(z>Q\) has \(z-Q\) at angle \(\ell\). The ambient maximum gap is at most \(\eta\) and the retained maximum gap at most \((k+1)\eta\).

Pair equal cyclic patterns by numerical rank \(i\), with displacement \(d_i=v_i-u_i\). Writing \(d_i=(v_i-i)-(u_i-i)\) as a difference of nondecreasing sequences in \([0,k]\) proves that its range is \(\le k\). For adjacent circular ranks \(i,j\), the signed gap difference is congruent to \((d_j-d_i)\theta\) modulo one, and has absolute value strictly less than \((k+1)\eta\), because the gaps are positive. For a nonzero integer \(e\) of absolute value \(\le k\) not divisible by \(q\), write \(|e|=h q+t,\ 0<t<q\). Its distance modulo one to zero is at least \(\delta-hL\ge(k+1)\eta\). Therefore all circularly adjacent displacement differences are divisible by \(q\). Circular connectedness gives all \(d_i\) congruent modulo \(q\), also in numeric order. If they are not all equal, at a numeric adjacency where they differ, one set deletes at least \(q\) consecutive labels between the two ranks. Call this set \(U\).

As some gaps change (irrationality), and gaps in each set sum to one, \(U\) has a gap larger than its match. Its increase is at least \(L\), since any nonzero displacement difference lies in \([-k,k]\), \(k<Q\), and best approximation gives distance to the nearest integer at least \(L\). This large gap is strictly longer than \(L\). However any generic length-\(L\) arc lying strictly within this gap contains at most \(r+1\) ambient labels: all are deleted, and at most one belongs to a designated \(q\) consecutive deletions in \(U\), by \(\delta>L\) from (I). Here “generic” means neither endpoint is an ambient orbit point.

## 2. Interior count lower bound

At \(n=mQ+q-1\) let \(x=Q\) and compare \(x,x+q\). Their clockwise angular separation equals \(L\). Under \(m\ell<L\), any relative label \(j\in[-Q+1,(m-1)Q+q-1]\) satisfies \(|j|\ell/Q<L<1/Q\). Comparing \(j\theta\) with \(jP/Q\) shows that only residues \(0,1/Q\) can enter \((0,L)\): other residues have distance at least \(1/Q\) from the wrap endpoint, and the residue \(2/Q\) and larger stay above \(2/Q-L>L\). For residue 0, \(j=hQ\) with \(h\ge0\), the phase is \(-h\ell\) and never enters. For residue \(1/Q\), \(j=q+hQ\) with \(-1\le h\le m-2\); this follows from the convergent determinant or the signed step identity. Its signed phase is \(L-h\ell\), and precisely \(h=1,\dots,m-2=r\) enter. These are outside the interval of numeric labels from \(x\) to \(x+q\).

There is a second proof of the same \(r\) interior count whenever \(mL<1/q\), regardless of \(m\ell\). The half-open arc beginning at \(Q\theta\) has count
\[
 nL+\sum_{j=1-q}^{0}\{j\theta+\ell\}
       -\sum_{j=0}^{q-1}\{j\theta-(m-1)\ell\}
\]
by the [3778](https://github.com/blakestone-x/math/blob/ae46191d307994d4eb6c29da5a78e31c50c2beac/A374411/cutoff-irrationality-exponent-3778/theorem.md) telescoping identity, with \(n=mQ+q-1\). For both sums compare to the corresponding \(jp/q\) q-grid residues. The perturbations have absolute value less than \(mL<1/q\); only \(j=0\) can wrap, and it wraps exactly once in the second sum. The \(q\)-grids have equal sum, while the change in their difference is \(-1+mq\ell-(q-1)L\). Thus the half-open arc has \(m-1\) labels by the determinant identity and the open arc has \(m-2=r\).

Remove the \(q-1\) labels numerically between \(Q,Q+q\) and every label in their open clockwise arc in both subsets. Remove one endpoint in each subset, choosing opposite endpoints. If any required deletions overlap, pad both identically to exactly \(k\) without removing label 1 or either endpoint. Label 1 was not in the open arc since its numeric distance from \(Q\) is \(<Q\), and \(n\ge k+2\) suffices for padding. The swapped label has the same numerical rank and circular position, the subset minima are both 1, and the collision is not a translation. This proves \(R_\theta(k)\ge mQ+q\).

## 3. Exact and near-exact upper bounds

Under \(m\ell<L\), at \(n_0=mQ+q\) every generic length-\(L\) arc has at least \(m\) ambient labels. It suffices to check the count immediately after the left endpoint passes each ambient label \(z\): on every open interval between two successive exits (as the left endpoint goes clockwise), entries can only increase the count. We consider the right limit after exits, including simultaneous entries. If \(z\le mQ\), use
\[
 a=\lfloor(z-1)/Q\rfloor,\qquad b=\lfloor(mQ-z)/Q\rfloor,\qquad a+b=m-1.
\]
The \(a\) labels \(z-hQ,\ 1\le h\le a\) and the \(b\) labels \(z+q+hQ,\ 1\le h\le b\) have respective distances \(h\ell\) and \(L-h\ell\), strictly between \(0,L\). All are in range and distinct. The label \(z+q\) is exactly at the right endpoint before the small positive shift and enters as \(z\) exits, giving \(m\) points. If \(z>mQ\), the \(m\) labels \(z-hQ,\ 1\le h\le m\) are all in the strict interior already. A finite set of strict interior witnesses persists for a sufficiently small positive shift, proving the right-limit assertion. The bound for generic arcs persists for all \(n\ge n_0\) by nesting of ambient sets. This contradicts the gap from §1 (its generic length-\(L\) subarc contains at most \(r+1=m-1\)), proving exactness.

For unconditional upper \(m(Q+q)\) under (I), a block of \(Q+q\) consecutive labels has maximum ambient gap at most \(L\): in the initial block \([1,Q+q]\), use \(z+q\) if \(z\le Q\), otherwise \(z-Q\). Translating labels rotates this conclusion. A generic length-\(L\) arc therefore meets each of \(m\) pairwise disjoint such blocks, again contradicting §1. For fixed \(r\) and \(Q/q^2\to\infty\), (I) follows from \(\eta<L<1/Q\) and \(\delta>1/(q+q_{\rm prev})\), and \(mL<1/q\) eventually.

## 4. Sharp asymptotic when \(r=k-q\to\infty\)

The uniform arc discrepancy \(<2\) in [3778](https://github.com/blakestone-x/math/blob/ae46191d307994d4eb6c29da5a78e31c50c2beac/A374411/cutoff-irrationality-exponent-3778/theorem.md) gives at least \(r+2\) points in any generic length-\(L\) arc if \(nL\ge r+3\), again contradicting §1. Therefore \(R_\theta(k)\le\max(2Q+q,\lceil(r+3)/L\rceil)\). Its one-swap lower bound gives \(R_\theta(k)>\lfloor(r-1)/L\rfloor\) if that tested size is at least \(k+2\). Thus when \(r\to\infty,\ q/Q\to0\) and (I) holds, \(R_\theta(k)\sim r/L\sim rQ\). In particular \(k/q\to c>1\) and \(Q/q^2\to\infty\) satisfy (I); if \(k-q\to\infty\) and \(k/q\to1\), the same jump condition suffices. This argument does not require a second jump.

## Exact examples and why the following jump matters

Run `node check.cjs` for an exhaustive exact regression with q=2, Q=9 and k=3. For the slope [0;2,4,4,1,1,…], the stronger condition holds and R=29. For [0;2,4,1,1,…], the same first denominators and isolation hold, but the next-jump condition fails. There is a nontranslation collision at size 30, and exhaustive equality checking rules out all collisions at sizes 31–33. The unconditional upper bound covers every size at least 33, proving R=31. Thus the following tail can change the exact cutoff even when q,Q,k are fixed.

## Scope

This extends the neighboring exact \(k=q\) theorem [3787](https://github.com/blakestone-x/math/blob/1bf34f2f1f29190a0ac40cfef68140754bb4ec8b/A374411/exact-large-jump-cutoff-3787/theorem.md) to \(k>q\) under stated hypotheses, without asserting its stronger single-budget endpoint for arbitrary following tail. It uses standard ambient rotation geometry (compare [Sós Permutations](https://arxiv.org/abs/2007.01132)) and the 3778 sawtooth discrepancy, not a proof of any golden-slope greedy conjecture. The arithmetic and arc-count arguments passed independent cold audit, and the companion checker uses exact quadratic arithmetic. Prior-art check: 18 December 2026. No historical priority or external review claim.

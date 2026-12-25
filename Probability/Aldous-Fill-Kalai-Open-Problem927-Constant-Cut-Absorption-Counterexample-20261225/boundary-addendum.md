# Endpoint complement to the Kalai absorption counterexample
December 25, 2026. Addendum to the constant-cut counterexample for Aldous–Fill Open Problem 9.27; not a separate open-problem resolution. Derived independently by two referee workers and checked by the counterexample author lane.

**Theorem.** Consider the strictly downward \(n\)-state chain in the original problem: \(p(1,1)=1\), \(p(i,j)=0\) when \(i\ge2,j\ge i\), and
\[
 \kappa=\max_{\varnothing\ne D\subseteq\{2,\ldots,n\}}\frac{|D|(n-|D|)}{n \sum_{i\in D,j\notin D}p(i,j)}.
\]
For every real \(a\ge0\), if \(\kappa\le1+a/n\) then
\[
             \max_i \mathbb E_i T_1\le e^{2a+4}.
\]
In particular \(\kappa\le1\) implies the uniform absolute bound \(e^4\). Thus the fixed thresholds are exactly distinguished: every fixed bound \(K\le1\) forces bounded mean absorption (whenever there are qualifying chains), whereas every fixed \(K>1\) permits a positive power of \(n\) by the companion branching counterexample. The numerical constant \(e^4\) is an upper bound, not asserted optimal.

**Proof.** For \(n=2\), the mean absorption time from the unique transient state is exactly one. For \(n\ge3\), any two distinct transient states \(i>j\ge2\) have a two-element set \(D=\{i,j\}\) whose cut mass is \(2-p(i,j)\), since strict downwardness forbids a self-loop or \(j\to i\). Applying the ratio definition to this exact set gives
\[
   \frac{2(n-2)}{n(2-p(i,j))}\le 1+\frac an,\qquad
   p(i,j)\le \frac{2a+4}{n+a}\le\frac{2a+4}{n}.
\]
Put \(c=(2a+4)/n\). For a start \(i\ge2\), the event \(T_1>k\) means \(k\) consecutive transitions through transient states. Their labels form a strictly decreasing sequence \(i>i_1>\cdots>i_k\ge2\). There are exactly \(\binom{i-2}{k}\) such sequences for \(0\le k\le i-2\), and every corresponding path has probability \(\prod_{\ell=1}^k p(i_{\ell-1},i_\ell)\le c^k\). After \(i-2\) transient-to-transient transitions no more can occur. Consequently the tail-sum identity yields
\[
 \mathbb E_i T_1=\sum_{k=0}^{i-2}\mathbb P_i(T_1>k)
 \le \sum_{k=0}^{i-2}\binom{i-2}{k}c^k
 =(1+c)^{i-2}\le e^{c(i-2)}\le e^{2a+4}.
\]
The starting absorbing state has \(T_1=0\). This proves the theorem. No stationarity weighting, time rescaling, or graph regularity is assumed. As in the companion paper, \(\kappa\) is at least \((n-1)/n\) by any singleton transient set. The lower threshold therefore approaches 1 as \(n\to\infty\).

**Attribution and limitation.** Exact original ratio and downward transitions are in Section 9.6.3, Open Problem 9.27 of Aldous–Fill, compiled p.332, original chapter PDF p.24. The above is an elementary consequence of its two-state cut inequalities, not a claimed sharp constant or standalone novelty. It complements the companion fixed-\(K>1\) counterexample and may be included as an addendum with the same provisional priority caveat.
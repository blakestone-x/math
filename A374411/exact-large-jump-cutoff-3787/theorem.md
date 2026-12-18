# Exact last deletion collision after a large continued-fraction jump

For an irrational \(\theta\), put the labels \(1,\dots,n\) around a circle by increasing \(\{j\theta\}\). Standardize a retained set by its increasing numerical ranks. Two standardized circular patterns are equal if they agree up to cyclic rotation, not reflection. Let \(R_\theta(k)\) be the least \(N\ge k+2\) such that for every \(n\ge N\), two sets of \(n-k\) labels with the same circular pattern are integer translates.

**Theorem.** Let \(q\ge 2\) and \(Q\) be successive denominators of ordinary simple continued-fraction convergents of \(\theta\), and let \(a\) be the partial quotient taking \(q\) to \(Q\). Put
\[
 L=\|q\theta\|,\qquad \ell=\|Q\theta\|,\qquad
 \delta=\min_{1\le j<q}\|j\theta\|,\qquad \mu=\max\{\ell,L-\ell\}.
\]
If \(a\ge 2\) and \((q+1)\mu\le\delta\), then
\[
 \boxed{R_\theta(q)=2Q+q.}
\]
In particular the hypotheses hold if \(a\ge q+1\). The theorem is exact at the stated convergent-index deletion budget; it is not a formula for arbitrary \(k\) and arbitrary slopes. It complements the [bounded-type envelope](../sharp-bounded-type-cutoff-envelope-3779/theorem.md), where a collision at size \(Q\) illustrated the large-jump obstruction.

## Convergent geometry and the last counterexample

Reflect the circle if necessary so that the signed errors at \(q,Q\) are \(+L,-\ell\), respectively. This reflection reverses both patterns and does not affect the rigidity question. The standard best-approximation and adjacent-error identities give
\[
 0<\ell<L,\qquad \min_{1\le j<Q}\|j\theta\|=L,\qquad
 \delta=aL+\ell .
\]
The best-approximation assertion is also given by the unimodular argument in [3777](../sharp-rotation-deletion-scale-3777/theorem.md). The last identity follows by applying the convergent recurrence to signed errors at the predecessor of \(q\), at \(q\), and at \(Q\), using alternation. In particular \(\delta-\ell>L\) and \(Q>q\). Since \(\mu<L\), \(a\ge q+1\) implies the displayed hypotheses.

Take \(n=2Q+q-1\). The positive open arc from the label \(Q\) to \(Q+q\) has length \(L\) and is empty. Indeed the label difference from \(Q\) ranges from \(-(Q-1)\) to \(Q+q-1\). Nonzero differences of magnitude below \(Q\) have norm at least \(L\), difference \(Q\) has negative error \(-\ell\), and \(Q+r\) for \(0<r<q\) has norm at least \(\delta-\ell>L\). Delete \(Q+1,\dots,Q+q-1\) in both sets, and delete \(Q\) in one set and \(Q+q\) in the other. The exchanged label has the same numerical rank and circular position. Both minima are 1 but the sets differ, so the collision is not a translation. Thus \(R_\theta(q)\ge2Q+q\).

## No collisions from size \(2Q+q\) onward

Fix \(n\ge2Q+q\). Every ambient label has a clockwise point at distance at most \(\mu\): use \(z+Q+q\) at distance \(L-\ell\) when \(z\le Q\), and \(z-Q\) at distance \(\ell\) otherwise. Consequently every gap of a \(q\)-deletion subset is at most \((q+1)\mu\le\delta\). Its length is positive, so the signed difference of any two retained gaps has absolute value strictly less than \(\delta\).

Suppose two retained sets have the same pattern, and pair their labels \(u_i,v_i\) by increasing numerical ranks \(i\). Each of \(u_i-i,v_i-i\) is nondecreasing and belongs to \([0,q]\), so \(d_i=v_i-u_i\) has range at most \(q\). For any ordered pair \(i,j\) adjacent clockwise in the common circular pattern, the matched gap difference modulo one is \((d_j-d_i)\theta\). Its absolute value is less than \(\delta\); hence any nonzero \(d_j-d_i\) equals \(q\) or \(-q\). If \(d\) is constant the sets are translates. Otherwise, because the circle is connected and the range is at most \(q\), \(d\) takes exactly two values at distance \(q\). Some transition also occurs between consecutive **numerical** ranks. At that transition the two sets' internal deletion counts differ by \(q\). One set, say \(U\), therefore spends all \(q\) deletions in a single consecutive numeric run, with none outside it.

At least one gap of \(U\) must be strictly larger than its match: all gaps in each set sum to 1, and a nonconstant \(d\) changes at least one gap since \(\theta\) is irrational. The difference for such a gap is exactly \(L\). Indeed the only possible nonzero change is \(\pm q\) in numeric endpoint difference, and the signed gap differences lie in \((-\delta,\delta)\subset(-1/2,1/2)\). In particular the larger gap has length \(>L\).

This gap contains an ambient deletion, since \(\mu<L\), and contains only one, say \(z\): any two deleted labels in the run differ by less than \(q\) and so are separated by circle distance at least \(\delta\), whereas two interior points of the gap have clockwise separation strictly below \(\delta\). If \(z+Q+q\) is available, the two labels \(z+Q,z+Q+q\) survive, and bracket \(z\) in an arc of length \(L\) by their signed displacements \(-\ell,L-\ell\). The reflected step gives the same conclusion if \(z-Q-q\) is available. Either would contradict a larger gap.

Thus \(n-Q-q<z\le Q+q\). As \(n\ge2Q+q\), both \(z\pm Q\) are in range; they survive. All available differences from \(z\) have magnitude \(<Q+q\). Other differences of magnitude below \(Q\) have norm at least \(L>\ell\); those of the form \(\pm(Q+r)\), \(0<r<q\), have norm at least \(\delta-\ell>L\). So the surviving gap enclosing \(z\) goes from \(z+Q\) clockwise to \(z-Q\), with ordered numeric difference \(-2Q\). The shorter matching gap has to reduce its angle by \(L\), so its ordered numeric difference is \(-2Q-q\), by the signed orientation and irrationality. But the labels \(z-Q,z+Q\) bracket the entire \(q\)-deletion run numerically. Their numerical ranks differ by \(2Q-q\), and the matching rank pair has label difference in absolute value at most \((2Q-q)+q=2Q\). This contradiction proves the upper bound.

## Reproduction and literature context

Run the [exact boundary regression](check.cjs) with Node.js. It compares circular patterns in \(\mathbb Q(\sqrt5)\) for four quadratic slopes with \((q,Q)=(2,5),(3,7),(4,13),(3,10)\). It searches for a collision at the last nonrigid size and exhausts all deletion sets at the next three sizes in each example. The proof, not finite checking, establishes the infinite range.

[OEIS A374411](https://oeis.org/A374411) supplies the motivating golden-slope problem. Bockting-Conrad, Kashina, Petersen and Tenner, [*Sós Permutations*](https://arxiv.org/abs/2007.01132), study the ambient rotation orders and their parameter regions, rather than the fixed-deletion comparison here. Related-text checks on 18 December 2026 did not identify this specific cutoff. No priority or external peer-review claim is made.

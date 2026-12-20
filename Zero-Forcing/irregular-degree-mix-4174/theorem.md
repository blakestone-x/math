# Irregular minimum-five Boyer degree mix and smaller deficiency cutoffs

Let n≥500. For ordinary forcing suppose every degree is at least 5; for rooted forcing suppose every actor except the suppressed root has degree at least 5 (the root's degree is arbitrary). Let n5 be the number of eligible degree-five vertices and n7 the number of eligible vertices of degree at least seven. If
\[
                    n_5\le .081n+.64n_7 ,
\]
the full corresponding Boyer comparisons hold. Even without this degree mixture, both comparisons hold if matching deficiency \(d=n-2\nu(G)\) is at least \(0.0129n\) for \(n\ge500\), or at least \(0.0077n\) for \(n\ge1000\). These improve the earlier finite .03n deficiency result (with no change in the asymptotic mechanism), and the degree mix gives a separate structural class allowing a macroscopic fraction of degree-five vertices in the very-small-deficiency branch. For example, if every vertex is either degree five or degree at least seven and only one root is suppressed, the degree condition permits roughly 44% degree-five vertices. The case of all degrees five remains open.

## Deficiency

Apply the previous [AM–GM parity-fort bound](../matching-deficiency-degrees-four-five-4154/theorem.md), whose upper bound on fort size divided by n for an integer \(u\) with \(1\le u<d\) is
\[
 \frac{2^{u-1}}{2^u-1}\left(\sqrt{1+d/n}-\sqrt{d/n-u/n}\right)^2 .
\]
The bound decreases with \(d/n\) and increases with \(u/n\). At n≥500 with \(d/n\ge .0129\), take u=4 and use \(\sqrt{1.0129}<1.00643\), \(\sqrt{.0129-.008}=.07\): the answer is below .468. At n≥1000 with \(d/n\ge .0077\), take u=5 and use \(\sqrt{1.0077}<1.00385\), \(\sqrt{.0077-.005}>.05196\), again below .468. The [universal .468 low band](../uniform-degree-five-468-band-4155/theorem.md) handles smaller ranks. Above .468n, the seeds disjoint from the fort meet the stronger rooted failure benchmark, regardless of suppression.

## Weighted matching comparison

For a maximum matching, perform the \(p=.57\) blue sampling on its blocks as in [4154](../eligible-minimum-degree-six-4154/theorem.md): within each edge use BW, WB, BB with probabilities \(1-p,1-p,2p-1\); unmatched vertices sample independently. Each fixed seed of size k is initially included with probability at most \(p^k\). Delete from the sampled blue set every eligible blue actor with fewer than two white neighbors. Every subset of the survivors fails. As in 4154, for any \(m\ge4\) fixed selected vertices not in the conditioned block, the probability of at most one white is at most the independent value \(p^{m-1}(m-(m-1)p)\). Indeed replacing one full dependent pair with independent bits increases the probability by \((1-p)^2(\Pr(R=1)-\Pr(R=0))\) where \(R\) counts whites in the other selected vertices. Their odds \(\Pr(R=1)/\Pr(R=0)\) are at least \((m-2)(1-p)/p>1\); block independence and the explicit odds for singleton and dependent pair give this immediately.

For an eligible vertex with at least e neighbors, e=5,6,7, the survival lower bounds for matched/unmatched are
\[
 M_e=p-(1-p)p^{e-1}-(2p-1)p^{e-2}\bigl((e-1)-(e-2)p\bigr),\qquad
 U_e=p-p^e(e-(e-1)p).
\]
For the matched case condition on it blue and its mate white or blue and choose e−1 other distinct neighbors. For the unmatched case choose e neighbors independently of the actor's own block. Considering only these neighbors can only increase deletion probabilities. These are precisely the preceding inequalities and the all-blue block bound. The suppressed root survives with probability p, so may be treated as nominal degree six. Use e=5 for degree five, e=6 for degree six, e=7 for degrees at least seven. The maximum \(M_e-U_e\) is \(D=M_5-U_5=.058896559404\). Thus the expected survivor count is at least
\[
 nM_6-(M_6-M_5)n_5+(M_7-M_6)n_7-Dd .
\]
Whenever this expression is at least n/2, the proof of 4154 converts survivors into the rooted failure benchmark for every \(k>.457n\) by Jensen and the seed containment bound; smaller ranks are covered here by 4155. That conversion only uses the expectation bound and not a lower bound on all degrees. For \(d<.0129n\) and \(n_5\le .081n+.64n_7\), the expression exceeds \(n/2\), because the rational minimum normalized slack is at least .0000360368675674 and the remaining n7 coefficient is positive (.00002396952999). This proves the criterion in the complementary matching regime. The two finite deficiency guards and survival-profile implications are checked by direct rational arithmetic. No claim of resolving the entire minimum-five case or of external review.

**Verification.** Run `node check.cjs` for the exact rational guards. A cold internal audit reconstructed the pair-conditioning argument and verified arbitrary root suppression, the deficiency bounds, and the all-ranks transfer. No external peer review is claimed.

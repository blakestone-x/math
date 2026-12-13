# Independent proof review: equal-target multiscale bound

**PASS.** I reconstructed the local inequality, its global corollary and the conditional statement of scope. Source SHA-256 (theorem, checker, output in that order):

```
28b35e4c519aee4a7919fcb66dae12acc05bd347ffb47c87d9f3d6be03f072ad  theorem.md
9352fef254a442f70df36b4934c103532de8e7ee1b196c3eff7f877ef76ed249  verify.py
fda3bbdd7b0fdf5a4450b841bd26c960fca3d8acaa15f94fed5f66fec72edeef  replay.txt
a536111a12474d9750308879c2ddf229b85a0c4caa09212189cd999989a17b9c  concatenation
```

* The gap intervals are open at the lower and closed at the upper endpoint. In a nonempty one, a radius outside the component of zero is at least $3d/2$, whereas a radius within it is strictly less than $d/2$. Thus even at equality no cross chord is possible. The three radii in an actual double all belong to a single component of width $<d/2$, since no missing path edge can be shorter than $3d/2$. This also excludes collinear targets with the pin.
* Along the connecting arc of the equal-distance circle the radial derivative has magnitude at least $\sqrt7/4$: the cosine expression is bounded above by $1/2+(1-1/4)/3=3/4$ and below by $-1/2$. Every target-pair length therefore belongs to the pool at the joining stage, even after cutoff since it is strictly shorter than $d$. Distinct target radii fix the two endpoints up to an orthogonal map. Their nondegenerate bisector gives at most two labels at fixed pin radius, tangencies included. At any pin there is at most one pair per label, side and signature, so the charge for excess degree over **all** retained gap labels is at most four times the earlier pool.
* The count of labels at a truncated bound uses global multiplicity, so (5) holds even when the maximum ball is realized by a different point than at the next stage. The packing cover uses actual sites with closed inner balls; $t\le a_i$ bypasses the cover. Consequently the recurrence applies also at $t=0$, tied gaps and each truncation endpoint. The old additive pool plus $2q$ is at most $T_{i-1}$, and $U(b_i)+2q\le82T_{i-1}$, giving the stated potential update.
* Removing zero and its incident edge leaves every other joining count unchanged. A prefix of $\ell$ remaining insertions has at most $\ell(\ell+1)/2$ joined positive pairs including all components. This bounds the sum of the $\ell$ smallest counts from above, with equality at full length. Thus the concave log product is maximized by $1,\ldots,k-1$ as stated; the restored zero gives arithmetic mean $k^2$ for the factors, also for $k=1$. Taking the terminal cutoff and using a rare diameter gives (2). No all-orders two-rare conclusion is inferred without the population condition.

Cold `python3 -IB verify.py` reproduced the exact transcript: 46,233 path orders, 897 product extremizers, 29 sets, 1,551 recurrence steps, 21 nonrare gap labels and 468 same-side pairs. These are diagnostic only; no mathematical claim here relies on exhaustive geometric testing.

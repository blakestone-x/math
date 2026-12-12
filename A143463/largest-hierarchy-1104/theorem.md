# Largest hierarchy in a uniform labelled elitist society

This extends [batch 1103](../elitist-societies-1103/theorem.md) for [A143463](https://oeis.org/A143463/internal), the multiple hierarchies counted by Thomas Wieder (Finch's labelled elitist societies). Let K_n count hierarchies in a uniform size-n object, M_n be the largest number of labels in any one hierarchy, C=∏_(j≥2)(1−1/j!)^(−1), and h=√(Cn). Then
```
((K_n−h)/√(h/2), (h/n)M_n−log h)  →  (Z,G),
```
where Z is standard normal, G has distribution function exp(−exp(−x)), and the two are independent. The maximum concerns entire hierarchies, not their individual levels.

## Positive split of hierarchy size

As in 1103 write P(z)=∏_(j≥2)(1−z^j/j!)^(−1), U(z)=P(z)−1+z, and note that the EGF of a nonempty hierarchy is U(z)/(1−z). In this split, a hierarchy with at least one level of size two or larger has those nonsingleton levels in U; all singleton levels come last with ordinary weight factor 1/(1−z) in the EGF. A hierarchy consisting entirely of singleton levels uses one initial singleton (the z in U) and the remaining singleton levels in 1/(1−z). Thus the split is not a signed or ambiguous representation. If the k hierarchies of an object are put in a uniformly random order, labelling the component slots does not affect their sizes or the maximum.

For independent shifts D_1,…,D_k of distribution Pr(D_i=j)=[z^j]U(z)/C, let S=Σ D_i. At total size n and given k, the shift vector is tilted from this independent law by the weight
```
binom(n−S+k−1,k−1) / binom(n+k−1,k−1)
```
if S≤n, and zero otherwise. Given the shifts, the remaining n−S labels by size are distributed as a uniform weak composition X of n−S into k slots (it is the number of trailing singleton levels in each slot). Indeed ordered label placements introduce the same factor n! to each EGF coefficient; within each trailing singleton sequence the factorial denominator cancels with the ordering count. The size of hierarchy i is D_i+X_i.

For k=h+O(√h) the mean of the tilt stays bounded away from zero by the local-count proof in 1103, and the tilt is ≤1. Under the independent shift law D_i has an exponential tail and S has expectation O(k). Consequently under the tilted law, uniformly for |k−h|≤M√h with fixed M, S=O_p(k) and max D_i=O_p(log n). This uses Markov's inequality for S and a union bound for max D_i. In particular (h/n) max D_i tends to zero in probability.

## Maximum of the remaining weak composition

Fix x real, let L=floor((n/h)(log h+x)), and set N'=n−S. Restrict temporarily to S≤A k, for fixed large A. If V counts slots with X_i>L, then for fixed j≥1
```
E[(V)_j | k,S] =
  (k)_j binom(N'−j(L+1)+k−1,k−1)/binom(N'+k−1,k−1).
```
It follows by subtracting L+1 from any j specified slots. All arguments are nonnegative for large n. Take logarithms of the ratio: it is the sum of log(1−j(L+1)/(N'+i)) over i=1,…,k−1. Uniformly for S≤A k and |k−h|≤M√h, this is −j(log h+x)+o(1): replacing N'+i by n changes the sum by O(log n/√n), the quadratic log error is O(log² n/√n), and k/h=1+O(h^(−1/2)). Since (k)_j∼h^j, the factorial moment converges to exp(−jx). Inclusion-exclusion, truncated at even and odd orders and then letting the order tend to infinity, gives Pr(V=0 | k,S)→exp(−exp(−x)), uniformly on the restricted set. Let A→∞ via the uniform bound S=O_p(k); the maximum of X has this same conditional limit given k. Adding the shifts changes the scaled maximum by at most (h/n) max D_i=o_p(1); continuity of the Gumbel distribution gives the limit for M_n, still uniformly in the stated window for k.

Finally, 1103 gives a Gaussian limit and tightness for (K_n−h)/√(h/2). For each fixed pair of CDF thresholds, condition on K_n, use the uniform conditional Gumbel limit inside the central window and then let M→∞. This gives the product of the two CDFs and proves joint convergence and independence. No claim of general novelty for Gaussian or extreme-value laws is made.

Run `python3 verify.py` for independent exact checks of 244 marked maximum coefficients (direct hierarchy-size enumeration versus the positive split) and 1,092 weak-composition factorial-moment identities. These finite checks are not inputs to the limit proof.

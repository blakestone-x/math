# Eventual cyclic optimizers with a fixed number of increasing runs

**Theorem.** Fix an integer \(k\ge3\). For all sufficiently large \(n\), every permutation maximizing the number of distinct nonempty patterns among permutations of length \(n\) with at most \(k\) increasing runs is obtained as follows. Take a cyclic repetition of some ordering of \(1,\ldots,k\), truncate it to length \(n\), and interpret its \(j\)-th letter as the block containing the value \(j\). Output the values in block 1 in increasing order, then block 2, and so on. For \(k=3\), the conclusion holds for every \(n\ge72\).

The companion [three-run classification](three-run-finite.md) resolves all phases and finite exceptions at k=3. For general fixed k this reduces the optimization to at most \(k!\) explicit words. It does not assert that all cyclic orders tie, decide their best phase, or apply to permutations with unrestricted numbers of runs. The [exact two-run theorem](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Golden-permutation-patterns/two-run-optimum.md) already resolves \(k=2\), including the best phase.

## From distinct color words to pattern scores

Write an increasing-block decomposition of a host permutation as a word \(w\) on \([k]\), read in increasing **value** order. Empty host blocks may be used if there are fewer than \(k\) runs. Any subset of values gives a subword of \(w\); reading its selected ranks of color 1 in order, then color 2, and so forth recovers its standardized pattern. Let \(D(w)\) count distinct color subwords, including the empty word, and let \(S(w)\) count distinct nonempty permutation patterns. Thus \(S(w)\le D(w)-1\).

Call a subword good if it contains every color and has, for each \(1\le i<k\), an occurrence of \(i+1\) before an occurrence of \(i\). Its resulting permutation then has exactly \(k\) maximal increasing runs: the last rank in run \(i\) exceeds the first rank in run \(i+1\). Conversely the maximal runs recover the color of every rank, so distinct good subwords give distinct patterns. If \(B(w)\) counts the subwords which are not good (including the empty word), then
\[
D(w)-B(w)\ \le\ S(w)\ \le\ D(w)-1 .
\]

Denote the maximum possible \(D(w)\) on \(m\) letters at length \(n\) by \(D_m(n)\). Missing a color accounts for at most \(kD_{k-1}(n)\) subwords. For each specified pair \(i,i+1\), a subword missing the required inversion has all its \(i\)'s before all its \(i+1\)'s. In some realization by host positions there is a cut \(\ell\) with no selected \(i+1\) in the prefix and no selected \(i\) in the suffix; either set of occurrences may be empty. Thus
\[
 B(w)\le B_k(n):=kD_{k-1}(n)+(k-1)\sum_{\ell=0}^{n}D_{k-1}(\ell)D_{k-1}(n-\ell).
 \tag{1}
\]
Counting the same subword at different cuts only increases this bound.

## The first departure from cycling costs exponentially many subwords

After each letter, keep the counts of nonempty distinct subwords ending in each symbol, and sort these counts as \(x_1\le\cdots\le x_k\). Appending symbol \(i\) replaces its old count by \(1+\sum_jx_j\): every subword ending in the appended symbol can be realized with its last symbol at the new position. The replacement is larger than all previous counts. Removing a minimum \(x_1\) therefore dominates every other removal coordinatewise, and the resulting map \(G\) is monotone. Greedy updates first use every unused symbol, then always update the symbol whose last occurrence is oldest. The positive counts are strictly ordered by their last update time, so this produces precisely the cyclic words. For their maximal counts,
\[
D_k(r)=2^r \ (0\le r\le k),\qquad
D_k(r)=1+\sum_{i=1}^{k}D_k(r-i)\ (r\ge k).
\tag{2}
\]

Let \(\alpha_k\in(1,2)\) be the unique number satisfying \(\sum_{i=1}^k\alpha_k^{-i}=1\). Let \(A\) be the linear part of \(G\): delete the first coordinate, shift, and append the sum. For any unit vector \(e_i\), the total of the coordinates of \(A^r e_i\) is nondecreasing, initially one, and satisfies the homogeneous \(k\)-step recurrence. The recurrence follows by extending the initial vector one term at a time by the sum of the previous \(k\) terms. Comparing its first \(k\) totals with those of the exponential solution yields
\[
 {\bf 1}^{\mathsf T}A^r e_i\ \ge\ \alpha_k^{r-k+1}\qquad(r\ge0).
\tag{3}
\]

If a word is not a cyclic prefix, let \(j\) be its first update of a strictly nonminimum count. Its sorted vector at that step is dominated by the cyclic one; later differences are bounded below by taking the best possible continuation, namely updates of a minimum. A coordinate deficit of at least one suffices when \(j\le k\). When \(j\ge k+1\), the two smallest counts just before the departure are \(D_k(j-k-1)\) and \(D_k(j-k)\), and the first coordinate deficit is at least their difference. In (2) the positive differences \(D_k(r)-D_k(r-1)\) satisfy the homogeneous \(k\)-step recurrence for \(r\ge k+1\) and equal \(2^{r-1}\) for \(1\le r\le k\). Therefore this difference is at least \(\alpha_k^{j-k-1}\). Applying (3) to the remaining \(n-j\) updates in either case gives
\[
 D(w)\le D_k(n)-\alpha_k^{n-2k}.
 \tag{4}
\]

## Comparing the two rates

For every fixed \(m\ge2\), (2) gives \(D_m(n)\le C_m\alpha_m^n\) for a constant \(C_m\): after adding \(1/(m-1)\), the recurrence is homogeneous, and exponential comparison at the first \(m\) inputs suffices. We have \(\alpha_{k-1}<\alpha_k\) by their defining sums. Equation (1) is accordingly \(O_k((n+1)\alpha_{k-1}^n)\), which is eventually smaller than \(\alpha_k^{n-2k}\). A cyclic word has score at least \(D_k(n)-B_k(n)\). By (4) and \(S(w)\le D(w)-1\), every noncyclic word has a strictly smaller score once \(n\) is sufficiently large.

For \(k=3\), put \(\phi=\alpha_2\). Direct comparison after adding 1 in the binary recurrence gives \(D_2(n)\le 2\phi^n\). Thus \(B_3(n)\le(8n+14)\phi^n\). The rational comparisons \(\alpha_3>183/100\), \(\phi<162/100\) and \(\alpha_3<2\) show that it suffices to have
\[
 (61/54)^n>64(8n+14).
\]
This holds at \(n=89\) by integer cross multiplication and persists, since \(61/54>1+8/(8n+14)\). For \(72\le n<89\) use (1) exactly. For each possible first departure \(j\), the best nonminimum action discards the smallest entry strictly greater than the minimum, after which minimum actions maximize the remaining subword count. Hence a short integer computation gives the exact gap between \(D_3(n)\) and the best noncyclic count. At 72 the gap is 612,979,045,863,284,359 against \(B_3(72)=568,875,901,643,215,349\), and the gap exceeds (1) at each size through 88. The accompanying [checker](verify_cyclic_run_cutoff.js) replays these inequalities and audits the first-departure calculation against literal subword sets at small lengths.

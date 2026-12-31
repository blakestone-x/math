# Consecutive Lehmer nonprimitive roots and universal mixed patterns

The consecutive nonprimitive-root question (Roy, *Expositiones Mathematicae* 42 (2024), 125628, Question 5) admits a quantitative positive answer for every fixed length. A more general Fourier estimate counts any prescribed word of Lehmer/non-Lehmer statuses with arbitrary subsets of the multiplicative group at each position.

* Every fixed primitive/nonprimitive and Lehmer-status word occurs for all sufficiently large primes. A growing length of order log log p is guaranteed uniformly.
* Every square/nonsquare and Lehmer-status word of length k occurs for every prime at least [20(k+1)]^(20(k+1)). Runs of length approaching (1/2) log p/log log p are guaranteed, including all-LNPR runs.
* An odd prime has two consecutive Lehmer nonprimitive roots **if and only if p is not 3, 5, 7 or 13**. Requiring both to be squares adds just 37 and 61 to the exception list.
* Exact exceptional primes for all sixteen ordered two-letter square/Lehmer patterns are tabulated; every such word occurs at every prime greater than 353.

The [five-page paper](manuscript.pdf) uses the mixed-character bound of Lelis and Punch (arXiv:2612.32014v1, Lemma 14) and credits Roy, Misra–Roy and the earlier primitive-root results. All-k results do not assert minimal cutoffs or enumerate exact exceptions for k≥3. The stronger nonsquare nonprimitive problem has a different scope.

Two independent implementations verify the exact pair classification and two additional implementations verify the full sixteen-word table. See [verification](VERIFICATION.md).

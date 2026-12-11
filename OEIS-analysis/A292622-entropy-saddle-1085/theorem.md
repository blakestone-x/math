# One saddle formula for every approach to the A292622 transition

This refines [batch 1083](../../notes/Fathom-proof-batch-2026-12-11-1083utc.md). That batch gives the three regimes and the bounded critical window. Here the ratio of the number of colors to the integer being partitioned can approach two at any rate. The model is the canonical [A292622](https://oeis.org/A292622) array, and the Rademacher no-ones estimate and prior works are credited in batch 1083. No new claim is made about the previously accepted A292507 logarithmic conjecture.

Let q(m) count partitions of m without ones. Write B = pi sqrt(2/3), C = B/(8 sqrt(3)), so q(m) ~ C m^(-3/2) exp(B sqrt(m)). Put A(n,k) = sum over 0 ≤ m ≤ n of binomial(k,n−m) q(m).

**Theorem.** Fix any integer sequence k=k(n) such that k/n → 2. Put H(p) = −p log p − (1−p) log(1−p), with continuous endpoint values. The function F(x) = B sqrt(x) + k H((n−x)/k) on [0,n] has a unique interior maximizer x*, determined by

    B/(2 sqrt(x*)) + log((n−x*)/(k−n+x*)) = 0.

Set sigma^(-2) = B/(4 x*^(3/2)) + 1/(n−x*) + 1/(k−n+x*). Then

    A(n,k) ~ C x*^(-3/2) exp(F(x*)) sigma sqrt(k/((n−x*)(k−n+x*))).

In a uniform partition counted by A(n,k), the mass M of parts larger than one satisfies (M−x*)/sigma → standard normal in distribution and in all fixed moments.

## Proof

For large n, k>n. On (0,n), F' is strictly decreasing from positive infinity to negative infinity, and −F''(x*) = sigma^(-2). We have x*→infinity: if x* were bounded along a subsequence, the logarithm in the equation would tend to zero while the square-root term stays positive and bounded away from zero. We also have x*=o(n): if x*≥epsilon n along a subsequence the logarithm is bounded above by a negative constant while the square-root term tends to zero. Hence sigma→infinity and sigma=O(min(x*^(3/4),sqrt(n))).

Set L=x*^(1/24). On |x−x*|≤sigma L, we have x/x*→1 uniformly and the third derivative is O(x*^(-5/2)+n^(-2)). Thus Taylor's formula gives F(x) = F(x*)−(x−x*)²/(2 sigma²)+o(1) uniformly on the band. The error is O(L³(x*^(-1/4)+n^(-1/2))). Stirling's formula and the q equivalent apply uniformly there, with prefactor

    C x*^(-3/2) sqrt(k/(2 pi (n−x*)(k−n+x*))) (1+o(1))

multiplying exp(F(x)) at integer x. The Gaussian lattice sum is sqrt(2 pi) sigma (1+o(1)), irrespective of the fractional part of x*.

To bound tails when x* grows arbitrarily slowly, note that throughout the band the negative second derivatives are comparable to sigma^(-2). At each band endpoint the exponent has therefore lost at least cL², and the outward slope has magnitude at least cL/sigma. Global concavity extends these tangent bounds outward. On 0≤x≤n/4, the binomial prefactor is O(n^(-1/2)) by uniform Stirling; use q(x)≤C_0 exp(B sqrt(x)), including at 0 and 1. The geometric sums outside the band in this interval are bounded by

    O(n^(-1/2) exp(F(x*)) exp(−cL²) sigma/L).

Here L/sigma→0 since the inverse variance formula gives sigma at least a constant times min(x*^(3/4),sqrt(n)). This tail is negligible against the main term because x*^(3/2) exp(−cL²)/L→0. On x>n/4 use the entropy upper bound for the binomial and F''≤−c'/n; the exponent loses order n, which dominates the polynomial factors and the number of terms. The first tail bound still tends to zero after any fixed power of |x−x*|/sigma is inserted, by the same geometric sum at a polynomial cost in L. In the second tail that weight is at most polynomial in n. The truncated and polynomially weighted central sums therefore prove the distribution and moment assertions.

## Mesoscopic centers

If delta=k−2n≫n^(2/3) and delta=o(n), then the saddle equation implies x* ~ (Bn/(2 delta))². Indeed the logarithm is −(delta+2x*)/n to relative error o(1). If x* were at least a fixed positive multiple of delta along a subsequence, the equation would imply delta=O(n/sqrt(delta)), a contradiction. Therefore x*=o(delta), proving the formula.

If mu=n−k/2≫n^(2/3) and mu=o(n), then x*>mu and x*−mu ~ Bk/(8 sqrt(mu)). With Delta=x*−mu the logarithm is log((k/2−Delta)/(k/2+Delta)) ~ −4 Delta/k. The equation gives Delta ~ Bk/(8 sqrt(x*)); since x*≥mu, Delta/mu=O(n/mu^(3/2))=o(1). These simpler expressions describe the center, not a replacement for the exact saddle exponent in the count equivalent.

At k=2n, the entropy differs from its quadratic expansion by o(1) near the n^(2/3) saddle, and the expression agrees with batch 1083. Run python3 verify.py for exact small counting checks and numerical diagnostics above, at and below the transition. The diagnostics are not a proof of the limit.

# Which positive bounded-gap triples survive? The full parameter family in Cloitre’s Conjecture 2

This companion uses only the distribution lemma (1) of the [one-gap manuscript](README.md) and the paper normalization F(n)=(n+b sin n)log n/2, A(n)=2 floor F(n)+1. Write s=2b sin(1/2). For fixed positive integers d₁,d₂, let H_{d₁,d₂}(T) count n≤T with consecutive gaps A(n+1)−A(n)=2d₁ and A(n+2)−A(n+1)=2d₂.

**Theorem.** H is bounded except for the single parameter-pattern combination s=sec(1/2) and d₁=d₂=1. At that combination
  H_{1,1}(T) ~ cot(1/2)^3 T/[6π(log T)^2].
No fixed pattern of three or more positive consecutive gaps can occur infinitely often at any b>0. Together with the one-gap theorem this classifies *all* the positive offset patterns in the paper's Conjecture 2; its previously published refutation at the critical point is properly credited, not reproposed as new.

**Necessity.** On an infinite sequence of any given bounded gap pair, the real one-step increments must stay bounded (floors shift differences by <1). Thus compactness gives a common zero of 1+s cos θ and 1+s cos(θ+1), with θ=n+1/2 mod 2π. Since cos θ=cos(θ+1), θ+1/2 is an integral multiple of π; negativity of cos θ selects θ₀=π−1/2 modulo 2π, and s=sec(1/2). Three successive cosines cannot all equal this value: of the first two phases exactly θ₀ can start such a pair, and θ₀+1 is not θ₀ modulo 2π. This rules out any fixed positive pattern on four or more points.

Set δ=θ−θ₀ locally and t=log n. The zero of either first-order gap coefficient is simple since sin(1/2) is nonzero. Boundedness of the two gaps therefore forces δ=O(1/t). At resonance the two-step real increment, by the same trigonometric addition and logarithm expansion as in the one-gap proof, is
  D=F(n+2)−F(n)=1+t(1−cos δ)+O(1/n)=1+O(1/t).
Hence its floored difference is at most 2 for large n. Two positive integer floor increments thus must both be 1. Necessity did not presume monotonicity of the sequence at this supercritical parameter.

**Sufficiency and frequency.** Put d=F(n+1)−F(n); the frozen first and cumulative increments on an angular cell, at fixed t, are
  d(δ,t)=1/2+(t/2)[1+sec(1/2) cos(π−1/2+δ)],
  D(δ,t)=1+t(1−cos δ).
For a uniform initial fractional phase, the joint acceptance measure for a 1,1 floor-gap pair is
  W(d,D)=length([0,1) ∩ [1−d,2−d) ∩ [2−D,3−D)).
In the previous L^4 temporal-by-L^4 angular mesh proof, the exact test involves three floors rather than two; the union of their three O(L^-3) boundary neighborhoods still costs O(X L^-3) altogether, and W is Lipschitz (the symmetric difference of translates of a unit interval is at most twice the displacement). Therefore (2) holds with the angular mean of W in place of I_m, still with error o(X/L²).

Where W>0 one has bounded d,D (thus bounded d and D−d) and |δ|≤K/t for some fixed K: the compactness and simple-root bounds above apply equally to the frozen coefficients, for otherwise a contradicting sequence t→∞ would exist. Set v=tδ. Uniformly on this bounded rescaled support,
  d=1/2−(tan(1/2)/2)v+O(1/t),
  D=1+v²/(2t)+O(1/t³).
The third interval intersected with [0,1) has length D−1 for large t, is next to 1, and t(D−1)→v²/2. For a fixed v with |v|<cot(1/2), the limiting d lies strictly between 0 and 1, so the second interval contains all of this small piece. For |v|>cot(1/2) the second interval eventually misses it. The two boundary points do not affect the integral. The rescaled integrand tW is uniformly bounded on fixed compact support. Changing variables and applying dominated convergence therefore gives
  t² (1/2π)∫ W dθ → (1/2π)∫_{−cot(1/2)}^{cot(1/2)} (v²/2)dv = cot(1/2)^3/(6π).
The dyadic summation for the index count is unchanged (discard n≤T/(log T)^3). The nonzero limit proves infinitude of resonant triples with physical gaps (2,2). Their offsets relative to A(n) are (2,4), i.e. b₁=1, b₂=2 in the source paper's notation.

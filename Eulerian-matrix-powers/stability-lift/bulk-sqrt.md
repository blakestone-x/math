# Eulerian weighted square: a square-root exceptional-set bound

Let `A(n,k)` count permutations of `n` with `k−1` descents, `E_n(x)=Σ_k A(n,k)x^k`, and
$$
 P_{n,\lambda}(x)=\sum_{k=1}^n A(n,k)\lambda^{n-k}E_k(x).
$$
Thus λ=1 is the ordinary Eulerian matrix square. Fix any compact interval I contained in (0,∞). **Uniformly for λ in I, all but O_I(√n) zeros of P_{n,λ} are simple and negative.** The number of such zeros with −log(−x) in a real interval J equals
$$
 n\int_J\frac{du}{u^2+\pi^2}+O_I(n/\log n)
$$
uniformly over all J. This improves the prior [weighted bulk estimate](weighted-asymptotics.md), but does not prove that every zero is real.

The new ingredient is a direct estimate of remote poles relative to the nearest pole, rather than bounding them against an absolute amplitude envelope. On the negative-u side only the factorial Eulerian roots near a narrow resonance can amplify a remote pole. A tilted discrete Gaussian bounds how many such roots can occur.

## A uniform variance bound near the negative-side saddle

Write
$$
 \mathcal H_n(T)=\sum_{j=0}^{n-1} b_jT^j,\qquad
 b_j=(n-j)!A(n,j+1).
$$
As in the [square-rate proof](../square-rate.tex), all roots of ℋ_n are real negative. For T>0 let η(T)=Tℋ_n'(T)/ℋ_n(T), the mean index under weights b_jT^j, and let V(T) be the variance. We prove that for some absolute sufficiently small d₀>0, if
$$
 T=o(1),\qquad L=\log(n/T)\le d_0\sqrt n,
$$
with the o(1) uniform over the parameter family considered, then
$$
 \eta(T)=O(n/L),\qquad V(T)\le\frac{3n}{2L^2}
$$
for large n. In particular L≥log n in this assertion.

Consider the comparison weights w_j=(n−j)!(j+1)^n T^j. On real x∈[0,n/2] their continued log ratio is
$$
 \ell(x)=n\log(1+1/(x+1))-L+\log(n/(n-x)),
 \qquad
 \ell'(x)=-\frac{n}{(x+1)(x+2)}+\frac1{n-x}.
$$
It is strictly decreasing there for large n, and it has a unique zero r∼n/L, as follows by testing x=(1±ε)n/L for each fixed ε>0. At this zero, expanding the logarithm gives n/(r+1)=L+O(L²/n+1/L). Set σ=√n/L, m=r+1/2 and j₀=floor(r). On each fixed window |j−m|≤Bσ, the derivative is −(1+o(1))/σ², uniformly. Summing the log ratios thus gives
$$
 \log(w_j/w_{j_0})
 =-\frac{(j-m)^2-(j_0-m)^2}{2\sigma^2}+o(1).
$$
This uses Σ_{h=j₀}^{j−1}(h−r)=[(j−m)²−(j₀−m)²]/2, with the reversed sum when j<j₀. The approximation is uniform even when σ is bounded below by a sufficiently large constant rather than tending to infinity: r/σ∼√n, and on a fixed rescaled window the sum of absolute linear terms is O_B(1).

For tail control, on |x−r|≤r/2 the derivative ℓ'(x) is between negative constant multiples of 1/σ². Therefore w_j/w_{j₀}≤C exp(−c((j−m)/σ)^2) when |j−m|≤r/2−2. Beyond this window up to n/2 the ratio is exp(−Ω(n)) by monotonicity of ℓ and the boundary estimate (r/σ)^2∼n. For j>n/2, the factorial bound
$$
 \frac{(n-j)!}{(n-j_0)!}\le e^n n^{-(j-j_0)}
$$
and (j+1)/(j₀+1)≤C L give log(w_j/w_{j₀})≤n+n log(C L)−(j−j₀)L=−Ω(nL). The factorial inequality follows from log(n!/n^n)≥−n and bounding a partial sum of log(1−h/n) below by the full sum.

The Eulerian run injection gives b_jT^j≤w_j everywhere. On the fixed rescaled window, the explicit Eulerian formula gives
$$
 \left|\frac{A(n,j+1)}{(j+1)^n}-1\right|
 \le (1+e^{-n/(j+1)})^{n+1}-1=o(1).
$$
Indeed n/(j+1)=L+O_B(1) there, so the quantity (n+1)e^{-n/(j+1)} is O_B(T)=o(1). Thus the same local Gaussian approximation and tail envelope apply to the actual tilted weights.

To see the numerical constant 3/2, divide the normalizing sum and the centered second-moment sum (with ((j−m)/σ)^2) by σ and by w_{j₀} exp((j₀−m)^2/(2σ²)). Ignoring the tails beyond Bσ costs arbitrarily little by the uniform Gaussian envelope; the far exp(−Ω(n)) range is negligible even after weighting by the square distance. On the fixed window the sums tend uniformly to those for the corresponding shifted lattice Gaussian. The Riemann-sum errors for the full line functions e^{-x²/2} and x²e^{-x²/2} are O(1/σ), uniformly in the shift, by their finite total variation. Their integrals are equal. Choose B large and then d₀ small so that σ≥1/d₀ makes the ratio of the two sums at most 3/2 for all sufficiently large n. This bounds the centered second moment about m and hence V(T); the same bound gives η(T)=m+O(σ)=O(n/L).

## Remote pole comparison on both sides of the origin

Put x=−e^{-u}, s=1+e^{-u}, y=(2ν+1)π, and denote the y-pole term, omitting the common positive factor s^{n+1}, by
$$
 U_y=\frac{\mathcal H_n(\lambda(u+iy)/s)}{(u+iy)^{n+1}}.
$$
The Eulerian partial-fraction identity gives P_{n,λ}(−e^{-u})/s^{n+1}=Σ_y U_y. Write the roots of ℋ_n as −α_i, with α_i>0, and β_i=sα_i/λ. For u=−v≤0 put D=y²−π² and R=(v²+π²)/(v²+y²). Then exactly
$$
 |U_y/U_\pi|=R\prod_i h_i,\qquad
 h_i^2=R\left(1+\frac{D}{(\beta_i-v)^2+\pi^2}\right).
$$
This is valid at every remote pole |y|≥3π. The analogous formula for u≥0 replaces (β_i−v)^2 by (β_i+u)^2 and v² by u².

**Negative u.** Consider log log n≤v≤a√n for a sufficiently small positive constant. Take T=λv/(1+e^v), so T=o(1), L≥v and L≤2a√n for large n uniformly in λ∈I. Choose a≤d₀/2 for the variance bound above. Then ρ_i=T/(T+α_i)=v/(v+β_i), η=Σρ_i and V=Σρ_i(1−ρ_i), by the factorization of ℋ_n. In particular:

* All but O(η)=o(n) of the β_i satisfy β_i≥20v. For these, rewriting the ratio as
  [
  h_i^2=1-\frac{D}{v^2+y^2}\left(1-\frac{v^2+\pi^2}{(\beta_i-v)^2+\pi^2}\right)
  ]
  gives log h_i≤−0.495 D/(v²+y²), since the bracket is at least 0.99 for v≥π. Every β_i≥2v gives h_i≤1, so intermediate large values can be ignored.
* For β_i≤v/2 there are O(η) factors. When |y|≤v each log gain is at most 2D/v², and for |y|>v it is at most log 2, by (β_i−v)^2+π²≥(v²+π²)/4.
* For v/2<β_i<2v each variance contribution is at least 2/9; hence there are at most (27/4)n/L² such resonant factors. When |y|≤v, each log gain is at most log(|y|/π)≤D/(4π²), since |y|≥3π. Together the gain is at most 27nD/(16π²v²)<0.172nD/v². For |y|>v, each h_i≤√(v²+π²)/π, so the combined log gain is O((n/L²)log(v+2))=o(n).

For |y|≤v, the first set contributes loss at least 0.24nD/v² for large n; the other gains therefore leave log-product at most −c nD/v². For |y|>v the first set gives −Ω(n), and the gains are o(n). Thus
$$
 |U_y/U_\pi|\le
 \begin{cases}
 R e^{-c_1 n(y^2-\pi^2)/v^2}, & |y|\le v,\\
 R e^{-c_2 n}, & |y|>v.
 \end{cases}
$$
On 0≤v≤log log n, the already established [weighted square two-pole estimate](weighted-asymptotics.md) gives remote error strictly smaller than the nearest pole by comparing its error and amplitude on this much smaller window.

**Nonnegative u.** Every factor h_i is now ≤1. For at least n−O(n/log n) indices one has β_i≥√(u²+π²), because the published factorial tilt bound at T=λ√(u²+π²)/s=O_I(√n) bounds the count of roots α_i≤T by O(n/log n). Such a factor gives log h_i≤−c D/(u²+y²). In fact the relevant bracket is 1−(u²+π²)/((u+β_i)^2+π²)≥a fixed positive constant (the numerator difference contains β_i²). This proves the same near and far estimates, with denominator u² in the near bound when |y|≤u.

The near sums over y=(2ν+1)π, |y|≥3π, are O(Σ_{j≥1}e^{−c n j²/u²}) and can be made smaller than 1/2 throughout |u|≤a√n by reducing a. The far sums are O((|u|+1)e^{−c n}). Therefore on this entire window the total magnitude of remote terms is strictly smaller than |U_π|. In particular the sign at an integral-multiple crossing of the nearest-pair phase is the corresponding alternating sign.

## Counting and the two different error scales

The nearest-pair phase is
$$
 \Theta(u)=-(n+1)\arg(u+i\pi)
    +\arg\mathcal H_n\big(\lambda(u+i\pi)/(1+e^{-u})\big),
$$
with the final argument the sum over its linear factors. It is strictly increasing by the existing square phase calculation in which each negative root is replaced by its positive rescaling α_i/λ. Its upper endpoint u=a√n has argument contribution at most (n−1)arg(u+iπ)=O(√n). At its lower endpoint u=−a√n the contribution is O(η(λ|u+iπ|/s))=O(√n), since this tilt differs by a factor at most two from T=λ|u|/s and ρ_i(2T)≤2ρ_i(T). Thus the total increase across the central window is πn−O_I(√n). Consecutive integral multiples of π give alternating signs, hence n−O_I(√n) distinct sign-changing negative roots. At most O_I(√n) of these can have multiplicity above one by the degree bound, proving the first statement.

For an arbitrary subinterval of the window the tilt bound gives argument contribution O_I(n/log n) uniformly: the sum of individual arguments is bounded by a constant times Σρ_i, with T=λ|u+iπ|/s=O_I(√n). Integrating the derivative of −arg(u+iπ) then gives a lower interval count with error O_I(n/log n), including an O(1) loss at the interval endpoints, the O(√n) excess-multiplicity correction and the O(√n) Cauchy mass outside the window. The at most two complementary intervals give the matching upper bound. The distinction is intentional: the total exceptional-root number is O_I(√n), while this proof allows an interior phase displacement of order n/log n in uniform interval counts.

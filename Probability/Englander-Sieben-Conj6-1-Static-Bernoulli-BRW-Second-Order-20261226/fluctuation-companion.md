# Quenched survival-probability fluctuations and the critical dimension four

## Companion theorem

Use the fixed static iid Bernoulli branching scenery and notation of the companion second-order annealed survival manuscript (Engländer–Sieben Conjecture 6.1), titled *Exact second-order annealed survival in static Bernoulli branching scenery*. In particular, 0<p<1 is the branching-site density, c=2/p, v=p(1−p), and η=ξ−p. Let u_n(x) be the reproduction-then-move quenched survival probability, and v_n(x)=P u_n(x) the move-then-reproduce convention (not to confuse v_n with the fixed constant v). The annealed mean of both is b_n. The following distribution statements concern randomness of the static environment, not sampling the branching process itself.

For every fixed starting site x, in dimensions d=1,2,3,
```text
 n^{1+d/4}(u_n(x)-b_n) → N(0,V_d),qquad
 V_d={v c^4\over4}\left({d\over 2\pi}\right)^{d/2}
       \int_0^1\int_0^1(s+t)^{-d/2}\,ds\,dt.
```
In dimension four,
```text
 [n²/√(log n)] (u_n(x)−b_n) ⇒ N(0,v c^4/π²).
```
These same statements hold for v_n(x). The limiting variances are strictly positive, and the variances of the normalized variables converge to the displayed constants.

In every d≥5 there is instead convergence in L² over the static scenery:
```text
 n² (u_n(x)−b_n) → −(c²/2) Σ_{j≥0} (P^j η)(x) in L².
```
The analogous limit for the original move-then-reproduce convention v_n starts its sum at j=1. The limiting series converge in L², have finite moments of every positive integral order, and are non-Gaussian for every 0<p<1. This is a dimension-four transition for the random quenched survival *probability*, distinct from the quenched Yaglom theorem about the conditional population distribution.

## 1. A sharper sensitivity-norm conclusion from the existing proof

The companion manuscript defines
```text
 L_n(x,y)={c^2\over2n^2}\sum_{j=0}^{n-1}p_j(x,y),
 \qquad\Delta_n^y(x)=u_n^{(y,0)}(x)-u_n^{(y,1)}(x).
```
Its Equations (8)–(9) give the exact sensitivity Duhamel formula with nonnegative walk-kernel terms, (18) bounds the error of each macroscopic source term k≥θ n by ρ n^{-2} p_(n−1−k)(x,y) plus a uniform exponentially small L² error, and (16)–(17) give the earlier source term estimates. Thus the argument for (11) can be sharpened by summing the nonnegative deterministic kernel bounds *pointwise in y*, then taking the ℓ²_y norm, rather than applying Minkowski in that norm separately for every time k.

Define G_n(z)=sum_(j=0)^(n−1)p_j(z), and R_d(n)=n^{-2}||G_n||_(ℓ²). We claim
```text
 \Bigl(\sum_y\|\Delta_n^y(x)-L_n(x,y)\|_2^2\Bigr)^{1/2}
          =o(R_d(n)).                                            (A)
```
Here the L² norm inside the sum is over scenery.

Detailed comparison: for macroscopic k≥θ n, take Minkowski in the scenery norm for each fixed y, use (18), and sum the nonnegative p_m pointwise. This gives error bounded above pointwise by ρ n^{-2}G_n(y−x) plus the sum of exponentially small failures. Taking ℓ²_y gives ≤ρ R_d(n)+exponentially small error because both the kernels and sensitivities vanish outside the O_d(n^d) reachable sites. The previous early-time estimate (Section 3.2) remains: for n^δ≤k<θ n, its joint norm is at most C θ^(1−η_0)n^(-1-d/4), and for k<n^δ it is o(n^(-1-d/4)), with δ=1/8, η_0=1/4 and fixed domination constants independent of θ,ρ. Below we show R_d(n) has order n^(-1-d/4) for d≤3, n^-2 sqrt(log n) for d=4, and n^-2 for d≥5. Thus the earliest and intermediate terms stay negligible for d≥4 (and have a vanishing θ-factor for d≤3). Let θ,ρ→0 after n→∞ as in the companion proof. This gives (A).

Efron–Stein applied exactly as in (19), with the stronger (A) in place of (11), now gives
```text
 \left\|u_n(x)-b_n+
      {c^2\over2n^2}\sum_y G_n(y-x)\eta_y\right\|_2=o(R_d(n)). (B)
```
For v_n=P u_n, averaging (B) over the finitely many neighbours of x gives the same statement with G_n replaced by G'_n=sum_(j=1)^n p_j. These estimates do not require a new survival or scenery lemma; they use the exact earlier pointwise term bounds.

## 2. Heat kernel norm asymptotics across dimensions

By symmetry and convolution,
```text
 ||G_n||_2^2=\sum_{j,k=0}^{n-1}p_{j+k}(0).
```
For nearest-neighbour simple walk on Z^d, p_m(0)=0 for odd m and
```text
 p_m(0)\sim 2 (d/(2\pi m))^{d/2}\quad\hbox{along even }m\to\infty.
```
This follows from the standard local central limit theorem (covariance I/d and period two), or directly by Fourier expansion of the transition characteristic function at its two points of modulus one, with quadratic term ||θ||²/(2d). To detail the latter, split the Fourier integral into small disjoint neighbourhoods of 0 and (π,...,π) on the torus, plus the complement with exponential decay, rescale θ by 1/√m, and use bounded Gaussian domination from the quadratic expansion; the two neighbourhood contributions are identical for even m and have opposite sign for odd m. The single neighbourhood integral is (d/(2πm))^(d/2).

Put a_d=(d/(2π))^(d/2). If d=1,2,3 then parity-weighted Riemann sums give
```text
 ||G_n||_2^2\sim a_d n^{2-d/2}\int_0^1\int_0^1(s+t)^{-d/2}\,ds\,dt.  (C)
```
The integral is finite for d<4: near the origin the area of strips at sum t is O(t dt) and integrand t^{-d/2}. To justify truncation in the discrete double sum, the number of pairs at j+k=m is at most m+1; using the heat kernel bound from the companion proof, the contribution for m≤εn is O((εn)^(2-d/2)), uniformly after n is large. On the complementary region the even-parity half of pairs yields the factor one rather than two, by Riemann sums on the two same-parity sublattices. This proves (C), and the same proof holds for G'_n.

For d=4 the multiplicity of a sum m≤n−1 is m+1; for n≤m≤2n−2 it is 2n−1−m. The latter region contributes O(1) using p_m(0)≤C(m+1)^−2. The former gives
```text
 \sum_{m=0}^{n-1}(m+1)p_m(0)\sim a_4\log n=(4/\pi^2)\log n,
```
because only even m contribute and their asymptotic factor two cancels parity density. This also holds if the j,k indices range from 1 through n. In d≥5,
```text
 \sum_{j,k\ge0}p_{j+k}(0) =\sum_{m\ge0}(m+1)p_m(0)<\infty
```
by (2). Consequently G_n converges in ℓ² to G=∑_(j≥0)p_j, by the same double-sum formula bounding the tail norm. The function G is nonnegative and G(0)≥1. G'_n similarly converges in ℓ² to G'=∑_(j≥1)p_j, nonnegative and nonzero (for example p_1(e)>0 at a nearest neighbour e). These three calculations give all the R_d orders used in (A).

## 3. Central limits and non-Gaussian limiting variables

For d≤4, normalize the independent sum in (B) by its natural scale: the variance of ∑ G_n(y−x)η_y equals v||G_n||². The maximal absolute coefficient divided by its ℓ² norm tends to zero, since from the heat kernel bound
```text
 \max_z G_n(z)\le C\sum_{j<n}(j+1)^{-d/2}
 =\begin{cases}O(\sqrt n)&d=1,\\O(\log n)&d=2,\\O(1)&d\ge3,\end{cases}
```
whereas the ℓ² norms diverge respectively as n^(1-d/4) for d≤3 and sqrt(log n) for d=4. The individual centered scenery variables η_y are independent and bounded. Thus the Lindeberg condition holds for the triangular array after normalizing by its standard deviation: for any fixed tolerance every summand is eventually smaller than that tolerance in absolute value. Lindeberg–Feller gives the centered normal limit and the variance computed above yields the stated scaling constants. The L² error in (B) is smaller than the scaling by (A), so both convergence in law and convergence of variances transfer. The identical maximal-weight argument applies to G'_n; its ℓ² asymptotic is the same.

In d≥5, ℓ² convergence G_n→G implies that ∑ G_n(y−x)η_y converges in L² to ∑ G(y−x)η_y, by independence and variance v. Then (B) with R_d(n)=O(n^-2) proves the announced L² conclusion, and likewise with G'. These series have uniformly sub-Gaussian tails in their finite truncations by Hoeffding since the sum of squared deterministic coefficients is finite. In particular they converge in every finite L^r (uniform higher moments plus L² convergence), so cumulants through order four pass to the limit. For p≠1/2 the third cumulant of η is v(1−2p)≠0; its weighted sum has third cumulant equal to v(1−2p) times ∑ one-signed weights cubed, which is nonzero because G or G' is nonnegative and not identically zero, and the overall multiplier −c²/2 is nonzero. The sum of cubes converges by ℓ² and boundedness. At p=1/2 the third cumulant vanishes but the fourth cumulant of η is 1/16−3/16=−1/8. Its weighted sum has strictly negative fourth cumulant, since the sum of fourth powers is finite and positive. A centered Gaussian has both cumulants zero. Hence neither limiting variable is Gaussian for any 0<p<1.

The exact mean expansions in the companion manuscript imply that, for d≤4, centering may equivalently be by c/n in the fluctuation limit only where the bias divided by the fluctuation scale tends to zero. This holds in d=1,2,3 (respective mean correction n^-3/2, n^-2 log² n, n^-2 log n), but in d=4 the d≥3 logarithmic mean term generally exceeds the n^-2 sqrt(log n) fluctuations. Therefore the d=4 statement above uses the exact annealed mean b_n, and likewise d≥5. We do not claim a rate for replacing that mean by just its first two terms.

## Source and status

This companion is a mathematical corollary and sharp refinement of the same one-site sensitivity proof for Engländer–Sieben, arXiv:1003.4950v1 Conjecture 6.1, and its Chen–Gu–Zhao, arXiv:2608.13084v1 Equation (1.5) restatement. The two papers concern static Bernoulli critical branching and quenched/annealed survival; the latter's Theorem 1.4 is a conditional population-size Yaglom limit, not a limit for environmental fluctuations of the quenched survival probability. Conventional public searches for quenched survival fluctuations, critical branching static scenery and these authors yielded those prior sources and unrelated traps/random-walk or time-indexed environments, not an exact matching distribution theorem; priority is provisional. No distinct named conjecture count is asserted. The central limit theorem and heat-kernel arguments are classical and fully acknowledged. This companion theorem and its complete proof have passed two separate internal mathematical audits. They are not machine-formalized or externally peer-reviewed; no first-priority assertion is made. The results depend on the companion main theorem, to which the equation and section references above refer.

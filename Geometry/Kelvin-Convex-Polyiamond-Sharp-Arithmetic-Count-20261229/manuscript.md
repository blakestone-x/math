---
title: "Sharp arithmetic order of convex-polyiamond shape counts"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "Let c(k) count geometrically convex polyiamond shapes of area k, up to congruence. We prove that c(k) is comparable, uniformly in k, to k times the divisor sum of the real character modulo four divided by the divisor. This yields sharp lower and upper scales k/sqrt(log log k) and k sqrt(log log k), attained along explicit prime-product subsequences. The proof combines a minimum-width orientation argument with uniform mean estimates for complete quadratic-congruence counts."
---

# Result and exact scope

Let c(k) be the number of congruence classes of geometrically convex triangular-lattice polyiamonds of exactly k elementary triangular cells (OEIS A096004), as in Roldán [1]. Define χ=χ₄, the real character modulo four, which vanishes on even numbers and takes values 1 and −1 on residues 1 and 3.

**Theorem.** With absolute implied constants, uniformly as k tends to infinity,

$$
c(k)\asymp k F(k),\quad F(k)=\sum_{d\mid k}\frac{\chi(d)}{d}.
$$

Equivalently F(k) is the product, over odd prime powers p^v exactly dividing k, of Σ_(j=0)^v χ(p)^j/p^j. The sharp extremal orders are

$$
\frac{k}{\sqrt{\log\log k}}\ll c(k)\ll k\sqrt{\log\log k}.
$$

In the plain-text formulas below, << and >> denote bounds up to constant factors; subscripts specify their dependence. Both extremes are attained up to absolute constants along explicit unbounded subsequences. In particular liminf c(k)/k=0 and limsup c(k)/k=∞. No fixed positive uniform lower multiple of k is possible. The result is a sharp comparison, not an exact leading asymptotic or a claim about perfect partitions.

Roldán's December 2026 paper [1] raises the growth of c(k) and cites a proposed square-root lower bound by Tian. He [2] subsequently proves that square-root lower bound using split-width congruences and exact finite checks. The corner-cut geometry and exact enumeration algorithms of Trump [3] are direct precedents. The odd-modulus local congruence formula is also classical: Tóth [4], Corollary 4.3, equation (20), gives the equivalent Ramanujan-sum formula. Our contribution is the two-sided geometry reduction and a modulus-sum estimate uniform in the target area, leading to the precise order and sharp arithmetic extremes. A second source search found no matching sharp comparison; priority remains provisional. The author's companion repository now documents prior positive answers to the separate sublinear-defect and perfect-hexagon questions; we make no new claim about those questions.

# Geometry: complete residue counts

The classical corner-cut parameterization in [1,3] describes a convex shape by s,t≥1, 0≤a,d≤min(s,t), with side tuple (a,s−a,t−d,d,s−d,t−a). Its area is k=2st−a²−d². The dihedral group of order twelve on cyclic side tuples accounts for congruence. This includes positive-area shapes with zero-length sides. Set R_s(b) equal to the number of ordered pairs (x,y) modulo s solving x²+y²=b modulo s, including R_1=1.

For the lower bound, let X=floor(sqrt(k/2)). For any odd s in [X/2,X], take all R_s(−k) pairs (a,d) initially in [0,s−1]². If k+a²+d² is odd, replace a with s−a. This preserves the equation modulo s and toggles parity, giving representatives in [0,s]². Each resulting pair has at most two preimages. Then t=(k+a²+d²)/(2s) is an integer at least k/(2s)≥s. It produces a valid tuple of area k. Distinct quadruples yield distinct oriented tuples, and each congruence class has at most twelve orientations. Thus

$$
c(k)\ge\frac{1}{24}\sum_{X/2\le s\le X,\ s\ \mathrm{odd}} R_s(-k).
$$

For the upper bound, the adjacent sums of side lengths cycle through s,u,t, where u=s+t−a−d. Orient a shape so s is a smallest such width. Then s≤t and a+d≤t. If t≥2s, the area is at least 2st−2s²≥2s². For s≤t≤2s, maximizing a²+d² in the square [0,s]² with a+d≤t gives at most s²+(t−s)²: the convex objective at fixed sum is maximized at an endpoint, and the maximum increases with the sum. Hence k≥s²+(t−s)(3s−t)≥s². Every orbit therefore has a representative s≤sqrt(k). For each s, a,d in [0,s] have at most four representative pairs per residue pair, and t is forced. Dropping the other restrictions only increases this bound. We obtain

$$
c(k)\le4\sum_{s\le\sqrt{k}}R_s(-k).
$$

# Exact residue arithmetic

For fixed k, the Chinese remainder theorem gives multiplicativity of R_s(−k), hence of f(s)=R_s(−k)/s. Let p be odd, v=v_p(k), e≥1.

For p≡1 mod4, lift a square root of −1 to p^e and use the invertible substitution x±iy to transform the equation into a product congruence. When e≤v, the first factor equal to zero contributes p^e possibilities; each valuation j=0,…,e−1 contributes (p−1)p^(e−1). Thus f(p^e)=1+e(1−1/p). When e>v only j=0,…,v are possible, each with the same contribution; f(p^e)=(v+1)(1−1/p).

For p≡3 mod4 the valuation of a nonzero sum of squares is twice the minimum valuation of its coordinates, because −1 is nonsquare modulo p. For e≤v the count of pairs divisible by p^ceil(e/2) gives f(p^e)=1 for e even and 1/p for e odd. For e>v with v odd there are no solutions. If v=2h is even, divide the variables by p^h. For a unit right-hand side modulo p, the number of solutions is p+1: the quadratic character sum reduces to counting (x−y)(x+y)=b with b nonzero, giving p−1. Every reduced solution has a nonzero coordinate; each lift by a power of p has p choices. Accounting for the p^h free lifts of each original divided variable gives f(p^e)=1+1/p.

Let g=μ*f denote Möbius convolution on odd integers, so f=1*g. Its local coefficients are
g(p^e)=χ(p)^e(1−1/p) for 1≤e≤v; g(p^(v+1))=−χ(p)^(v+1)/p; zero for larger e. This also follows directly from Tóth's classical identity R_s(−k)/s=Σ_(d|s) χ(d)c_d(k)/d for odd s, where c_d is the Ramanujan sum. The above derivation makes the local cases explicit.

The local mean factors telescope to

$$
\sum_{e\ge0}\frac{g(p^e)}{p^e}=(1-\chi(p)/p^2)\sum_{j=0}^{v}\frac{\chi(p)^j}{p^j}.
$$

Therefore C(k)=Σ_(d odd)g(d)/d=C₀ F(k), with C₀=Π_(p odd)(1−χ(p)/p²) a fixed strictly positive convergent product.

# Uniform odd-modulus mean

Fix 0<θ<1. At p not dividing k the local absolute sum for exponent θ is 1+p^(−1−θ), whose product converges. At p dividing k it is at most a constant D_θ independent of p and v, by comparison to the geometric series with ratio 3^(−θ). Thus for every ε>0,

$$
\sum_{d\ \mathrm{odd}}\frac{|g(d)|}{d^\theta}\ll_{\theta,\epsilon} k^\epsilon .
$$

Indeed D_θ^ω(k) << _(θ,ε) k^ε by separating finitely many small primes from primes with D_θ≤p^ε. Splitting at Y gives Σ_(d≤Y)|g(d)| << k^ε Y^θ and Σ_(d>Y)|g(d)|/d << k^ε Y^(θ−1). This justifies absolute convergence of the mean factors.

Summing f=1*g over odd integers s≤Y counts Y/(2d)+O(1) odd multiples of any odd d. Hence, uniformly in Y≥1 and positive integer k,

$$
A(Y):=\sum_{s\le Y,\ s\ \mathrm{odd}}f(s)
=\frac{Y}{2} C(k)+O_{\theta,\epsilon}(k^\epsilon Y^\theta).
$$

Every F_p lies between 1−1/p and (1−1/p)^(-1), hence k^(−ε) << _ε C(k) << _ε k^ε by the same elementary divisor estimate. At Y on the scale sqrt(k), take θ=1/2 and ε<1/8. The error divided by YC(k) is O(k^(2ε−1/4))=o(1) uniformly. Subtract at Y=X and Y=X/2, discarding the endpoint if necessary. Nonnegativity yields Σ_(X/2≤s≤X, odd) f(s) >> X C(k), and multiplying each summand by s≥X/2 gives the lower residue sum  >> k F(k). The geometry inequality proves the lower bound.

# The factor at two and the full upper bound

For all integers b and e≥0, R_(2^e)(b)≤4·2^e. Check e≤2 directly. For e≥3, if b=0 mod4 both coordinates must be even. Dividing them by two reduces the problem to e−2 and yields the exact recurrence R_(2^e)(b)=4 R_(2^(e−2))(b/4), with the factor four from independent free lifts. Otherwise at least one coordinate is odd. Any odd unit has at most four square roots modulo 2^e: divide by a known root; for z²=1, exactly one of z−1,z+1 has valuation one and the other is divisible by 2^(e−1). If b odd, exactly one coordinate is odd, and fixing the even coordinate gives at most four choices, with two orientations. If b=2 mod4 both are odd, likewise at most four per first choice. If b=3 mod4 none exist. This proves the bound by induction.

For any Y≥1, Σ_(r≤Y, r odd) R_r(−k)≤Y A(Y) << Y² C(k)+k^ε Y^(1+θ). Decompose s=2^e r with r odd and use CRT:

$$
\sum_{s\le X} R_s(-k)\ll X^2 C(k)\sum_{e\ge0}2^{-e}
+k^\epsilon X^{1+\theta}\sum_{e\ge0}2^{-e\theta}.
$$

Both geometric series converge. At X=sqrt(k), the error is absorbed by the main term as before. The geometry upper bound gives c(k) << k F(k), completing the uniform comparison.

# Sharp arithmetic extremes

A split-prime factor of F is between 1 and (1−1/p)^(-1), and an inert-prime factor is between 1−1/p and 1. Mertens' theorem in the two reduced residue classes modulo four [5] gives the product of (1−1/p) for primes in either class up to Y comparable to (log Y)^(-1/2). Take Y=log k; larger prime divisors contribute a bounded factor because their reciprocal sum is at most ω(k)/log k≤1/log 2. This proves the two universal extremal bounds.

For the squarefree prime product k_−(Y) of primes p≤Y congruent to 3 modulo four, F(k_−)=Π(1−1/p) comparable to 1/sqrt(log Y). For k_+(Y), the product of primes p≤Y congruent to 1 modulo four, F(k_+)=Π(1+1/p) comparable to sqrt(log Y), by convergence of Π(1−1/p²). The prime number theorem in arithmetic progressions gives log k_±(Y)~Y/2, so log log k_±~log Y. Both extremal scales are sharp. Powers of two have F=1, yielding c(k) comparable to k along that subsequence. More general comparable-linear subsequences are governed by F, not solely by a lower bound on the odd prime divisors.

# Verification and boundaries

The reproducible verifier checks 2,968 exact prime-power residues, 140 exact integer local mean identities, and 5,678 valid oriented tuples for every area k≤120. Independent referees separately verified 4,176 and 7,731 prime-power cases, and 5,678 and 39,328 geometric tuples, respectively; the larger geometry run explicitly covered 19,509 zero-side degeneracies and 4,610 orbits. All discrepancies were zero. They reconstructed the minimum-width proof and checked uniform convolution errors and both extremal subsequences. The exact arithmetic supplement does not replace the analytic proof. No leading constant, packing theorem, Lean compilation, or external referee acceptance is asserted.

# References

[1] É. Roldán, The Sophie Taeuber-Arp Problem: Partitioning Hexagons into Non-Congruent Convex Polyiamonds, arXiv:2612.12915v1, §§2,10. https://arxiv.org/abs/2612.12915

[2] Zixuan He, A square-root lower bound for convex polyiamonds of each area, WRS-P007627-v1, 12 December 2026. https://worldresearchstate.com/research/papers/WRS-P007627/v/1/

[3] W. Trump, convex polyiamond exact counting and corner-cut enumeration (19 August 2025), §§1,3.6–3.7. https://oeis.org/A387209/a387209.pdf

[4] L. Tóth, Counting solutions of quadratic congruences in several variables revisited, Journal of Integer Sequences 17 (2014), Article 14.11.6, Corollary 4.3. https://arxiv.org/abs/1404.4214

[5] K. S. Williams, Mertens' theorem for arithmetic progressions, Journal of Number Theory 6 (1974), 353–359. DOI:10.1016/0022-314X(74)90032-8.

# Exact asymptotics for labelled elitist societies (A143463)

Let a(n)=[A143463](https://oeis.org/A143463/internal), the number of unordered sets of labelled hierarchies whose levels within each hierarchy have nonincreasing cardinalities. Include a(0)=1 for the empty set of hierarchies. Set
```
C = ∏_{k≥2} (1−1/k!)^(−1),
D = Σ_{k≥2} k/(k!−1).
```
Then
```
a(n) ~ n! · C^(1/4)/(2√π) · n^(−3/4) · exp(2√(Cn) + C/2 − CD − 1).
```
For a uniformly chosen object of size n let K_n be the number of hierarchies. Then
```
(K_n − √(Cn)) / ((Cn)^(1/4)/√2)  →  Normal(0,1)
```
in distribution, with a local estimate below and the same first-order mean and variance scales: E K_n ∼√(Cn), Var K_n∼√(Cn)/2.

[Thomas Wieder's canonical OEIS record](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A143/A143463.seq) gives the exact counting model and exponential transform; [Finch, Mathematical Constants II, §1.43, pp. 269–270](https://lib.ysu.am/disciplines_bk/a26cc243b486396564e9da09e1b2e843.pdf#page=282) explicitly asks for asymptotics for Q_n, his name for the same counts. The known single-hierarchy asymptotic A005651 and the Euler-product perturbation A082531 are distinct. No literature-exhaustiveness or priority claim is made.

## Generating function and saddle

Write P(z)=∏_{k≥2}(1−z^k/k!)^(−1), analytic and nonzero on a disk of radius strictly between 1 and √2. In fact for R<√2 the modulus of every z^k/k! for k≥2 is below one, and the log series converges uniformly on |z|≤R by factorial decay. The contribution from levels of size one is 1/(1−z); for each k≥2 the ordered list of levels of size k contributes 1/(1−z^k/k!). Because the different k-lists occur in fixed decreasing order, a hierarchy has EGF P(z)/(1−z)−1 (remove the empty list). Marking each hierarchy by t in the unordered set of nonempty hierarchies gives
```
Q(z,t) = exp(t (P(z)/(1−z)−1)).
```
At z=1, P(1)=C and P′(1)=CD by the uniformly convergent logarithmic derivative. Thus P(z)/(1−z)−1=C/(1−z)+B(z), where B is analytic on the larger disk and B(1)=−CD−1.

For real t in [1/2,2], put a=tC, δ=√(a/n), r=1−δ, and θ=s n^(−3/4). On a Cauchy circle |z|=r the coefficient is r^(−n) exp(a/δ) times an angular integral with integrand
```
exp(a(1/(1−r e^(iθ))−1/δ) − i nθ + t B(r e^(iθ))).
```
For bounded s, Taylor expansion in θ gives linear phase i(a r/δ²−n)θ=−i nδ θ=o(1) and quadratic term −a r(1+r) θ²/(2δ³)→−s²/√a, uniformly in t. The next error is O(a|θ|³/δ⁴), uniform on a fixed bounded s-range. For all |θ|≤π the real loss from the first parenthesis is exactly
```
− a r (1+r)(1−cos θ) / [δ(δ²+2r(1−cos θ))].
```
On |θ|≤δ it is ≤−c n^(3/2)θ² for a fixed c>0 (n sufficiently large, t in the indicated compact interval), and on δ≤|θ|≤π it is ≤−c√n. The factor exp(t B) is uniformly bounded. These estimates justify the Gaussian integral and uniform o(1) error by splitting the scaled integral at any fixed bound and then sending it to infinity. The angular integral including 1/(2π) is asymptotic to n^(−3/4) a^(1/4)/(2√π) exp(tB(1)). Finally,
```
−n log r+a/δ = 2√(an)+a/2+O(n^(−1/2)),
```
uniformly in t. Taking t=1 proves the assertion for a(n).

## Distribution of the number of hierarchies

The coefficient ratio at t and 1 is the probability generating function of K_n. The uniform estimate just proved gives
```
log E[t^(K_n)] =
  2√(Cn)(√t−1)+(1/4)log t+(t−1)(C/2−CD−1)+o(1).
```
Substitute t=exp(s/σ_n) with σ_n=(Cn)^(1/4)/√2, where s is any fixed real number. Subtracting s√(Cn)/σ_n leaves s²/2+o(1) by Taylor expansion. The moment generating functions of the standardized counts therefore converge to exp(s²/2) on a neighborhood of zero, proving the Gaussian limit. Bounds at fixed positive and negative s on the standardized mgf give uniform integrability of the first two moments, proving the stated moment scales (indeed the mean differs from √(Cn) by o(σ_n)).

## Uniform local counts

Put h=√(Cn), α=(P′(1)+1)/C, and let a(n,k) count the objects with exactly k hierarchies. Uniformly when k/h stays in a fixed compact subinterval of (0,∞),
```
a(n,k)/n! ~ exp(2k(1+log(h/k)) + (1/2−α)k²/n)/(2πn).
```
In particular, uniformly for |k−h|≤M√h with fixed M, division by the total coefficient gives
```
Pr(K_n=k) ~ exp(−(k−h)²/h)/√(π h).
```

For the local count, set U(z)=P(z)−1+z. All its coefficients are nonnegative, U(1)=C, and U/C is the probability generating function of an integer-valued random variable with mean α and a finite exponential moment. For the sum S_k of k independent copies of this variable,
```
[z^n] (P(z)/(1−z)−1)^k/k!
   = (C^k/k!) E[binom(n−S_k+k−1,k−1) 1_(S_k≤n)].
```
Divide the expectation by the binomial coefficient with S_k=0. The ratio inside is in [0,1]. On S_k≤A k with fixed A, its logarithm is the sum of log(1−S_k/(n+j)) over 1≤j≤k−1. The result is −(k−1)S_k/n+O(n^(−1/2)) uniformly on that event for k/h in the stated range. Since S_k/k→α in probability uniformly as k tends to infinity, this expected ratio is exp(−α k²/n)+o(1); the relative error tends to zero, since k²/n is bounded. The same product expansion gives the unshifted binomial coefficient n^(k−1) exp(k²/(2n)+o(1))/(k−1)!. Stirling's formula gives the claimed local estimate. Expanding its exponent at k=h gives 2h−(k−h)²/h+o(1) on the stated central windows and the constant in the ratio simplifies as asserted.

## Independent finite replay

Run `python3 audit.py`: independent labelled recurrence and rational power-series computations agree on 46 clique counts, 2,070 marked coefficients, and all 20 canonical displayed OEIS terms. These checks are not inputs to the asymptotic proof.

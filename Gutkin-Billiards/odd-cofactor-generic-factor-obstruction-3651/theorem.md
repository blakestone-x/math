# Almost every odd fixed-cofactor exponent excludes low-leading and low-degree factors

Fix an odd integer k≥1 and an odd prime p coprime to k with p>k+1. For the primitive reduced Gutkin polynomial Q_n at n=k p^a≥5, write δ=log_p(k+1) in (0,1). Fix 0<κ<1−δ. The number of exponents a≤X at which Q_n has a proper nonconstant integer factor of positive leading coefficient L≤a^κ is
```
O_{k,p,κ}(X^(κ+δ) (log(2X))^δ).
```
Here and throughout, factors are primitive. In particular, outside this sublinear exceptional set, every proper rational factor has degree at least (κ/(2 log p))·n log a/a for all sufficiently large a. As a near-critical version, for every ε>0, the number of exponents a≤X with such a factor of leading coefficient
```
L ≤ a^(1−δ)/(log(2a))^(δ+ε)
```
is O_{k,p,ε}(X/(log(2X))^ε). Neither statement excludes all factorizations; a putative factorization can have only higher leads/degrees. This applies to every odd prime at k=1.

## Exact degree digits and height window

The [odd endpoint evaluation, 3626](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md) excludes every monic nonconstant rational factor. Thus only L≥2 needs consideration. The [height window of 3637](https://github.com/blakestone-x/math/blob/dfcdf9af70043d6637dff36578114b1a7c5fc726/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md) gives, for a factor F of degree d,
```
R_n ≤ F(1)(n/2)^d/L^n ≤ 1,
R_n=(1−1/n²)(1−1/n)^(−n)/3>1/3.
```
Every proper F and its complementary factor have positive integral endpoint values at 1, since all their roots on the unit circle are nonreal ([BFLT](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf), Lemmas 20–21). Thus 1≤F(1)≤Q_n(1)=n(n²−1)/24 < n³. Consequently, uniformly over all such factors and a sufficiently large,
```
d/n = f_L(a)+O(1/n),     f_L(y) = log L / log(k p^y/2).
```
Indeed, d log(n/2)=n log L−log F(1)+log ρ where ρ is the displayed ratio, and the endpoint loss is at most 3 log n+log 3. For the version with L>a^κ this directly gives d≥(κ/(2 log p))·n log a/a for sufficiently large a, because log(k p^a/2)=a log p+O_k(1) and the O(1) degree loss is negligible.

The exact local degree packets of [3620, Theorem 1](https://github.com/blakestone-x/math/blob/a74ae57ea80a16fad47cba1f8215044d64e0a1ab/Gutkin-Billiards/ramified-factor-degrees-3620/theorem.md) give
```
d=e_0+∑_(i=2)^a c_i(p−1)p^(i−1),  0≤c_i≤k integer,  0≤e_0≤kp−3.
```
To see the range, the first identity packet is p−3 (zero for p=3); the first nonidentity packets have degrees p times their Frobenius orbit lengths, total p(k−1). Every higher level has degree (p−1)p^(i−1) times orbit length, including the length-one identity packet, with total multiplier k. A rational factor is a union of local irreducibles, hence its digits are nonnegative and fall in the given intervals; no converse selection claim is needed.

## Dyadic digit net

Work on a∈[B,2B] with B large, and restrict L to either displayed leading-coefficient range. There is a constant depending on fixed parameters such that all such leads are O(B^κ) in the first case and O(B^(1−δ)/(log B)^(δ+ε)) in the second. In either case log L=O(log B), hence d/n=O(log B/B). Set r=a+1−i. In d/n, the packet term with index r is [c_i(p−1)/k] p^(−r). Since no term is negative, each nonzero digit is individually O(log B/B), forcing
```
r ≥ log_p(B/log B)−O_{k,p,κ,ε}(1).
```
Truncate all digits after r_1=ceil(2 log_p B). The omitted tail is at most p^(−r_1)≤B^(−2) by the geometric series; the base term e_0/(kp^a) and the height error are exponentially small. The retained digit length is at most log_p B+log_p log B+O(1). Allowing every digit in {0,…,k}, this yields only O((B log B)^δ) real centers to within O(B^(−2)) of which f_L(a) must lie. All the centers are independent of a and L; coefficients are indexed by r in a single common interval, with zero padding when a level does not occur.

For each fixed integer L≥2, the function f_L(y) is decreasing for y∈[B,2B], with
```
|f_L'(y)| = (log L)(log p) / [log(k p^y/2)]² ≥ c_{k,p} B^(−2).
```
Each center therefore accounts for at most O(1) integer exponents for a fixed lead. Multiplying by the number of leads yields O(B^(κ+δ)(log B)^δ) in the first case and O(B/(log B)^ε) in the second. Dyadic summation to X gives the stated bounds: in the latter case the upper half of logarithmic scales has logs comparable to log X, and all smaller scales contribute O(√X) up to a constant.

The conservative count ignores lead divisibility, endpoint congruences, and the requirement of reciprocal grouping; discarding these restrictions cannot invalidate the exclusion. The underlying BFLT density-one theorem concerns all numerical indices up to N and does not imply results for factors of a fixed exponential sequence. This is a low-factor exclusion even within most exponents, not a density-one irreducibility theorem or a historical-priority claim.

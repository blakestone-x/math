# Eulerian weighted square: a positive-side sign ladder and growing high-edge groups

Use the notation and compact positive weight interval I of [the square-root bulk result](bulk-sqrt.md). This note gives two additional bridges from bulk to edge behavior. Neither asserts full real-rootedness.

1. On the small-root side there is one contiguous alternating-sign ladder from x near −1 to the last exponential edge. Quantitatively there are at least M−1 distinct sign-changing roots in (−1,0), where M=floor(−Θ(0)/π) and Θ is the exact nearest-pair phase from the bulk proof. In particular M=(n+1)/2−O_I(n/log n).
2. The two-root high-edge groups of [the weighted asymptotics](weighted-asymptotics.md) extend to every group index s≤c_I√(n/log n), not just fixed s. Both roots in each such group are simple negative, at their exact descending modulus ranks.

## A pole-phase sign ladder all the way to the small edge

Let u>0, s=1+e^{-u}, write the negative roots of ℋ_n as −α_i and put β_i=sα_i/λ. Define
$$
 T=\lambda u/s,\qquad
 K(u)=\frac{n+1-\eta(T)}{u},\qquad \eta(T)=T\mathcal H_n'(T)/\mathcal H_n(T).
$$
The function T(u) is strictly increasing; η increases by its positive variance derivative, and n+1−η(T) is positive. Thus K is strictly decreasing from infinity to zero. In particular the unique solution of K(u)=j for a positive integer j has u≤n+1.

Fix a>0. We claim that at every K(u)=j with a√n≤u≤n+1 the sign of P_{n,λ}(−e^{-u}) is exactly (−1)^j for large n, uniformly in λ∈I. First, η(T)≤(1−c)n for T≤Cn with some c>0 depending only on C≥1. Indeed the tilted weights in index k=n−j' are A(n,k)k!T^{n−k} (here j' is the factorial-weight index, not the phase integer). By symmetry and the sum n! one may pick k₀≥n/2 with A(n,k₀)≥n!/n. For k≤δ n, the ratio to its weight is at most
$$
 \frac{n k^n}{n!}\frac{k!}{k_0!}(Cn)^{k_0-k}
 \le n(e^2 C\delta)^n,
$$
using A(n,k)≤k^n, n!≥(n/e)^n, and k!/k₀!≤e^n n^{-(k₀−k)}. The low k probability is exponentially small when δ is sufficiently small. Thus E[k]≥δ n/2, and n−η=E[k]. Since η=Σ_i u/(u+β_i), it follows that a fixed positive fraction of the β_i are at least a fixed positive multiple of u for this range. Here T≤λ_+(n+1) as required.

Normalize a pole of ordinate y=(2ν+1)π by the hypothetical value at ordinate zero:
$$
 R_y=(1+iy/u)^{-(n+1)}\prod_i(1+iy/(u+\beta_i)).
$$
Using the preceding fraction of β_i, its modulus satisfies
$$
 (1+y^2/u^2)^{-(n+1)/2}\le |R_y|
 \le (1+y^2/u^2)^{-1}\exp(-c_0 n\min(y^2/u^2,1)).
$$
In the upper bound each large β_i gives a fixed fractional gain in the modulus ratio against (1+iy/u), and every other factor has ratio at most one. With σ=u/√n the total weight on |y|≤B₀σ is at least c_a(1+σ) for a fixed sufficiently large B₀, by the lower bound and the number of odd multiples of π in the range. The upper bound implies
$$
 \sum_{|y|>B\sigma}|R_y|
 \le C(1+\sigma)e^{-c_1 B^2} + C(1+u)e^{-c_1 n}
 \quad(B\ge B_0):
$$
up to |y|=u use a Gaussian sum on the lattice, and beyond u sum the harmonic prefactor. Choose B so this is less than one quarter of the central weight. For |y|≤Bσ the phase of R_y differs from −K(u)y by at most O(n|y/u|³)=O_B(n^{-1/2}), via |arctan z−z|≤|z|³/3 for real z. At K(u)=j, all the phases −jy are congruent to −πj modulo 2π. Hence the near terms have real parts of common sign (−1)^j after an error tending to zero, and the tail cannot change the sign. The normalization to ordinate zero was real positive. This proves the claim.

Now use the positive-side nearest-pair theorem from [the bulk proof](bulk-sqrt.md) on [0,b√n] and the integer-K claim on [a√n,n+1], with a=b/2. In their overlap,
$$
 \Theta(u)=-\pi K(u)+O(n/u^3)=-\pi K(u)+O(n^{-1/2})
$$
by the same arctangent expansion. Also K(a√n)−K(b√n)=Ω(√n), since η=O(n/log n) there and the numerator in K is decreasing. Choose an integer J strictly between those endpoint K-values, with room at least one, and take u_*=K^{-1}(J). The largest available phase-integer index at the start is M=floor(−Θ(0)/π); for each j from M down to J+1 the phase reaches −πj at a point between 0 and u_*, and the signs are (−1)^j. This includes u=0 only if its phase is exactly that multiple, which is still a nonzero evaluation. For j from J down to 1 use the integer-K points, starting with u_*. Their signs are again (−1)^j. The resulting M ordered points thus give M−1 distinct sign-changing negative roots with u>0. This proves the stated chain. It does not rule out additional roots or higher odd multiplicities inside a ladder interval.

## High edge groups uniformly to c√(n/log n)

For s≥0 put a=s+1, b=s+2, q=a/b and m=2s. Let
$$
 L_{s,\lambda}(w)=1+(q^s+\lambda/a)w+q\,q^s(\lambda/a)w^2
$$
have roots −t₁,−t₂, ordered by magnitude. We show that for s≤c_I√(n/log n) the roots of descending modulus ranks 2s+1 and 2s+2 are −q^{-n}/(t_i+o(1)) for i=1,2, with absolute o(1) in the normalized root location uniform over s and λ∈I.

Write the reversed coefficients of P_{n,λ} as
$$
 B_{n,j}=\sum_{i=0}^j \lambda^i A(n,n-i)A(n-i,n-j).
$$
Put $M_j=\max_i(i+1)(j-i+1)$. The balanced terms i closest to j/2 give constants C_j(λ) multiplying M_j^n, namely
$$
 C_{2r}=\lambda^r/(r+1)^r,\qquad
 C_{2r+1}=\lambda^r/(r+2)^r+\lambda^{r+1}/(r+1)^{r+1}.
$$
Uniformly for j≤4a and s≤c_I√(n/log n) we have
$$
 B_{n,j}=C_j M_j^n(1+O(n^{-6})).
$$
Here is a direct relative error estimate. Write B=(j+2)/2, v=i−j/2, and let v₀=0 or 1/2 according to parity. The pure exponential ratio to a balanced term is at most exp(−n(v²−v₀²)/B²). For |v|≤B/2 the logarithmic derivative of the weight λ^i/(j−i+1)^i in v is O_I(log(j+2)), so against the closest balanced choice its weight gain is at most exp(C_I (|v|−v₀)log(j+2)). On this range the exponential suppression dominates it by any prescribed inverse power of n if c_I is sufficiently small. For |v|>B/2 the pure loss is exp(−Ω(n)); all weight gains there have logarithm O_I(j log(j+2))=o(n). The injection A(N,k)≤k^N bounds all nonbalanced terms, and the explicit Eulerian coefficient formula gives relative error O(n e^{−Ω(√(n log n))}) in each balanced term because their run counts are O(√(n/log n)). These bounds prove the stated uniform estimate.

Consider the reversed polynomial at z=q^n w, normalized by C_m(M_m q^m)^n w^m. On every annulus r₀≤|w|≤C_I a, for a fixed small positive r₀, the normalized function equals L_{s,λ}(w)+o(1), uniformly in the stated group range. The group terms j=m,m+1,m+2 give L, with coefficient errors small enough even for |w| of order a. For j≤4a outside the group, each step away from that group decreases M_j q^j by a factor at most exp(−1/b²), from the balanced products M_{2r}=(r+1)^2 and M_{2r+1}=(r+1)(r+2). Indeed the nearest pre-group backward factor is 1−1/a² and nearest post-group forward factor 1−1/b². The adjacent ratios of the C_j are bounded above by a fixed constant and below by a positive constant divided by j+2, directly from the two formulas. The factors C_j/C_m and w^{j-m} thus cost at most polynomially in n per step, while the n-th power of exp(−1/b²) dominates by the chosen small c_I. Their sum is o(1).

For j≥4a use B_{n,j}≤(j+1)max(1,λ)^j M_j^n and
$$
 \frac{M_{4a}q^{4a}}{M_mq^m}
   =(2+1/a)^2q^{2a+2}\le0.85 .
$$
For a=1 the ratio is 9/16; for a≥2 use q^{2a+2}≤e^{-2}. The successive ratios for later j are at most 2a/(2a+1). At the starting index all extra normalization and argument factors cost exp(O_I(a log(a+2)))=exp(o(n)); thereafter the ratio from the powered exponential beats O_I(a) per step. Thus the far tail is exponentially small as well.

Finally t₁ is bounded below by a positive constant, t₂=O_I(a), and both |L'(-t_i)| are bounded below uniformly. For large a, q^s is bounded away from zero and λ/a tends to zero, so the discriminant has a uniform positive lower bound; for bounded a it follows by compactness and the formula (q^s−λ/a)^2+4(1−q)q^s λ/a. The two roots likewise stay uniformly apart. Rouché's theorem in fixed sufficiently small discs about their locations, and on circles inside t₁ and beyond t₂, using the uniform annular approximation, gives exactly one real simple root in each disc and exactly m and m+2 reversed roots at the two enclosing radii. Taking the discs arbitrarily small gives the uniform o(1) locations and the exact stated modulus ranks after reversal.

The remaining gap is on the large-root side: the nearest-pair proof reaches u=−c√n, whereas this growing high-edge range reaches inward to negative u of order √(n log n). Closing that intermediate band (and proving full simplicity, rather than a bounded exceptional set) is not claimed.

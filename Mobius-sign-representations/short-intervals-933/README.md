# Balanced additive representations with prescribed ordinary Möbius signs

## Scope and provenance

[Ilya Gutkovskiy’s A285796](https://oeis.org/A285796) counts ordered representations of n with both ordinary Möbius signs +1, including μ(1)=1; [A285797](https://oeis.org/A285797) uses both signs −1. Their respective conjectures demand positivity at *every* n>82 and n>57. The following unconditionally treats almost every binary target in **each** power-short interval of target sums and **every** central target with three or more almost-equal summands. Neither binary threshold follows.

Prior work: [Tian–Yang, §4](https://arxiv.org/html/2611.10499v1#S4) explicitly treats the ordinary ternary-valued μ in the **binary long-interval** problem, besides their different all-integer theorem for the unitary function (−1)^ω. Their ordinary binary squarefree main term, mixed term, and residual correlation are prior results. The recent Left to Solve reductions [#136652](https://github.com/lefttosolve2/open-math-agents/pull/136652) and [#133885](https://github.com/lefttosolve2/open-math-agents/pull/133885) isolate finite/range or parity cases. We do not present classical Fourier cancellation, the binary long-interval decomposition or the OEIS conjectures as new. The result below is a localized all-arity application; no claim of a first result in the literature is made.

## Short-interval theorem

Fix an integer k≥2, 5/8<θ<1 and positive constants c,C. Let X,H be positive integers, X large, cX^θ≤H≤CX^θ, I=(X,X+H]∩ℤ. For a sign vector ε∈{−1,1}^k let R_ε(n;I) count ordered k-tuples x_i∈I of sum n with μ(x_i)=ε_i; repeated values are allowed. Put r=n−kX and
  V_k(r,H)=[1/(k−1)!] Σ_{j=0}^k (−1)^j binom(k,j)(r−jH)_+^(k−1),
  S_k(n)=∏_p [(p²−1)^k+(−1)^k(p²·1_{p²|n}−1)]/p^(2k).
For 0≤r≤kH one has uniformly in n and all the signs:

1. **k≥3, pointwise:** for each B>0,
   R_ε(n;I) = 2^(−k) V_k(r,H) S_k(n) + O_{k,θ,c,C,B}(H^(k−1)/(log X)^B).
2. **k=2, almost every target in each block:** for any A,B>0 there are O_{θ,c,C,A,B}(H/(log X)^A) exceptional integers n in [2X,2X+2H]. Outside this *single* exceptional set the preceding estimate holds for all four signs simultaneously. It applies to both parities and along every fixed arithmetic progression (at most the same number of exceptions, not an exceptional congruence class).
3. **k=2, exact location of the obstruction:** for every n in that range, writing
   C_I(n)=Σ_{x∈I, n−x∈I} μ(x)μ(n−x),
   we have 4R_(s,t)(n;I)=V_2(r,H)S_2(n)+st C_I(n)+O_B(H/(log X)^B). The error constants also depend on θ,c,C. An everywhere cancellation estimate for C_I(n) on central targets is not proved, nor is cancellation required for all n by the original positivity conjectures.

S_k(n) is uniformly bounded below by a positive constant for fixed k. Each local factor is positive since q=p²≥4 and (q−1)^k>q−1. For large primes the deviation from 1 is O_k(p^(−2)), so the product of the minima is positive. V_k is the (k−1)-dimensional coordinate volume of the cube slice, using x_1,...,x_{k−1} as free coordinates (no Euclidean surface-measure factor). It is ≫_{k,δ}H^(k−1) when δH≤r≤(k−δ)H for fixed 0<δ<k/2. Hence the estimates imply positivity for all indicated interior targets, without a parity exception.

For example, for every sufficiently large n and every prescribed triple of signs, take H=floor((n/3)^θ) and X=floor(n/3−H/2). The count of almost equal representations with all three summands in I is [3 S_3(n)/32] H² + O_B(H²/log^B n): r=3H/2+O(1) and V_3(3H/2,H)=3H²/4. In particular all summands can be within n^(5/8+η) of n/3 for any fixed η>0 by choosing 5/8<θ<min(5/8+η,1). This is a ternary conclusion, not a proof that n itself is a sum of two numbers of the required signs.

## 1. Squarefree tuples without signs

Write w=μ². We show, for each fixed k, uniformly on all targets, that the number W_k of tuples in I of sum n with all coordinates squarefree is V_k(r,H)S_k(n)+O(H^(k−1)X^(−δ_k)) for some δ_k>0 (constants may depend on θ,c,C).

Take η=1/(100k), Z=floor(X^η), and truncate w(u)=Σ_{d²|u}μ(d) to d≤Z. Its error is at most Σ_{d>Z,d²|u}1, and both the original and truncated functions are bounded by τ(u)≪_ν X^ν for each fixed ν>0. On I the sum of these tail bounds is at most Σ_{Z<d≤sqrt(2X)}(H/d²+1)≪H/Z+sqrt X (H≤X for large X). Telescope the k-factor product. For one fixed bad coordinate, the remaining k−1 coordinates with fixed total have at most H^(k−2) possibilities. Thus the relative error after dividing by H^(k−1) is O_{ν,k}(X^((k−1)ν)(Z^−1+sqrt X/H)), a power saving for sufficiently small ν, say ν=η/(4k).

Expand the truncated product. For d_i≤Z let M=lcm(d_1²,...,d_k²)≤Z^(2k). Write ρ_n(d) for the proportion of the M^(k−1) residue tuples of sum n modulo M satisfying all d_i²|x_i. Within one such tuple choose b_i∈{1,...,M} representing x_i−X; write x_i−X=b_i+M y_i. Then y_i≥0, y_i≤floor((H−b_i)/M), and Σ y_i=(r−Σ b_i)/M is integral. The standard bounded-composition inclusion-exclusion formula gives V_k(r,H)/M^(k−1)+O_k((1+H/M)^(k−2)) tuples in this residue class. Indeed each term in stars-and-bars has integer argument (r−jH)/M+O_k(1), and replacing the count by ((r−jH)/M)_+^(k−1)/(k−1)! costs the stated error, including boundary cases. Here M≤H. Summing over residues and truncated d gives W_k=V_k Σ_{d_i≤Z}(∏μ(d_i))ρ_n(d)+O_k(H^(k−2) Z^(3k)) plus the previous error.

CRT makes the infinite density sum multiplicative. At p with q=p², specifying j<k coordinates vanish modulo q costs q^(−j), whereas specifying all k costs 1_{q|n}q^(1−k). Inclusion-exclusion gives exactly the displayed factor S_k. Absolute convergence and uniform completion error O_k(Z^(−1/2)) hold: weight the absolute sum by d_i^(1/2) for any chosen i. At p its local factor is 1+O_k(p^(−3/2)), since each nonempty subset of specified coordinates costs at most 1/p², also for the term specifying all coordinates when k=2. Markov's inequality and a union over coordinates bound all missing tuples. This proves the estimate for W_k.

## 2. Signed terms on all short intervals

We use [Matomäki–Shao–Tao–Teräväinen, *Higher uniformity of arithmetic functions in short intervals I: All intervals*](https://arxiv.org/abs/2204.03754), specialized to f=μ and the circle nilsequence e(αu), e(t)=exp(2πit). Its stated uniformity in the polynomial sequence includes arbitrary α, with fixed circle and fixed Lipschitz function. For each D>0,
  sup_{α∈ℝ} |Σ_{u∈I} μ(u)e(αu)| ≪_{D,θ,c,C} H/log^D X.
Indeed choose a fixed margin smaller than both θ−5/8 and 1−θ to meet the cited theorem's lower and upper length hypotheses. The same bound, on the absolute H scale, holds for every subinterval J⊆I: for length ≤H/log^D X use the trivial estimate; for longer J use the same theorem with a slightly smaller fixed margin. No assertion down to the endpoint θ=5/8 is made.

The sign indicator on I is (w+εμ)/2. Fourier inversion on ℝ/ℤ gives fixed-sum convolution counts. The Fourier transforms of both w1_I and μ1_I have L² norm at most sqrt H by Parseval and supremum at most H. For a k≥3 expansion term containing μ, take the strong supremum bound above on that factor, use Cauchy–Schwarz on any two others and the trivial supremum on k−3 others. The coefficient is O_B(H^(k−1)/log^B X) for every n. The term with no μ was evaluated in §1. This proves part 1.

For k=2 a single-μ term E=Σ w(n−u)μ(u) with both coordinates in I is O_B(H/log^B X) uniformly. Truncate the square divisor of n−u at Y=(log X)^(B+2). The tail is O(H/Y+sqrt X). For a fixed d≤Y, average additive characters modulo d² to impose u≡n mod d² within J=I∩(n−I). The short-interval estimate bounds this sum by O_D(H/log^D X) independently of d. Adding at most Y terms with D>2B+3 proves the bound. The other single-μ term is identical by reversing the ordered pair, proving part 3.

Finally, C_I is the convolution of μ1_I with itself, so Parseval bounds Σ_n |C_I(n)|² by the squared strong supremum bound times H, namely O_D(H³/log^(2D) X). With 2D≥A+2B, at most O_{A,B}(H/log^A X) targets have |C_I(n)|>H/log^B X. Together with part 3 this gives part 2. The constants in these theorems are not numerical thresholds, and the bounds do not exclude a single exceptional binary target however large.

## 3. A narrower unconditional range for all central k≥3 sign patterns

The source [MSTT Corollary 1.3(i)](https://doi.org/10.1017/fmp.2023.28) specializes directly to linear phases; its equation (1.14) credits Zhan’s Theorem 5 for this exact arbitrary-log-saving case. Corollary 1.3(iii) also yields a fixed saving with threshold 3/5. For the linear phase actually used here, the stronger explicit [Matomäki–Teräväinen, Theorem 1.5](https://arxiv.org/abs/1911.09076) states, uniformly in α, the bound O(H/(log X)^(1/3−ε)) when H≥X^θ for any fixed θ>3/5. We use that literal quantitative theorem; their Remark 5.2 discusses further improvements but is not needed.

Consequently for each fixed 3/5<θ<1 and 0<b<1/3, the pointwise k≥3 formula remains valid with error O(H^(k−1)/(log X)^b). The truncation proof of §1 still gives a power saving since H/sqrt X grows at least as a fixed power exceeding X^(1/10−o(1)). The same two-L²/one-supremum argument proves the assertion with the new input. In the centered ternary consequence, this improves the distance n^(5/8+η) to n^(3/5+η) for every η>0, with O(H²/log^b n) error in the count. This smaller exponent is not claimed with arbitrary log savings.

For completeness, in this narrower range take any a,b>0 with a+2b<2/3. Then in every such block all four binary sign counts equal their displayed main terms with error O(H/log^b X), except on O(H/log^a X) target sums in total. To see this apply Parseval separately to each convolution term with at least one μ: take that Fourier transform in supremum and the other in L², so the squared coefficient sum is O(H³/log^(2d) X) for any d<1/3. Choose 2d>a+2b and apply Chebyshev and a finite union. This last argument neither asserts nor needs an all-target estimate for the two-variable signed correlation at 3/5.

The accompanying exact finite replay checks the local Euler-factor normalization, CRT products, bounded-composition convention, centered ternary volume, and four elementary binary-sign expansions. The asymptotic estimates come from the written proof, not the numerical checks.


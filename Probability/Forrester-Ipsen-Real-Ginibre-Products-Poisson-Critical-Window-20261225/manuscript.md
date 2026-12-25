# The last non-real eigenvalues of products of real Gaussian matrices: a sharp logarithmic threshold and Poisson window

**Internally mathematically reviewed manuscript, December 25, 2026.** We derive the joint large-dimension, many-factor threshold at which a product of independent real Ginibre matrices has only real eigenvalues. Both matrix-dimension parities, the entire critical distribution of the number of complex conjugate pairs, and the two off-window limits are obtained. This strengthens the established fixed-dimension all-real limit and goes beyond the proportional-number-of-factors regime. The exact determinant machinery is prior art, credited. Two independent internal mathematical PASS reviews; no external or formal verification.

## 1. Sources

P. J. Forrester, *Probability of all eigenvalues real for products of standard Gaussian matrices*, J. Phys. A 47 (2014), arXiv:1309.7736, https://arxiv.org/pdf/1309.7736 . Propositions 2–3 and equations (2.21)–(2.22) give finite determinant formulas, and Proposition 6 gives probability tending to one as the number m of matrices tends to infinity with fixed dimension N. We recover that limit and determine its precise error.

P. J. Forrester and J. R. Ipsen, *Real eigenvalue statistics for products of asymmetric real Gaussian matrices*, Linear Algebra Appl. 510 (2016), arXiv:1608.04097, https://arxiv.org/pdf/1608.04097 . Theorem 1, equations (1.6)–(1.10), and especially the proof in §3.3, equations (3.19)–(3.22), give the exact generating determinant for the count of real eigenvalues for either parity. Section 3.3 also specifically discusses extreme count statistics. We use their exact prior determinant, rather than a new eigenvalue density derivation.

G. Akemann and S.-S. Byun, *The product of m real N×N Ginibre matrices: real eigenvalues in the critical regime m=O(N)*, arXiv:2201.07668, https://arxiv.org/pdf/2201.07668 . Theorems 1.1–1.2 describe the limiting mean and normalized variance under m=αN for fixed α>0 (even N), interpolating between the two earlier limiting regimes. Their Eq(1.9) gives the large-α asymptotic of the limiting fraction of nonreal eigenvalues:

    1−c(α) ~ 16 sqrt(2/π) e^(−α/8) α^(−3/2).                            (1)

This is an exact important prior for the scale and coefficient in the proposed window, but concerns a sequential limit, first N→∞ at fixed α and then α→∞. It does not by itself justify a joint growing α(N) or the law of the final nonreal pairs. We prove that joint regime, all count limits, and the two sides directly from the exact determinant.

## 2. Main result

For every N≥2 and integer m≥1 let X_1,...,X_m be independent N×N matrices with independent standard real Gaussian entries, P_m=X_1...X_m. Let

    C_{N,m}=(N−#real eigenvalues of P_m)/2,

the number of nonreal conjugate pairs, counted with multiplicity. Multiplying each matrix or the product by any positive deterministic scalar does not affect this count, so the usual normalized Ginibre conventions give the identical claims. All unmarked logarithms below are natural.

**Theorem 1 (sharp joint threshold).** Define

    b_N=log N−(3/2)log log N.

For any integer sequence m=m(N) with

    m/(8N)−b_N → c ∈ R,

    C_{N,m} ⇒ Poisson(e^(−c)/(2 sqrt π)),                                (2)

with convergence of all fixed nonnegative integer moments and of the probability generating functions locally uniformly on the entire complex plane. In particular,

    Pr(P_m has only real eigenvalues) → exp(−e^(−c)/(2 sqrt π)).         (3)

If m/(8N)−b_N→+∞, then this probability tends to one and C_{N,m}→0 in probability and mean. If m/(8N)−b_N→−∞, then the probability tends to zero and C_{N,m}→∞ in probability. No coupling of the matrices across m is required; in particular (3) is not asserted as a first-hitting-time law for a growing sequence of matrix products.

**Theorem 2 (exact finite-dimension rate).** Fix N≥2. Write x_N=(2N−1)/4, and let ψ_1 denote the trigamma function. Then as m→∞,

    Pr(C_{N,m}>0) ~ [2/sqrt(π m ψ_1(x_N))]
                    [ Γ(x_N)^2 / (Γ((N−1)/2) Γ(N/2)) ]^m.              (4)

Conditional on C>0, C=1 with probability tending to one. The prefactor and base in (4) are exact.

The proof also gives the following finite identity and inequality: the mean number of nonreal pairs is

    μ_{N,m}=Σ_{j=1}^{N−1} a_j(m),                                       (5)

where

    a_j(m)=Pr(Σ_{r=1}^m log G_{j/2,r} ≥
              Σ_{r=1}^m log G_{(j+1)/2,r}),                             (6)

with all G variables independent, gamma shape as subscript, rate one. Equality ties have probability zero. For every N,m,

    Var(C_{N,m}) ≤ μ_{N,m};                                            (7)

and μ_{N,m} is decreasing in m. The exact mean formula is an elementary reformulation of the published determinant/mean formulas, not claimed to be the first formula for the expected real count. The variance bound and monotonicity are useful supporting facts.

## 3. The prior determinant in gamma probability form

Set L=ceil(N/2), K=floor(N/2). For rows j=1,...,L and columns k=1,...,K let

    A_{j,k}=Pr(Σ_{r=1}^m log G_{k,r}>
                  Σ_{r=1}^m log G_{j−1/2,r}).

This is a scalar probability using fresh, mutually independent gamma variables in each comparison; no joint gamma coupling is needed among matrix entries. When N is odd append column L filled with ones to A, making it square. Let T be the L×L upper-triangular matrix of ones, T_{j,k}=1{j≤k}, including its last column. Thus E=A−T has zero last column in odd dimension.

The exact generating identity in this notation is

    E[z^{C_{N,m}}]=det(A+z(T−A))=det(I+(z−1)H),
    H=T^(-1)(T−A).                                                     (8)

We verify the normalization to avoid relying on a guessed determinant. Forrester 2014 Eq(2.17) gives the real-real skew-monomial block as an integral of x^{2j−2}y^{2k−1} sign(y−x) against symmetric real-product weights. Sum the two sign possibilities for x and y, holding their absolute values fixed. The resulting integral is proportional to the integral of |x|^{2j−2}|y|^{2k−1} 1{|y|>|x|}; the two opposite signs of y both contribute, while the two signs of x remove the region |y|<|x|. Tilting each independent squared standard normal by power j−1 or k−1/2, respectively, yields gamma shapes j−1/2 and k; the factors of 2 cancel when comparing products. Equivalently the normalized Meijer entry a_{j,k}/[Γ(j−1/2)Γ(k)]^m in Forrester–Ipsen Eq(1.7) equals A_{j,k}: the Mellin–Barnes integrand is the moment transform [Γ(k−s)Γ(j−1/2+s)]^m divided by −s, exactly the inversion formula for this continuous comparison probability. This equivalence also follows by ordinary integration of the real weights and is consistent with their Eq(1.6).

In the skew-orthogonal basis of Forrester–Ipsen Proposition 6 and Eq(3.12), the odd polynomial of degree 2k−1 is x^{2k−1}−(2(k−1))^m x^{2k−3}; the even polynomial is the monomial x^{2j−2}. The monomial real-real entry has positive row/column scales proportional to [2^(j+k−1/2) Γ(j−1/2) Γ(k)]^m, by Eq(3.22) or the preceding signed-integral calculation. Since Γ(k)=(k−1)Γ(k−1), the skew subtraction changes the normalized block exactly to A_{j,k}−A_{j,k−1}, with A_{j,0}=0. This uses the polynomial expression (3.12) and the gamma recurrence, and is independent of how the powers of two are typeset in Eq(1.8).

The normalized *total* real-plus-complex skew block is diagonal one in the ordinary K columns, by their norm h_{j−1}=(2 sqrt(2π) Γ(2j−1))^m and gamma duplication Γ(j−1/2)Γ(j)=2^(2−2j) sqrt π Γ(2j−1). Indeed 2^(2j−1/2) Γ(j−1/2) Γ(j)=2 sqrt(2π) Γ(2j−1). In odd dimension their additional real moment column, Eq(1.7), divided by its row scale (and its constant column scale), is all ones. There is no complex term in that final column; it represents the compulsory one real eigenvalue. Sum the first k skew columns to undo the described column subtraction for k≤K. The total block becomes T, the real block becomes A, and the last appended column remains unchanged. This triangular column operation has determinant one.

The generating parameter for real *pairs* is ζ in their Eq(3.19)–(3.20); replacing ζ with 1/z and multiplying by z^K gives the generating parameter z for nonreal pairs. Equivalently weight the complex-pair block by z and the real-pair block by one, leaving the odd unpaired real column untouched. Thus the normalized determinant is (8), because det T=1 and all prefactors are fixed by probability sum one at z=1. The identity is polynomial in z, including z=0. This proof covers both parities. As a useful check, z=0 gives exactly Forrester's all-real determinant det A and z=1 gives one.

## 4. Exact mean, variance and monotonicity

The inverse of T has diagonal ones and superdiagonal minus ones. For rows j<L, (T^(-1)A)_{j,k}=A_{j,k}−A_{j+1,k}; for the last row it is A_{L,k}. The gamma shape ordering implies A_{j,k} is nonincreasing in j: increasing the shape of the right-hand gamma variable gives a stochastic increase by the gamma addition relation. Hence all entries of T^(-1)A are nonnegative, including the odd last column (zeros except at the last row). Each diagonal entry belongs to [0,1]. Consequently H has nonnegative diagonal and nonpositive off-diagonal. We do not assert H is symmetric, Hermitian, or has nonnegative eigenvalues.

Differentiating the log determinant in a neighborhood of z=1 gives

    E C=tr H,    Var C=tr H−tr H².

Every summand H_{j,k}H_{k,j} of tr H² is nonnegative, including the diagonal squares. This proves (7). For j≤K the diagonal H_{j,j} is 1−A_{j,j}+A_{j+1,j} if j<L, and 1−A_{L,L} if j=L=K. The terms 1−A_{j,j} are the comparison errors for shapes (2j−1)/2 and (2j)/2, while A_{j+1,j} are those for shapes (2j)/2 and (2j+1)/2. In odd dimension the last diagonal is zero. Thus tr H is exactly (5).

Here is a self-contained monotonicity argument useful for all m. Let a<b, t=(b−a)/2>0, x=(a+b)/2, and put

    ρ(a,b)=Γ(x)^2/[Γ(a)Γ(b)] ∈ (0,1).

For the original increment Y=log G_b−log G_a, exponential tilting by −t transforms both independent gamma variables to shape x. Its normalizing factor is ρ. Under the tilted probability let S_m be a sum of m independent differences of log gamma shape x (the two gamma variables per difference independent). It is symmetric, absolutely continuous, and

    Pr(original sum≤0)=ρ(a,b)^m E[e^{tS_m}; S_m≤0]
                      =(ρ(a,b)^m/2) E exp(−t|S_m|).                   (9)

The tilted difference characteristic function is

    φ_x(u)=Γ(x+iu)Γ(x−iu)/Γ(x)^2
          =Π_{k=0}^∞ (1+u²/(x+k)^2)^(−1) ∈ (0,1].                     (10)

The product follows directly from Euler's gamma infinite product; the linear exponential factors in the conjugate quotient cancel. By Fourier inversion of e^(−t|s|),

    E exp(−t|S_m|)=(1/π) ∫_R t/(t²+u²) φ_x(u)^m du.

The kernel is integrable and nonnegative, so the integral is nonincreasing in m. Since ρ<1 and the integral positive, the original error is strictly decreasing in m. In (5) b−a=1/2, so all summands and μ decrease strictly for N≥2. No monotonicity of the distribution itself or of the all-real event under a product coupling is claimed or needed.

## 5. Saddle estimate with uniform error

Equation (9) gives immediately the Chernoff bound Pr(error)≤ρ(a,b)^m. Let F=log Γ. Because F''=ψ_1 is positive decreasing and ψ_1(y)=Σ_{k≥0}(y+k)^−2≥1/y, for b≤N/2,

    −log ρ(a,b)=F(a)+F(b)−2F(x)
       =∫_{−t}^t (t−|u|) ψ_1(x+u) du
       ≥ t² ψ_1(b) ≥ (b−a)²/(2N).                                   (11)

Only shape comparisons in the determinant with maximum shape ≤N/2 are used. For a,b separated by 1/2, t=1/4; if further separated, gap≥3/2. This will control all far entries.

We next prove the local saddle formula, not just the exponential bound. Set σ²=2m ψ_1(x), the variance of S_m under tilt. For either fixed x>0, m→∞, or varying x→∞ with m→∞ and σ→∞, the normalized sum S_m/σ has a continuous density g_{m,x} satisfying

    sup_y |g_{m,x}(y)−(2π)^−1/2 exp(−y²/2)| →0.                       (12)

The convergence is uniform over ranges x≍N, m≍N log N. We supply the characteristic-function proof. The normalized characteristic function is Φ=φ_x(u/σ)^m. On |u|≤σ x, every factor uses v=(u/σ)^2/(x+k)^2≤1, so log(1+v)≥v/2 implies Φ≤exp(−u²/4). For fixed u, expansion log(1+v)=v+O(v²) gives

    log Φ=−u²/2 + O(m u^4 σ^(−4) Σ_{k≥0}(x+k)^−4).

For fixed x the error is O_x(1/m), uniformly on compact u. For x≥1, the sum in the error is O(x^−3) and ψ_1(x)≥1/x, so the error is O(u^4/(mx)), uniformly. In either regime σ x→∞. For the remaining tail |u|>σ x, retain q=max(1,floor x) factors with k=0,...,q−1, so x+k≤2x and

    Φ≤[1+(u/(2σ x))²]^(−mq).

Integrating this over |u|>σ x and changing variables v=|u|/(2σ x)≥1/2 gives at most 4σ x times ∫_{1/2}∞(1+v²)^−mq dv. For mq≥4, factor out (5/4)^−mq/2 and bound the residual integral by the integrable function (1+v²)^−2. Thus the tail is O(σ x exp(−c mq)). It tends to zero, since for large x, σ x=O(sqrt(mx)), using ψ_1(x)≤1/x+1/x²; for fixed x, σ x=O_x(sqrt m). Dominated convergence on the central range now gives L¹ convergence of the characteristic functions, uniformly on the indicated ranges. Fourier inversion proves (12).

Use the symmetry expression (9) with t=1/4 and σ→∞:

    E[e^{tS_m}; S_m≤0]
       = σ^−1 ∫_0^∞ e^−tu g_{m,x}(u/σ) du
       ~ (σ sqrt(2π) t)^−1.

Uniformity follows from (12), boundedness of g, and dominated convergence after the multiplicative σ^−1 is removed; the limit is independent of x. Therefore for adjacent shapes j/2, (j+1)/2 and x_j=(2j+1)/4,

    a_j(m) ~ [2/sqrt(π m ψ_1(x_j))]
          [ Γ(x_j)^2/(Γ(j/2)Γ((j+1)/2)) ]^m.                          (13)

This holds for each fixed j as m→∞ and uniformly over j≥N/2 with m≍N log N. It is the usual nonlattice exponential-saddle estimate, here proved directly for the triangular gamma array.

## 6. Exact window mean

Let

    M=m/(8N)=log N−(3/2)log log N+c+o(1).

Then M∼log N and m≍N log N. For j<N/2, the Chernoff proof (11) with b=(j+1)/2 gives

    a_j(m) ≤ exp[−m/(8(j+1))],
    Σ_{j<N/2} a_j(m) = o(1),

because the exponent is at least (2−o(1))M and N exp(−(2−o(1))M)→0.

For j≥N/2, ψ_1(x_j)=2/j+O(j^−2). From the exact integral in (11),

    −log ρ(j/2,(j+1)/2)=1/(8j)+O(j^−2),

uniformly over that range: t²=1/16, ψ_1(x_j+u)=2/j+O(j^−2) for |u|≤1/4. Multiplying the error by m=O(N log N) gives o(1). Substitute in (13):

    a_j(m)=(1+o(1)) [sqrt(j/N)/(2 sqrt(π M))] exp(−MN/j).             (14)

The o(1) is uniform over j≥N/2. An elementary endpoint sum then gives

    Σ_{j=ceil(N/2)}^{N−1} sqrt(j/N) exp(−MN/j)
                  ~ (N/M)e^−M.                                      (15)

Proof: put h=N−j≥1 and u=M h/N, mesh M/N→0. The summand after factoring e^−M is sqrt(1−u/M) exp[−u/(1−u/M)]. On u≤M/2 its absolute value is ≤e^−u, and it converges uniformly on every compact u-range to e^−u. The mesh-weighted tail beyond fixed R is bounded by the tail of a geometric sum with ratio exp(−M/N), at most O(e^−R), uniformly. Thus the mesh-weighted sum converges to ∫_0∞ e^−u du=1. Omitting the j=N endpoint removes a single mesh step of vanishing weight. This establishes (15).

Equations (5), (14), (15) imply

    μ_{N,m} ~ N e^−M/(2 sqrt π M^(3/2)) → λ_c=e^−c/(2 sqrt π).          (16)

The factor agrees with the sequential limiting mean in Akemann–Byun Eq(1.9), as it should, but (16) is a distinct uniform joint calculation.

## 7. Poisson law from the determinant, and both sides of the threshold

For any entry E_{j,k} of E=A−T, its absolute value is exactly the wrong-side gamma comparison probability, unless it is the odd appended zero. By (11),

    |E_{j,k}| ≤ exp[−4 M (k−j+1/2)^2].

Every row has at most two entries at each admissible absolute gap d+1/2, d=0,1,...; the row sum is therefore O(e^−M), uniformly in N for M→∞. Summing all entries with gap≥3/2 gives O(N² e^−9M)=o(1) in the critical window. The absolute sum over entries with gap 1/2 is exactly Σ_{j=1}^{N−1}a_j(m)=μ. Consequently

    ||E||_∞=o(1),   Σ_{j,k}|E_{j,k}|=O(1).                            (17)

Here ||·||_∞ is the absolute maximum row sum. Since H=−T^(-1)E and the absolute row and column sums of T^(-1) are at most two, both bounds (17) hold for H as well. For every integer r≥2,

    |tr H^r| ≤ Σ_{j,k}|(H^r)_{j,k}|
             ≤ ||H||_∞^(r−1) Σ_{j,k}|H_{j,k}|.

For each fixed compact disk of complex z, eventually |z−1| ||H||_∞<1/2. The convergent power series for the matrix log gives an analytic log determinant near I, with

    log det(I+(z−1)H)=(z−1) tr H+
               Σ_{r≥2} (−1)^(r−1) (z−1)^r tr(H^r)/r.

The remainder has absolute value O_R(||H||_∞ Σ|H|)=o(1) uniformly on the disk |z|≤R. By (16), the PGF (8) converges locally uniformly on C to exp[λ_c(z−1)]. Cauchy's integral formula gives convergence of derivatives at zero (point probabilities) and one (factorial moments). Since the limiting probabilities sum to one, these are a Poisson law and imply distributional convergence, and polynomial conversion to ordinary moments gives convergence of all fixed moments. This proves (2)–(3).

For +∞ shifts, compare m with the nearest integer to 8N(b_N+c) for any fixed c. Eventually the actual m is larger, so (5) and the strict monotonicity of its summands imply limsup μ≤λ_c. Let c→+∞. Markov gives Pr(C>0)≤μ→0. For −∞ shifts the actual m is smaller than the same comparison for any fixed c, giving liminf μ≥λ_c; let c→−∞ to get μ→∞. Equation (7) implies Pr(|C−μ|≥μ/2)≤4/μ→0. Thus C→∞ in probability and Pr(C=0)→0. This is valid even when m stays bounded or m/N tends to zero; no uniform proportional-regime approximation is invoked. It completes Theorem 1.

## 8. Fixed N precise rate

For fixed N, all wrong-side comparison probabilities decay exponentially in m by (11) for different fixed gamma shapes. The unique slowest base in the finite matrix is the entry comparing the largest adjacent shapes a=(N−1)/2 and b=N/2.

Here is the strict rate comparison. For fixed b, a<b, the exponent F(a)+F(b)−2F((a+b)/2) decreases strictly as a increases, since its derivative with respect to a is ψ(a)−ψ((a+b)/2)<0. Thus for any allowed gap ≥1/2, the exponent is minimized at a=b−1/2. For this fixed gap, the symmetric integral in (11) decreases strictly as the midpoint increases, by strict decrease of ψ_1. Therefore the largest possible b=N/2 and the gap 1/2 give the unique smallest exponent. This comparison applies to the absolute value of every error entry independently of whether its labels appear in increasing or decreasing order.

In particular (13) gives μ∼a_{N−1}(m), and the sum of all |E| entries is μ+o(μ), since the finitely many more distant comparison probabilities have strictly faster exponential bounds. Then Σ|H|=O(μ) and ||H||_∞→0. The determinant argument in §7 gives log Pr(C=0)=−μ+o(μ), so Pr(C>0)~μ, yielding (4). Finally the second factorial moment equals (tr H)²−tr H²≤μ² by (7), so Pr(C≥2)≤μ²/2=o(Pr(C>0)). This proves the conditional one-pair statement.

## 9. Prior and limitations

Forrester 2014 proves the fixed-N probability limit and exact finite determinant. Forrester–Ipsen 2016 Theorem 1 supplies the generating determinant for all counts. Akemann–Byun 2022 preprint Theorems 1.1–1.2 and Eq(1.9) provide the sequential fixed-ratio limiting mean, variance, and large-ratio tail coefficient. The gamma product interpretation of Meijer entries and the general exponential-saddle method also have antecedents. No first gamma representation, determinant, or fixed-N all-real convergence claim is made. The precise joint logarithmic window, all complex-pair count moments, full upper/lower threshold and fixed-N sharp rate are the distinct present claims.

Exact internal repository search arXiv:2201.07668 returned no match. Conventional indexed searches for all-real Gaussian-product rates, Poisson nonreal-pair counts, critical log-log N windows, including targeted certXiv, Zenodo and itsdavis domains, returned the named sources and related real elliptic Ginibre count papers, not an exact matching result. Additional exact internal query arXiv:1309.7736 also returned no match. Independent direct WRS title/summary screening (approximately 12,447 works) found zero for exact 1309.7736 and 2201.07668 and one off-target Wigner entropy result for Gaussian matrix products all real critical N log N. Supplementary indexed alternate-catalog queries targeting Hexagon, EvidencePress, EulerSolve, certXiv, Zenodo, aiXiv and MathDB returned no exact matching record, with incomplete index coverage. Priority remains provisional and cannot be certified from these searches. The exact underlying research candidate (21,538 UTF-8 bytes, SHA-256 37304b6a15a366ab241297b387c2aa2324341ba2d08ec62f8ce818e4347dc630) received two independent internal mathematical PASS reviews: independent-review-1.md (8,347 bytes, SHA-256 d8af11986cd7125e35365cd07a0f9ca11e4272273a3e655b4f4f9a579c54b606) and independent-review-2.md (6,252 bytes, SHA-256 91b73503d7e7130e71b27c30b384c00901e172a41fa6485d669080af0b31aefc). This reviewed version changes only the opening and final review-status prose; mathematical statements and proof are unchanged. These are internal AI mathematical reviews, not independent expert acceptance, peer review, or formal proof verification. The mathematical claims concern independent square Gaussian factors; no universality across non-Gaussian products, time-coupled first all-real occurrence, or empirical/hardware claim is made.

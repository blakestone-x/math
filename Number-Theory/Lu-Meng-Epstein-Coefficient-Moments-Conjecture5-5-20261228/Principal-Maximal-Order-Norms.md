# Even the principal maximal-order interpretation of Lu–Meng Conjecture 5.5 fails at every higher integer order

Independently internally audited companion. Same source and program, no separate named conjecture count. Parent manuscript Lu-Meng-Epstein-Zeta-CoefficientMoments-Conjecture5-5-AllOrders-AllExponents-Exact-Unattained-Hexagonal-Infimum-PrimitiveArithmetic-ShellSplitting-Review-20261228.md (13065 UTF-8 bytes SHA256 f7f4b5840f8a0f091f3d0e3bfbee85bdb6d1499fb0ecd96cb12005a4dbf39628) proves the sharp normalized all-arithmetic-shape infimum and nonattainment by primitive forms near hexagonal. This smaller companion independently closes the possible ambiguity of restricting to the monic norm forms of maximal imaginary quadratic orders, which the parent explicitly excluded.

Source Z. Lu and X. Meng, Asymptotic estimate on the distance energy of lattices, CDM20(2) (2025) 422–437 DOI10.55016/ojs/cdm.v20i2.76744. Direct PDF https://cdm.ucalgary.ca/article/download/76744/58629/272969#page=8 printed p429 Eq(5.8), Conj5.5, and arXiv2211.12682v1 printed p7 Eq(5.11), Conj5.5, asserts higher coefficient moment dominance by hexagonal form Q_{−3}. Earlier preprint §5 lines516–552 explicitly motivates norm forms by saying arithmetic lattices are submodules of rings of integers, then defines principal maximal-order norm forms Q_D with negative squarefree D. Subsequent arbitrary integral Q notation and conjecture lack a precise determinant restriction. Thus we treat both literal principal norm forms and normalized covolume-one principal norm forms. Parent full-shape theorem and classical ordinary zeta minimization are credited. The elementary ideal representation bound and divisor estimates are standard. No new claim on ordinary Epstein zeta, analytic continuation, or normalized principal class global minimizer.

## 1. Literal principal norm class: exact unattained infimum

For every negative squarefree integer D, define the standard principal norm form
Q_D(x,y)=x²+xy+(1−D)y²/4 if D≡1 mod 4,
Q_D(x,y)=x²−D y² otherwise.
It represents squared norm of element in the maximal order of Q(√D), with basis used by source. For real k≥1,s>1 let F_k(Q_D;s)=Σ_{n≥1}r_D(n)^k/n^s, r_D(n)=#{(x,y)∈Z²: Q_D(x,y)=n}.
Then
inf_D F_k(Q_D;s)=2^k ζ(2s), attained by no D.                         (1)

Each vector (x,0) with x≠0 has squared norm x², and shell contains at least ± it. In vector-weighted expression F_k=Σ_{z≠0}r(Q_D(z))^{k−1}Q_D(z)^{−s}, these vectors alone contribute at least 2^k ζ(2s). Other nonzero vectors with y≠0 contribute strictly positively, so strict inequality for every D. To approach bound, take D=−2p with odd primes p→∞, squarefree and ≡2 mod4. Then Q_D=x²+2p y².

Uniform representation bound from elementary ideal counting: for any positive integer n, representations inject into algebraic integers of norm 4n via (x,y)↦2x+2y√D (equivalently norm n via x+y√D in maximal order). Norm-n principal ideal has at most six generators up to units, and unique ideal factorization bounds number of all ideals of norm n by τ(n) (each rational prime exponent e gives at most e+1 possibilities). Thus r_D(n)≤6τ(n), independent of D; the weaker 6τ(4n) from parent also suffices. For each ε>0, τ(n)≤C_ε n^ε. Choose ε(k−1)<s−1; since Q_D(z)≥x²+y² for this subsequence, vector summands bounded by C (x²+y²)^{−s+ε(k−1)}, summable over nonzero lattice points, uniformly p. For y≠0 the summand tends zero as p→∞. For fixed x≠0,y=0, if 2p>x², every representative of x² has y=0 and equals ±x, so summand exactly 2^{k−1}|x|^{−2s}. Dominated convergence yields the lower bound (1). In particular the literal conjecture fails for every k≥1,s>1 even in precisely these monic maximal-order norm forms; it is not just an arbitrary coefficient rescaling phenomenon.

## 2. Normalized principal class: Gaussian square beats hexagonal at every integer k≥2 at s=k+1

Fix covolume one. Square principal Gaussian lattice has form q_g=x²+y² (D=−1); hexagonal principal Eisenstein form is q_h=(2/√3)(x²+xy+y²) (D=−3). Define F_k on actual squared-length supports as in parent; positive scaling F_k(cq;s)=c^{−s}F_k(q;s). This is the scale-correct fixed-covolume comparison. We prove, for every integer k≥2,
F_k(q_g;k+1)<F_k(q_h;k+1).                            (2)
It gives an explicit fixed pair of principal forms disproving the normalized conjecture for each higher integer order, including source's k≥3. It does not say the square globally minimizes higher moments, nor that the inequality fails at every s for this restricted pair.

For integer n write n=2^a m with m odd. A Gaussian integer of norm n determines a principal ideal of that norm, with exactly four possible unit associates. Rational prime 2 ramifies in Z[i] and contributes only one ideal factor of norm 2^a. For each odd prime p^e||m, at most e+1 choices of ideal exponents, as in §1. Consequently r_g(n)≤4 τ(m), without needing explicit r_2 arithmetic formula. For every integer k≥1, τ(m)^k≤d_{2^k}(m), where d_L(m) counts ordered L-tuples of positive integers with product m. On a prime power p^e, the left counts k exponent choices a_1,...,a_k∈{0,...,e}. Map them to a composition of e among 2^k subsets S⊂{1,...,k}: for each layer j=1,...,e count it in cell S_j={i:a_i≥j}. The resulting composition uniquely recovers a_i=Σ_{S containing i} count(S), proving injection; multiplicativity gives inequality for m. For s>1 the positive Dirichlet product over odd integers therefore yields
F_k(q_g;s)/4^k ≤ (1−2^{−s})^{−1} (Σ_{n odd≥1} n^{−s})^{2^k}.       (3)
The first hexagonal orbit has six distinct vectors of q_h-value 2/√3; hence
F_k(q_h;k+1)/4^k ≥ (3/2)^k (√3/2)^{k+1}
                 = (√3/2)(3√3/4)^k.                             (4)
This lower bound increases with integer k.

At k=2,s=3, monotone integral bound gives
Σ_{n odd≥1} n^{−3} = 1+Σ_{j≥1}(2j+1)^{−3}
≤1+1/27+1/125+∫_2^∞(2x+1)^{−3}dx
=1+1/27+1/125+1/100 <19/18.
Thus (3) <(8/7)(19/18)^4 <(8/7)(5/4)=10/7, since 4·19^4<5·18^4. The (4) value at k2 is 27√3/32>10/7, witnessed by squaring positive sides: 3·189²>320². All inequalities exact.

For k≥3, with s=k+1:
Σ_{n odd≥1} n^{−s} ≤1+3^{−k−1}+∫_1^∞(2x+1)^{−k−1}dx
=1+3^{−k−1}(1+3/(2k)).
Multiplying the excess by 2^k gives (1/3)(2/3)^k(1+3/(2k))≤4/27, its k=3 value, because both positive factors decrease. Therefore (3) ≤(16/15) exp(4/27) ≤(16/15)(1−4/27)^−1=144/115 <243/128, the (4) value at k3. The exponential inequality follows termwise from exp(x)≤Σ_{j≥0}x^j=(1−x)^−1 for 0≤x<1. Hence strict (2) for all k≥3 as well, with no numerical quadrature or zeta constant approximation.

## 3. Scope

The source's principal norm forms may have been intended as examples rather than sole admissible class. Either way, (1) resolves the literal unnormalized comparison negatively throughout k≥1,s>1, and (2) disproves the scale-correct principal subclass comparison at every integer k>1 (at the specified s=k+1). The parent sharp normalized infimum applies to all primitive integral shapes after covolume normalization, not necessarily to this narrower principal maximal-order set; we do not assert that its value remains the infimum on the principal set. All results concern coefficient powers, not powers or vertical moments of the zeta function value. No analytic continuation claim.

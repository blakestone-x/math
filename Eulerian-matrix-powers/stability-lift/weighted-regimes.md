# Analytic end regimes for the weighted Eulerian square

Use A(n,k) for the number of permutations of n letters with k−1 descents, E_n(x)=Σ_k A(n,k)x^k, and H_n(x)=E_n(x)/x. Let d=n−1 and
$$
 W_{n,\lambda}(x)=\sum_{k=1}^n A(n,k)\lambda^{n-k} H_k(x).
$$
The original ordinary matrix-square quotient is W_{n,1}. The [preceding packet](README.md) defines the homogeneous lift F_n and verifies positive weighted fibers through row 20. Below are all-order end regimes, exact formulas for the first coefficients at either end of the discriminant, and a limit on real-parameter extensions. They do not settle λ=1 in all orders.

## A low-weight regime from the Eulerian magic cone

For n≥2, write the d simple negative roots of H_n as −α_i, and let ρ_n=max α_i. For **0≤λ≤1/ρ_n** the weighted quotient W_{n,λ} has d simple negative roots. In particular **0≤λ≤1/(2^n−n−1)** is sufficient, since Σ α_i=2^n−n−1.

Let T be the shifted Eulerian transform T(y^k)=E_k(x). For λ>0, W_{n,λ}(x)=x^{-1} T[λ^n E_n(y/λ)]. When λρ_n≤1 the input has the factorization
$$
 \lambda^n E_n(y/\lambda)
 = y\prod_{i=1}^d\big((1-\lambda\alpha_i)y+\lambda\alpha_i(1+y)\big).
$$
Thus it is a nonnegative combination of the Athanasiadis cone generators y^{n-k}(1+y)^k for k=0,...,n−1, and has no generator with k=n. The coefficient with k=1 is strictly positive: below the endpoint, one factor can choose (1+y) and all others y with positive weights. At the endpoint, the largest-magnitude root α_i=ρ_n is unique by ordinary Eulerian simplicity; precisely its factor must choose (1+y), and the other factors still contribute positive coefficients of y. By the interlacing order proved in [Athanasiadis, Theorem 1.1 and its proof in Section 3](https://doi.org/10.1112/jlms.70083), its reciprocal image W_{n,λ}^*(x)=x^d W_{n,λ}(1/x) is a nonnegative combination of the interlacing polynomials q_{n,k}(x). All these polynomials have degree d for k<n, and q_{n,0}=H_n, q_{n,1}=H_n+xH_{n−1}. At the consecutive negative roots of H_n, every q_{n,k} with k>0 has the same weak sign prescribed by the interlacing order. The term q_{n,1} alternates strictly there because consecutive ordinary Eulerian polynomials strictly interlace and zero is not a root of H_n. Its coefficient in the positive expansion is strictly positive. The alternating strict signs and the signs at infinity therefore give d simple real roots of W_{n,λ}^*. Nonnegativity of coefficients rules out any nonnegative root of W_{n,λ}. At λ=0 it is just ordinary H_n.

For clarity, when applying the Athanasiadis notation, the degree-n reciprocal is taken of T's output, which is x times the degree-d weighted quotient. The factor x disappears after reciprocation and yields exactly W_{n,λ}^*. With d=n−1 this is why the degree-n generator q_{n,n} is not needed. The boundary 1/ρ_n is exact for this input-cone method: if λρ_n>1 then the input has a root below −1, whereas every cone generator has the same strict sign (−1)^n for all y<−1. No alternative nonnegative decomposition in that cone can then exist.

## An explicit high-weight regime and discriminant endpoints

Define D_n(λ)=Disc_x W_{n,λ}(x) and Δ_n=Disc H_n>0. Set V_{n,\mu}(y)=F_n(y,\mu,1) with μ=1/λ. By homogeneity,
$$
 W_{n,\lambda}(\lambda y)=\lambda^d V_{n,1/\lambda}(y),\qquad
 D_n(\lambda)=\lambda^{d(d-1)}\operatorname{Disc}_y V_{n,1/\lambda}(y).
$$
Both W_{n,0} and V_{n,0} are H_n. Hence D_n has degree exactly d(d−1), and **both the leading and constant coefficients are Δ_n**.

Put M_n=Σ_k A(n,k)k!=F_n(1,1,1) and B_n=d^d M_n^{2d−1}. Then W_{n,λ} has **simple real roots whenever |λ|≥1+B_n/Δ_n**, and they are negative in that range when λ>0. To see this, for complex |μ|≤1 the coefficient ℓ1 norms of the monic V_{n,μ} and its y-derivative are at most M_n and dM_n, respectively. Hadamard's determinant inequality on the Sylvester matrix bounds |Disc V_{n,μ}| by M_n^{d−1}(dM_n)^d=B_n. Cauchy's coefficient bound on the unit circle therefore bounds each discriminant coefficient in modulus by B_n. For |μ|≤Δ_n/(B_n+Δ_n), the finite geometric sum bounds the total nonconstant part in modulus by less than Δ_n; thus the discriminant cannot vanish there. On the real μ interval this keeps the simple-root count from its value at μ=0. For λ>0 positivity of W's coefficients then gives negative signs for all roots. This bound is deliberately coarse, but quantitative at every n.

The two proofs confine any nonnegative collision to a finite interior interval in every order. Neither argument covers the central parameter λ=1 in general.

## First discriminant variations and a generic obstruction

Let r_i be the zeros of H_n, and assume n≥3. For a monic perturbation H_n+t J with deg J<d, implicit differentiation and the product formula for the discriminant give
$$
 \left.\frac{d}{dt}\log\operatorname{Disc}(H_n+tJ)\right|_{t=0}
 =-\sum_i\frac{J(r_i)H_n''(r_i)}{H_n'(r_i)^2}.
$$
Consequently the ratio of the linear coefficient of D_n to Δ_n is the displayed sum with J=(2^n−n−1)H_{n−1}. The first adjacent coefficient at the other end, divided by Δ_n, is
$$
 -2\sum_i\frac{H_n(2r_i)H_n''(r_i)}{r_i H_n'(r_i)^2}.
$$
Indeed the derivative J of V_{n,μ} at μ=0 is [2H_n(2y)−(y∂_y+2)H_n(y)]/y, from A(k,k−1)=2^k−k−1. At a root this is 2H_n(2r_i)/r_i−H_n'(r_i); the resulting sum of H_n''(r_i)/H_n'(r_i) is zero by pairing root differences. The formulas expose the input specific to the Eulerian sequence; they do not by themselves prove the required signs. For example, a decreasing ordering of the positive residues H_{n−1}(r_i)/H_n'(r_i) as r_i increases would suffice for the lower-end derivative to be nonnegative by the pairwise root-difference formula. That ordering is not assumed here.

In particular palindromicity and strict interlacing alone do not even guarantee a positive first discriminant variation. Take the monic quartic f with roots −3,−2,−1/2,−1/3 and the monic cubic g with roots −13/6,−1,−6/13. Both are palindromic and they strictly interlace, but the same derivative formula gives \((\log\operatorname{Disc}(f+tg))'(0)=-643/4680\). Thus an argument for positivity based on ordinary consecutive interlacing must use a further Eulerian property.

Finally, requiring real-rootedness for **every real λ** is too strong, even before asking for disc coefficient positivity. The earlier homogeneous stability certificate implies this stronger root claim through n=12 (specialize q=1,z=λ), but it fails at **n=13, λ=−128**. The exact Sturm variations there are 11 and 1, hence ten real roots of degree twelve, and the discriminant is negative. This is outside the intended nonnegative parameter range.

## Continuous finite extension and failure of coefficientwise positivity

The earlier certificate proved positive coefficients of D_n through n=20. This stronger coefficient statement **first fails at n=21**, at the coefficient of λ²⁹. In rows 21–24 a direct positive-ray certificate still works. With D=d(d−1), compactify the parameter by s=λ/(1+λ). The polynomial (1−s)^D D_n(s/(1−s)) is expressed in the unnormalized Bernstein basis by the raw discriminant coefficients. Exact dyadic subdivision makes every terminal Bernstein array strictly positive on its subinterval. Consequently the discriminant never vanishes for λ≥0, and the real negative roots at λ=0 persist without collisions. The exact arithmetic is:

| Row n | Negative monomial coefficient indices | Bernstein leaves | Max depth |
|---:|---|---:|---:|
| 21 | 29 | 2 | 1 |
| 22 | 29, 31 | 6 | 5 |
| 23 | 31, 33 | 8 | 7 |
| 24 | 31, 33, 35 | 9 | 8 |

The stated indices are strictly negative, not zeros. This verifies every nonnegative weight through row 24, but rules out the tempting general proof by raw coefficient positivity. Run `python3 verify-weighted-tail.py | diff -u weighted-tail-replay.txt -` next to the original lift's `verify.py`. It also checks the exact negative-parameter example and the palindromic first-variation obstruction.

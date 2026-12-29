---
title: "Determinant concealment by low unitary traces up to the four-fifths scale"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We prove that the first k power traces of Haar U(N) and Haar SU(N) have total-variation distance at most C k^(5/2)/N^2. In particular all these traces, without any random erasure, conceal the determinant for k=o(N^(4/5)). A trace-preserving eigenangle vector field reduces total variation to weighted divergence. Concentrated Fourier Gram matrices, controlled high-order Neumann expansions and exact finite-degree unitary trace moments yield the bound through a zero-frequency Wick counting gain."
---

# Theorem and exact relationship to the source

For Haar U(N) matrix U and Haar SU(N) matrix V, every integer 1≤k≤N satisfies


$$
d_{\mathrm{TV}}(\mathcal{L}((\operatorname{tr}U^j)_{j=1}^k),\mathcal{L}((\operatorname{tr}V^j)_{j=1}^k))
\le \min(1,C k^{5/2}/N^2).
$$


Here C is absolute. Thus for k=o(N^(4/5)) no erasure at all is needed. Any independent common random retention of a subset inherits the estimate by data processing. Tony Lee's MathOverflow 520014 asks for random half-erasure throughout k=o(N); that larger range is not proved here.

Related prior includes Weyl integration, Haar determinant disintegration, classical power-trace exact moment identities (Diaconis–Shahshahani, Diaconis–Evans) and the strong Szegő Laplace upper bound. Johansson–Lambert [2] give total-variation Gaussian approximation essentially through the square-root scale and Wasserstein approximation through o(N^(2/3)); their Lemma 2.3 gives the Laplace upper bound, and Lemma 7.3 the classical score/generator identity. Our Schur proof of the same concentration inequality is an alternative presentation, not claimed as a new inequality. The contribution is the constrained Gram divergence and centered zero-frequency Wick estimate for the U/SU comparison. A second prior search found no matching conditional total-variation rate; priority remains provisional.

# Vector field and TV reduction

Write z_l=exp(iθ_l), p_j=Σ_l z_l^j and p_0=N, p_(-j)=conj(p_j). Label Haar U eigenangles symmetrically. Their law on the product torus has density r proportional to Π_(l<m)|z_l-z_m|². The classical trace second moment E|p_j|²=min(|j|,N) follows from the determinantal kernel or exact trace moments. Set J={−k,...,k}, a_l=(z_l^j)_(j∈J), A=[a_l], G=AA*/N with entries p_(j−t)/N, Q=G−I, y=Qe0 (coordinate zero e0) and B=G^(-1) wherever it exists. Define c=B e0, b=c−e0, v=A*c/N, v0=A*e0/N=(1/N)1, and u=v−v0. The conjugate symmetry of the modes gives real v. Precisely Av=e0, so Σ_l v_l=1 and v annihilates derivatives of every p_j, 1≤j≤k. It differentiates the determinant argument Φ=Σθ_l modulo 2π at unit speed.

For a smooth rotation-invariant cutoff χ supported where G is invertible, χv and χu extend smoothly by zero. Since r and χ are rotation invariant, weighted divergence D_r(χv)=D_r(χu). At collisions the weighted score term extends smoothly because


$$
u_l-u_m=N^{-1}\sum_{j\ne0}b_j(z_l^{-j}-z_m^{-j})
$$


is divisible by z_l−z_m, canceling the cotangent pole. The original density r is itself smooth, so integration by parts on the torus is legitimate; the classical expression equals the extension almost everywhere.

For any smooth test f(x,φ) of norm≤1 on trace space and circle, let f0(x) be its angular average and let h(x,φ)=∫_0^φ(f(x,t)−f0(x))dt, a periodic bounded primitive with |h|≤4π. Put X=(p_1,...,p_k). By the exact constraints, χv·∇h(X,Φ)=χ(f(X,Φ)−f0(X)). Integration by parts bounds the absolute expectation of the uncut centered test by 2Pr(χ≠1)+4π E|D_r(χv)|. Smooth tests suffice for TV by regularity and approximation on the compact support. The angular determinant is uniform. Thus this controls the joint law (X,Φ) against the product of its marginals.

The joint comparison is exactly the desired SU/U comparison, not just averaged conditional control. If V is Haar SU(N) and T is an independent uniform angle [0,2π), then U=exp(iT/N)V is Haar U(N); Haar multiplication and the central Nth root handle angle wraparound. Writing R_t for multiplication of trace j by exp(ijt/N), conditional traces are R_t μ_SU. Haar U trace law μ_U is invariant under R_t. The measurable invertible transformation (x,t)→(R_(-t)x,t) sends the joint law to μ_SU times uniform and the product law to μ_U times uniform. Hence their TV distances are equal.

# 2. Operator-norm control by Schur Cauchy inequality

For arbitrary finitely supported complex (t_j)_{j≥1}, classical Schur Cauchy identity and unitary character orthogonality yield

$$
\mathbb{E}\exp(2\operatorname{Re}\sum_{j\ge1} t_jp_j)\le\exp(\sum_{j\ge1} j |t_j|^2).
$$

To see without an analytic assumption on a specialization, set the symmetric-function specialization ρ by p_j(ρ)=j t_j. The homogeneous degree l coefficient of exp(Σ_j r^j t_j p_j(z)) equals $\sum_{|\lambda|=l}s_\lambda(z)s_\lambda(ρ)$ by formal Cauchy. On N variables partitions of length>N vanish. For r∈[0,1], the homogeneous series converges uniformly on unitary eigenvalues (entire exponential of polynomial in r, uniform p_j bounded by N). Haar U Schur characters of length≤N are orthonormal, so squared norm equals sum over such λ of r^{2|λ|}|s_\lambda(ρ)|²; bound by all λ, whose grouped coefficients are those of exp(Σ_j j r^{2j}|t_j|²) by formal Cauchy with conjugate specialization. These nonnegative coefficients sum finitely; set r=1. This proves the Laplace upper bound using no high-dimensional Gaussian approximation.

Define real trigonometric polynomial

$$
M(t)=N^{-1}\sum_{0<|j|\le2k}p_j e^{ijt}.
$$

The finite Toeplitz quadratic form Q is represented by integrating this symbol against squared trigonometric polynomials (choose signs consistently), so $\|Q\|_{\mathrm{op}}\le\sup_t|M(t)|$. For each fixed t, use t_j=λ e^{ijt}/N in preceding Laplace inequality for j≤2k; Chernoff gives

$$
P(|M(t)|>x)\le2\exp(-cN^2x^2/k^2).
$$

A deterministic grid of O(k²) evenly spaced points controls sup by twice grid maximum: each Fourier coefficient ≤sup, so ||M'||∞≤Ck²||M||∞, then mean-value and nearest-grid argument. No Bernstein theorem needed. Choose universal sufficiently large D and put $\delta=Dk\sqrt{\log(2N)}/N$. Then

$$
P(\|Q\|_{\mathrm{op}}>\delta/4)\le N^{-40}.
$$

For the principal estimate we restrict to k≤N^(4/5) and sufficiently large N; then δ<1/2. Other k or bounded N are handled by the trivial bound 1, enlarging the absolute constant.

# 3. Smooth cutoff and its negligible derivative

Let m=ceil(2 log(2N)) and $F=\delta^{-2m}\operatorname{tr}(Q^{2m})=\|Q\|_{S_{2m}}^{2m}/\delta^{2m}$. Choose smooth ψ in [0,1] equal one for F≤1/16 and zero for F≥1/4; χ=ψ(F). F is rotation invariant by unitary conjugation. For ||Q||≤δ/4, F≤d 4^{-2m}≤1/16, d=2k+1≤2N+1. Hence P(χ≠1)≤N^{-40}. On good region F<1/4, ||Q||<δ, and G has eigenvalues in [1−δ,1+δ]. Formula for c and χu extends smoothly across cutoff as established above. On derivative support, Hölder for Schatten norms and $\partial_lG=(a'_la_l^*+a_l a_l'^*)/N$ (rank≤2) give

$$
|\partial_l F|\le (2m/\delta)F^{(2m-1)/(2m)}\|\partial_lG\|_{S_{2m}}\le Cm k^2/(N\delta).
$$

Indeed $\|a_l\|^2=d=O(k),\|a_l'\|^2=\sum j^2=O(k^3)$ and each rank-one norm is product. Thus ||∇χ||²≤Cm²k⁴/(N δ²) on support. Since ||b||≤Cδ and ||u||²≤C||b||²/N, the cutoff derivative matrix $E_\chi=u(\nablaχ)^T$ has squared Frobenius norm ≤Cm²k⁴/N² deterministically there, and vanishes except on {χ≠1} (including transition if ψ has flat spots; if χ=1 at interior, derivative zero as local maximum). In expectation ≤N^{-30}, allowing constants. Consequently E(||u||²||∇χ||²)≤CN^(−30). Since ∇χ·v0=0, Cauchy–Schwarz gives E|∇χ·v|≤CN^(−15). This is the required cutoff derivative control.


# Direct divergence expansion

# 1. Setup, cutoff, and reduction

Use z_l=e^{iθ_l}, p_j=Σ_l z_l^j, p_0=N, p_{−j}=conj p_j, J={−k,…,k}, a_l=(z_l^j)_{j∈J}, A=[a_l], G=AA*/N, Q=G−I, y=Qe0 (y_j=p_j/N for j≠0, y0=0), B=G^{-1}, c=B e0, b=c−e0, v=A*c/N, v0=A*e0/N=1/N, u=v−v0. All norms Euclidean/operator/Frobenius as appropriate. By exact second moments E||y||²≤Ck²/N². We restrict k≤N^{4/5}, N sufficiently large so fixed-degree moment criterion below holds and δ=Dk√log(2N)/N<1/2; excluded k>N^{4/5} are trivial, and finite N adjusted in C. From the Schur Laplace bound and grid above, P(||Q||op>δ/4)≤N^{-40}. Use high even Schatten F=tr(Q^{2m})/δ^{2m}, m=ceil(2log(2N)), smooth χ=ψ(F), equal 1 on F≤1/16, zero F≥1/4, range [0,1]. Rotation-invariant χ, P(χ≠1)≤N^{-40}. On support G close I, ||Q||≤δ, ||b||≤C||y||≤Cδ. The cutoff derivative estimate above gives $\mathbb{E}(||u||^2||\nablaχ||^2)\le CN^{-30}$. Since ∇χ·v0=0, E|∇χ·v|≤CN^{-15}. Thus

$$
\mathbb{E}|\mathrm{div}_r(χv)|\le \mathbb{E}[χ|\mathrm{div}_r v|]+CN^{-15},\qquad r\propto\prod_{l<m}|z_l-z_m|^2 .
$$

The exact Av=e0 identity constrains traces, determinant angular velocity one. Integrating periodic test primitive and coarea-free rotation equality gives TV≤C[P(χ≠1)+E|div_r(χv)|]. Need bound latter by O(k^{5/2}/N²). No weighted Bochner required in this proof.

# 2. Exact Gaussian-degree moment and centered zero-frequency Wick lemma

For products p_{j_1}…p_{j_s}, nonzero signed integers j, split into positive partition λ and negative partition μ by absolute sizes. If each sum ≤N, expectation exactly equals independent complex centered Gaussian model g_j (j>0) with E|g_j|²=j and g_{−j}=conj g_j. Indeed rotational Haar invariance handles unequal sums; for equal sum ≤N expand power sums in Schur basis. All Schur partitions length≤sum≤N, so finite-N character orthogonality equals the full Hall symmetric-function inner product with $\langle p_\lambda,p_\mu\rangle=\mathbf1_{\lambda=\mu}\prod_j j^{m_j}m_j!$. This is classical Diaconis–Shahshahani trace moment formula; state with correct weighted, not unweighted degree.

**Wick bound.** Fix d≥2. Let P be homogeneous polynomial of degree d expressed as sum over ordered tuples (s1,…,sd), each s_i integer nonzero |s_i|≤2k, sum s_i=0, with complex coefficient magnitude ≤M. If 4dk≤N, then

$$
\mathbb{E}|P-\mathbb{E}P|^2\le C_d M^2 k^{2d-1}.
$$

Proof: by stated moment formula, all mixed moments in covariance match Gaussian g model: each of 2d factors abs index≤2k, so positive/negative sums ≤4dk. Wick expand covariance for two copies (second conjugated, negating signed indices). Pairings entirely inside the two copies cancel in covariance. In any remaining pairing, each pair carries a positive index r∈[2k], one +r and one −r; at most 2^d sign patterns. There are d free pair variables before zero-sum constraints. The first copy's signed frequency sum drops all internal pairs, leaving a nontrivial signed equation in CROSSING pair variables (each appears exactly once in first copy). Thus pick one crossing pair variable and determine it from the others, ≤(2k)^{d−1} choices. Product covariance weight ∏ r≤(2k)^d. Number of pairings/sign patterns depends only on d, coefficient products ≤M². This proves bound, no independence claim for Haar beyond required moments. The equation remains valid even if some variables happen numerically equal, as upper-counting treats them separately. Degree 1 cannot occur since tuple nonzero sum0; any real-valued odd-under-conjugation homogeneous polynomial degree2 with purely imaginary real-multiple coefficients vanishes identically because each monomial p_j p_−j is real. All odd-under-conjugation real polynomials have expectation zero by Haar conjugation symmetry.

# 3. Direct divergence formulae

Away from collisions the score is s_l=∂_l log r=Σ_{m≠l}cot((θ_l−θ_m)/2). For j>0,

$$
\sum_l z_l^j s_l
=i((N-j)p_j+\sum_{h=1}^{j-1}p_h p_{j-h}).
$$

Expand each unordered pair using cot=i(z_l+z_m)/(z_l−z_m) and the finite geometric difference quotient; endpoint terms total (N−1)p_j, interior terms Σ_h(p_h p_{j-h}−p_j). Conjugation gives formula for negative j (sign reversed). Thus

$$
D_{\mathrm{score}}=v\cdot \nabla\log r
=\frac{i}{N}\sum_{j\in J\setminus\{0\}}\mathrm{sign}(j)c_{-j}
((N-|j|)p_j+\sum_{h=1}^{|j|-1}p_{\mathrm{sign}(j)h}p_{j-\mathrm{sign}(j)h}).
$$

This extends smoothly on cutoff as in the vector-field setup.

Ordinary divergence differentiating c and v gives local diagonal

$$
D_{\mathrm{loc}}=\frac{1}{N}\sum_m a_m'^*c=-\frac{i}{N}\sum_j j p_{-j}c_j
$$

and global trace derivative

$$
D_{\mathrm{glob}}=-N^{-2}\sum_m
[(a_m^*B a_m')(a_m^*c)+(a_m^*B a_m)(a_m'^*c)] .
$$

Replace c by b in both global scalar factors: a_m'^*e0=0, while $\sum_m a_m^*B a_m'=iN\operatorname{tr}(BJ_0G)=iN\operatorname{tr}J_0=0$, J0=diag(j) and GB=I. This cancellation is exact for B on good region and important for expansion. Local Dloc likewise uses b since j0 term zero.

# 4. Finite Neumann polynomials and degree/coefficients

Set R=8, $B_R=\sum_{h=0}^R(-Q)^h,\ c_R=B_Re_0,\ b_R=c_R-e_0$. On good region $\|B-B_R\|_{\mathrm{op}}\le Cδ^{R+1}$, $\|b-b_R\|\le Cδ^R\|y\|$. Expand the three divergence formulas by replacing b,c,B with corresponding finite polynomials (in Dglob after exact c→b). Every resulting homogeneous summand is real and odd under conjugating all z_l, hence mean zero. To verify: Q^h Hermitian with conjugate-symmetric modes, $Q(\bar z)=\overline{Q(z)}$, as do B_R/c_R and each homogeneous term; pairing ± indices makes individual score/local terms real and sign change under conjugation, while global terms with one derivative a'_l likewise real and sign-changing. The coefficients are i times real numbers, derivative factor i j; all remaining expressions have real integer coefficients. Every monomial has nonzero signed frequencies summing to zero, because Q diagonal zero, and p0 treated separately. Hence degree1 impossible, and degree2 summands vanish (as above). Degree0 absent: all b factors start h≥1, score c=e0 term zero.

Precise coefficient bounds in ordered tuple representation:

* Score first term: c_{−j} degree h≥1 in Q; coefficient of a chain path from −j to 0 is $N^{-h}\prod_{\ell=1}^h p_{s_\ell}$ up to sign; frequency sum −j. Given ordered chain frequencies, the indices are uniquely determined starting from terminal 0. Attach p_j, degree d=h+1, coefficient ≤N^{-h}=N^{-(d−1)}, factor (N−|j|)/N≤1. Score second term: attach two nonzero frequencies adding j and 1/N in front, d=h+2, coefficient ≤N^{-(d−1)}, again unique chain and split for ordered tuple. d≤R+2.

* Local divergence: one extra integer j≤k and factor 1/N, degree d=h+1. Coefficient ≤(k/N) N^{-(d−1)}. d≤R+1.

* Global divergence: expand each B factor Q^{h1} (h1≥0), b factor Q^{h2}e0 (h2≥1). For the matrix chain from row index j to t, ordered h1 frequencies determine all intermediate indices after choosing starting j; at most d_J=2k+1 choices, including h1=0 where t=j. The vector chain h2 frequencies uniquely determine its endpoint r from 0. Multiplication of exponentials for m yields z_m^{t−j−r}, so summing m produces p_{t−j−r}=p_{−sum of all chain frequencies}. There is one derivative factor i t or −i r of magnitude ≤k (depending on which global term), and first two indices as explained. The extra trace frequency can have |t−j−r|≤3k, NOT ≤2k. Adjust Wick lemma to |s_i|≤3k for all global terms, replacing moment condition by 6dk≤N and constants 3^d. (Same proof.) If t−j−r=0, factor p0=N, degree d=h1+h2, coefficient ≤(2k+1)k/N^{d+1}. If nonzero appended frequency, d=h1+h2+1, coefficient ≤(2k+1)k/N^{d+1} again due prefactor N^{-2} and h1+h2 normalized Q factors. Hence in either case ≤C(k/N)^2 N^{-(d−1)}. d≤2R+1. In each term h1,h2 fixed; coefficients from summing possible starting indices and derivative factors fit stated bound. For global h1=0 the chain has no frequency and j=t, same counting valid. No hidden factor of k from b chain, its endpoint fixed by frequencies. Coefficients apply to ordered tuples and can add over only finitely many homogeneous summands, depending on R.

For all k≤N^{4/5} and sufficiently large N, 6(2R+2)k≤N, so exact covariance Wick lemma applies. Each nonzero summand degree d≥3 has L² norm ≤C_d N^{-(d−1)}k^{d−1/2} ≤ C_d k^{5/2}/N² since k/N≤1. Local/global extra factors ≤C. With finite R all polynomial approximations combined have L¹ ≤C_R k^{5/2}/N² (unconditional). Restricting χ≤1 cannot increase their expected absolute value; no assumption that the good event is independent of traces.

# 5. Quantitative remainders on cutoff support

Let r_b=b−b_R, r_B=B−B_R. We have ||r_b||≤Cδ^R||y||, ||r_B||op≤Cδ^{R+1}, ||B_R||op,||B||op≤C; ||b||,||b_R||≤C||y||. Sum norms below only over good region, all bounds hold there. The vector (p_j)_{j∈J\setminus\{0\}} has norm N||y||. The first score remainder ≤C||p||·||r_b||≤CNδ^R||y||², expectation ≤Ck²δ^R/N. The quadratic score convolution vector q_j=Σ p_h p_{j-h} (same-sign positive or negative h within range) has ||q||≤C√k ||p||² by Young/triangle, e.g. one convolution norm ≤||p||_1||p||_2. Second score remainder ≤C||q||||r_b||/N≤CN√k δ^R||y||³; expectation ≤C k^{5/2}δ^{R+1}/N using good ||y||≤δ. The local remainder ≤Ck||p||||r_b||/N≤Ck δ^R||y||², expectation ≤Ck³δ^R/N².

For global remainder, first change B to B_R holding b and then b to b_R. Bounds $|a_m^*r_B a_m'|\le C k^2δ^{R+1}$, $|a_m^*r_B a_m|\le C kδ^{R+1}$, $\sum_m|a_m^*b|\le CN||b||$, $\sum_m|a_m'^*b|\le CNk||b||$ (Cauchy and G op bounded). For changing b, replace b by r_b in scalar bounds and r_B by bounded B_R (omit δ^{R+1}). Thus global remainder ≤C k²δ^R||y||/N in absolute, expectation ≤Ck³δ^R/N². No derivative of remainder omitted: formulas already contain exact differentiated B through matching product B,b; approximating them in final scalar formula does not require differentiating the Neumann polynomial.

For R=8, δ=Dk√log(2N)/N and k≤N^.8, each remainder is O(k^{5/2}/N²). Explicit ratio first to target $Nδ^8/\sqrt{k}\le C N^{-1}(\log(2N))^4$, monotone in k. Second ratio $Nδ^9\le C N^{-4/5}(\log(2N))^{9/2}$. Local/global ratio $\sqrt{k}δ^8\le C N^{-6/5}(\log(2N))^4$. All bounded universally over large N. Thus E[χ|div_r v|]≤Ck^{5/2}/N². Include cutoff tail ≤CN^{-15}; integration identity proves theorem.


# Conclusion, independent audit and limitations

The previous estimates prove the asserted bound without a Gaussian approximation to the joint trace density. Two separate cold referees independently reconstructed the vector field and determinant reduction, singular-score cancellation, Schur Laplace inequality, smooth Schatten cutoff, direct divergence identities, exact weighted moment threshold, ordered tuple coefficient bounds, crossing-pair equation and high-order remainders. One also ran exact finite symbolic checks of 1,008,168 global-chain contributions, with no coefficient or symmetry discrepancies. The other independently found that the surviving leading cubic term for this field has the expected k^5/N^4 variance scale; that is not a lower bound on TV nor an impossibility proof for a better field. The proof is analytic, not a numerical inference.

Neither full k=o(N), nor Gaussian approximation throughout the new range, nor external referee acceptance is asserted.

# References

[1] Tony Lee, Does randomly erasing half the power traces conceal the determinant?, MathOverflow 520014 (December 2026). https://mathoverflow.net/questions/520014.

[2] K. Johansson and G. Lambert, Multivariate normal approximation for traces of random unitary matrices, Annals of Probability 49 (2021), arXiv:2002.01879. Lemma 2.3, Lemma 7.3, Theorems 1.1, 1.5 and 7.1. https://arxiv.org/abs/2002.01879.

[3] P. Diaconis and M. Shahshahani, On the eigenvalues of random matrices, Journal of Applied Probability 31A (1994), Theorem 2. P. Diaconis and S. N. Evans, Linear functionals of eigenvalues of random matrices, Transactions of the AMS 353 (2001), Theorem 2.1, corrected weighted degree condition; see [2], Theorem 7.1.

[4] Hughes, Najnudel and Nikeghbali, Haar SU/U disintegration, Proposition 2.1, related determinant Fourier identity; classical Katz–Sarnak and Bourgade fixed-trace context.


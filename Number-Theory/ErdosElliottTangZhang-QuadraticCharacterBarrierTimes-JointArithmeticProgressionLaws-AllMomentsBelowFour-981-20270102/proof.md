# First and last linear-barrier times of quadratic character sums: joint laws and moments below four

Blake Stone — January 2, 2027.

## 1. Result and exact historical scope

For odd primes p put \(S_p(n)=\sum_{j\le n}(j/p)\), with Legendre symbol including its zero value at multiples of p. For \(\epsilon>0\) define
\[
 f_\epsilon(p)=\min\{n\ge1:S_p(n)<\epsilon n\},\quad
 F_\epsilon(p)=1+\sup\{n\ge1:S_p(n)\ge\epsilon n\},
\quad
 G_\epsilon(p)=1+\sup\{n\ge1:|S_p(n)|\ge\epsilon n\},
\tag{1}
\]
where the supremum of the empty set is zero. The times are finite by periodicity and the zero sum over a full period. The latter two are exactly the first times after which the corresponding strict inequality holds forever. In particular \(1\le f_\epsilon\le F_\epsilon\le G_\epsilon\).

The 1965 Erdős question (80), now #981, concerns the mean of the **eventual one-sided** time \(F\). Elliott's 1969 published theorem proves the mean for the eventual two-sided time \(G\) and explicitly says simple changes yield the original one-sided result. Tang and Zhang's arXiv:2512.24631v2 proves the distinct **first-passage** mean (the earlier convention of the online registry). These two mean theorems are fully credited and no first solution of either question is claimed. We give a joint distribution and convergence of all real moments of total degree less than four, using their quadratic large-sieve inputs with an eighth moment and the Burgess cutoff. The joint law also gives directly the original one-sided formulation.

Let \(m\ge1\) be a fixed modulus and \(a\) a reduced class mod m; choose an odd prime p uniformly from those \(p\le x\), \(p\equiv a\pmod m\). Fix any finite list of positive barriers \(\epsilon_1,\ldots,\epsilon_s\). Let \(L=\operatorname{lcm}(2,m)\) and
\[
 K_0=\mathbf Q(\zeta_L,\sqrt q:q\text{ prime},q\mid L).
\]
Choose an automorphism \(\sigma\in\operatorname{Gal}(K_0/\mathbf Q)\) uniformly among those acting on \(\zeta_m\) by exponent a; for modulus one this is vacuous. For each prime \(q\mid L\), set \(\xi_q=\sigma(\sqrt q)/\sqrt q\in\{\pm1\}\). For all other primes take independent uniform Rademacher signs \(\xi_q\), independent of \(\sigma\). Extend completely multiplicatively to positive integers, so \(\xi(1)=1\), and write \(S(n)=\sum_{j\le n}\xi(j)\).

For the random path S define \(f_\epsilon^*,F_\epsilon^*,G_\epsilon^*\) by (1) with S in place of \(S_p\).

**Theorem 1.** All model times are almost surely finite and have moments of every finite positive order. The joint empirical law
\[
\big(f_{\epsilon_i}(p),F_{\epsilon_i}(p),G_{\epsilon_i}(p)\big)_{i=1}^s
\]
over the specified prime progression converges in total variation to the corresponding model vector. For any real \(0\le b<4\) and any fixed function h of these integer coordinates bounded in absolute value by \(C(1+\max_j z_j)^b\), the empirical expectation converges to its expectation under the finite-field/Rademacher model. Thus all mixed moments of nonnegative real orders with total below four converge. In particular the whole joint covariance matrix and all joint third moments converge, on every fixed reduced prime progression.

When m=1, the signs \(\xi_q\) are all independent uniform Rademacher: then L=2 and the only finite base radical is \(\sqrt2\). For general m, the finite field retains the exact progression conditioning, and the signs away from its ramified primes remain independent. This is a completely multiplicative random path, *not* a random walk with independent signs at all integers. For example all squares have sign +1.

We make no claim of convergence at fourth moments or above, or of a new Burgess bound. The moment cutoff four is the reach of the present elementary large-sieve argument, not a proposed optimality result.

## 2. Finite-path convergence and the model

For any fixed prime cutoff Y, the field adjoining \(\sqrt q\) for all primes \(q\le Y\) to \(K_0\) is finite Galois. Each new prime q not dividing L, distinct from all previously adjoined primes, is unramified in the old field: the discriminants of the radical polynomials divide powers of their own primes and 2, and the cyclotomic field ramifies only at primes dividing L. Thus at any prime above q the valuation of q is one. The polynomial \(X^2-q\) is Eisenstein there, proves degree two, and every successive new prime doubles the extension degree. The kernel over \(K_0\) is exactly the product of its independent sign choices by the degree count, so conditional on an automorphism of \(K_0\), the signs at these additional primes are independent uniform.

For an unramified odd prime p, Frobenius acts on \(\sqrt q\) by the Legendre sign \((q/p)\), for q distinct from p. This is equivalent to whether the two roots of \(X^2-q\) reduce into \(\mathbf F_p\). All fields in this step are abelian over \(\mathbf Q\), so the conditions are conjugacy invariant. Chebotarev, restricted to the cyclotomic congruence class by dividing by its density \(1/\varphi(m)\), gives the claimed finite-sign distribution for every fixed Y. Multiplicativity gives convergence of the full finite path \((S_p(n))_{n\le Y}\) to \((S(n))_{n\le Y}\). Finitely many excluded primes p dividing these fixed integers have probability tending to zero. This also follows directly from quadratic reciprocity and the prime number theorem for fixed progressions, as in Tang–Zhang Lemma 3.2. The above field formulation keeps the arbitrary progression constraints explicit.

The real work is to justify removing the finite path cutoff for last-passage times and for unbounded tests. We do that uniformly below.

## 3. A square-product counting bound and the two quadratic large sieves

For every fixed positive integer r and real \(\delta>0\),
\[
 \#\{(n_1,\ldots,n_{2r})\in[1,M]^{2r}\cap\mathbf Z^{2r}:
                     n_1\cdots n_{2r}\text{ a square}\}
 \ll_{r,\delta} M^{r+\delta}.                                \tag{2}
\]
Indeed the square product is \(d^2\) with \(d\le M^r\). Its number of ordered factorizations into \(2r\) positive integers is at most the generalized divisor function \(\tau_{2r}(d^2)\ll_{r,\delta} (d^2)^{\delta/(2r)}\ll M^\delta\). Summing gives (2). The sharper asymptotic square-product literature is not needed.

We use the exact two large-sieve forms restated in Tang and Zhang, arXiv:2512.24631v2, Lemmas 2.1 and 2.2, printed p.3. For complex coefficients \(c_n\), the prime-discriminant inequality is
\[
\sum_{p\le x\atop p\text{ odd}}\left|\sum_{n\le N}c_n(n/p)\right|^2
 \ll_\kappa\frac{x}{\log x}\!
       \sum_{u,v\le N\atop uv=\square}|c_uc_v|,
\qquad 2\le N\le x^{1/2-\kappa}.                            \tag{3}
\]
The second, Heath-Brown's inequality for fundamental discriminants, is
\[
\sum_{d\in\mathcal F(x)}\left|\sum_{n\le N}c_n(d/n)\right|^2
 \ll_\rho (xN)^\rho(x+N)
       \sum_{u,v\le N\atop uv=\square}|c_uc_v|,               \tag{4}
\]
for arbitrary fixed \(\rho>0\) and \(N,x\ge2\), where \(\mathcal F(x)\) denotes the fundamental discriminants \(|d|\le x\). The square-condition form for arbitrary coefficients is the actual source statement. For each odd prime p, \(p^*=(-1)^{(p-1)/2}p\) is a distinct fundamental discriminant, and \((n/p)=(p^*/n)\) for all positive n (including even n and p-multiples). Thus (4) also bounds the corresponding prime sum without a reciprocity loss. Since the summands are nonnegative, restricting to any single progression only decreases each unnormalized sum.

Take the fourth power of \(S_p(M)\), so it is a character polynomial of length \(N=M^4\) with nonnegative convolution coefficients
\[
 c_u=\#\{(j_1,j_2,j_3,j_4)\in[1,M]^4:j_1j_2j_3j_4=u\}.
\]
The square of its absolute value is \(|S_p(M)|^8\). The square-condition coefficient sum in (3) and (4) counts precisely the 8-tuples whose product is square, bounded by (2) with r=4. With \(\mathbb P_{x,a}\) the actual uniform odd-prime progression law, the fixed-modulus PNT gives the following for any fixed \(\eta>0\), using the eighth moment and Markov:
\[
 \mathbb P_{x,a}(|S_p(M)|\ge\eta M)
   \ll_{m,\eta,\kappa,\delta} M^{-4+\delta},
\quad 2\le M\le x^{1/8-\kappa/4},                          \tag{5}
\]
and globally
\[
 \mathbb P_{x,a}(|S_p(M)|\ge\eta M)
  \ll_{m,\eta,\rho,\delta}
 (xM^4)^\rho\log x\,(M^{-4+\delta}+x^{-1}M^\delta).
                                                                    \tag{6}
\]
For (6), divide (4) by the prime count \(\gg_m x/\log x\) and by \((\eta M)^8\). The factor \(x+M^4\) gives the two explicit terms. We will use (6) only up to a Burgess cutoff slightly above \(x^{1/4}\), where both terms are useful. This is the sole analytic enlargement of the Tang–Zhang sixth-moment mechanism.

## 4. A deterministic cutoff and a geometric grid for all future crossings

Write \(\epsilon_0=\min_i\epsilon_i>0\). If \(\epsilon_0>1\), all times are identically one for real paths with entries in [−1,1], and the theorem is trivial. Assume henceforth \(0<\epsilon_0\le1\).

The usual Burgess character-sum bound for a prime modulus and every fixed integer r≥2, in the standard form
\[
|S_p(M)|\ll_r M^{1-1/r}p^{(r+1)/(4r^2)}\log p
\quad(1\le M<p),                                            \tag{7}
\]
implies that for every fixed \(\theta>0\), all odd primes p and every integer \(M\ge C_{\epsilon_0,\theta}p^{1/4+\theta}\) satisfy
\[
 |S_p(M)|<\epsilon_0 M.                                      \tag{8}
\]
Choose r with \(1/(4r)<\theta/2\), divide (7) by M, and bound the ratio by \(p^{-\theta/(2r)}\log p\) for M in the indicated range below p. The finitely many small p are absorbed in the constant. For M≥p, write M=jp+v and use \(S_p(M)=S_p(v)\) with \(0\le v<p\). If v is below the cutoff C p^{1/4+θ}, its sum in absolute value is bounded by v, and for all sufficiently large p this is <ε_0 p once θ is chosen <3/4; if v is above the cutoff apply the preceding bound and use v≤M. Increasing C handles small p, using the uniform trivial bound p on the residual sum. It is enough throughout to take θ arbitrarily small, say θ<1/8.

A crossing at any M≥T can be caught on a short multiplicative grid. Choose \(\lambda=1+\epsilon_0/8\). For T≥16/ε_0 take integers
\[
 M_j=\lfloor T\lambda^j\rfloor,\qquad j=0,1,\ldots.
\]
They increase strictly; the next grid point at or above any integer M≥T is \(M_j\le\lambda M+1\). Since \(|S_p(n)-S_p(M)|\le |n-M|\), if \(|S_p(M)|\ge\epsilon_0 M\), then
\[
 |S_p(M_j)|\ge\epsilon_0 M-(\epsilon_0 M/8+1)
             \ge(\epsilon_0/2) M_j.                         \tag{9}
\]
The same Lipschitz statement holds for the model. For the actual path a crossing must occur below the cutoff \(C x^{1/4+\theta}\) from (8); grid points need only run up to \(2C x^{1/4+\theta}\). Alternatively one can use a sufficiently dense universal geometric grid starting at a fixed positive constant; every large M has a next grid point within the same relative buffer. This gives uniform control of all crossings above T without a union over every integer or any independence claim.

It is especially convenient for a moment tail to use a single such universal grid \(n_j=\lfloor T_0\lambda^j\rfloor\) starting at fixed \(T_0\ge16/\epsilon_0\). If the last crossing lies at M≥T≥T_0, it produces a grid point \(n_j\ge M\) satisfying (9); the grid point is at most 2C x^{1/4+θ}. Therefore for each exponent b>0,
\[
 (G_{\epsilon_0}(p))^b\mathbf1_{G_{\epsilon_0}(p)>T+1}
 \le C_b\!\sum_{T\le n_j\le 2C x^{1/4+\theta}}
             n_j^b\mathbf1_{|S_p(n_j)|\ge(\epsilon_0/2)n_j}.
                                                                    \tag{10}
\]
Indeed for G>T+1 the last crossing is M=G−1>T, and its grid point alone dominates the left up to the factor (M+1)^b/M^b. This is a deterministic upper bound, regardless of how many other crossings there are.

## 5. Uniform integrability for every order below four

Fix \(0<b<4\). Choose θ>0 and δ>0 sufficiently small that
\[
 b+\delta<4,\qquad (b+\delta)(1/4+\theta)<1.                \tag{11}
\]
Choose, for example, \(\kappa=1/4\) in (5), giving a small-scale range \(M\le x^{1/16}\). First sum (10) over its grid points in this range using (5) with \(\eta=\epsilon_0/2\):
\[
 \sum_{T\le n_j\le x^{1/16}} n_j^b\mathbb P_{x,a}(
                |S_p(n_j)|\ge (\epsilon_0/2)n_j)
 \ll T^{b-4+\delta}.                                       \tag{12}
\]
This follows from the fixed geometric ratio and negative exponent; rounded grid points remain comparable to the geometric sequence uniformly.

For remaining points \(x^{1/16}<n_j\le2C x^{1/4+\theta}\), use (6). On this range \((x n_j^4)^\rho\ll x^{(2+4\theta)\rho}\). Since the first exponent \(b-4+\delta\) is negative and the second \(b+\delta\) positive, the same geometric sums give
\[
 \begin{split}
 &\sum_{x^{1/16}<n_j\le2C x^{1/4+\theta}}
       n_j^b\mathbb P_{x,a}(|S_p(n_j)|\ge(\epsilon_0/2)n_j)\\
 &\qquad\ll x^{(2+4\theta)\rho}\log x
    \left(x^{(b-4+\delta)/16}
          +x^{-1+(b+\delta)(1/4+\theta)}\right)=o(1),
 \end{split}                                               \tag{13}
\]
by choosing ρ>0 small enough using both strict margins in (11). All constants may depend on b, θ, δ, ρ and fixed m,ε; none depends on T or x. Thus from (10)–(13)
\[
\lim_{T\to\infty}\limsup_{x\to\infty}
 \mathbf E_{x,a}\big[G_{\epsilon_0}(p)^b
                      \mathbf1_{G_{\epsilon_0}(p)>T+1}\big]=0.
                                                                    \tag{14}
\]
Every coordinate of the full vector is at most \(G_{\epsilon_0}\), by monotonicity of barrier sets and the first-versus-eventual inequality. Consequently (14) proves joint uniform integrability for every growth order strictly below four. The b=0 case follows from any positive order.

The limit model also has finite moments of every fixed order. Conditional on each finite base choice \(\sigma\), the model moment of order \(2r\) of S(M) expands into signed products. Such products can have nonzero expectation only when the product of the integers in the tuple has even exponents at every prime not dividing L. Thus that product is a square times a squarefree divisor of \(\operatorname{rad} L\). The number of possible products of this shape up to \(M^{2r}\) is at most \(2^{\omega(L)}M^r\), and the same divisor bound as (2) gives
\[
 \mathbf E(|S(M)|^{2r}\mid\sigma)
       \ll_{r,\delta,L} M^{r+\delta}.                       \tag{15}
\]
The absolute value of each surviving tuple weight is at most one; no independence at the ramified primes was assumed. Markov and (9), summed over the infinite geometric grid, bound the probability of any crossing after T by \(O_{r,\delta}(T^{-r+\delta})\). In particular it tends to zero, so the last crossing is finite almost surely, and all first and eventual times exist. Applying (10) on the model's infinite grid and choosing r>b+δ bounds its b-th tail by \(O(T^{b-r+\delta})\). Since r was an arbitrary fixed integer, all finite moments follow.

## 6. Full joint convergence, and the original one-sided mean explicitly

Truncate a path at an integer Y. Compute first passage if one occurs by Y, and record an overflow symbol otherwise. For eventual times use one plus the last crossing observed up to Y (or one if none). This is a deterministic finite function of the vector \((S(n))_{n\le Y}\), and Theorem 1's finite-path convergence therefore gives total variation convergence for the joint truncated vectors. Actual and truncated vectors may differ only if there is a crossing at or beyond Y under the smallest absolute barrier: a first passage absent by Y means precisely that all earlier times were crossings, including Y; an eventual time beyond Y+1 requires a crossing after Y. The probability of these errors can be made arbitrarily small uniformly in the limit by (14), or by (15) for the model. This proves the stated full total variation convergence. Bounded tests then converge, and for functions of growth order b<4, finite cube truncation and (14) prove expectation convergence, using model finiteness (15). This completes Theorem 1.

In particular, for m=1 and any \(\epsilon>0\), letting
\[
 c_\epsilon=\mathbf E f_\epsilon^*,\qquad
 C_\epsilon=\mathbf E F_\epsilon^*,\qquad
 D_\epsilon=\mathbf E G_\epsilon^*,
\]
all constants are finite and at least one. The empirical mean convergences and the PNT give sums asymptotic to the respective constant times \(x/\log x\). These are exactly the credited prior mean results. The one-sided Erdős formulation has here a direct complete proof without relying solely on Elliott's adaptation remark. The new theorem simultaneously covers higher moments, covariance, multiple barriers, and arbitrary fixed progressions. It does not treat barriers tending to zero with x.

## 7. Primary sources and precise dependency

- P. Erdős, *Some recent advances and current problems in number theory*, Lectures on Modern Mathematics III (1965), 196–244, display (80), the eventual one-sided threshold. Actual registry https://erdosproblems.ai/wiki/problems/number_theory/E0981 and https://www.erdosproblems.com/981 explain the difference from the earlier first-passage wording.
- P. D. T. A. Elliott, *A conjecture of Erdős concerning character sums*, Indagationes Mathematicae 31 (1969), 164–171. Actual source's stated two-sided theorem and original one-sided adaptation remark are documented at https://erdosproblems.ai/wiki/library/number_theory/elliott_1969_conjecture_erdos_concerning_character_sums and https://erdosproblems.ai/wiki/problems/number_theory/E0981/claims/1969_01_25_elliott . No first eventual mean claim.
- Q. Tang and H. Zhang, *Average first-passage times for character sums*, arXiv:2512.24631v2 (18 January 2026), actual PDF https://arxiv.org/pdf/2512.24631 , printed pp.1–3 Theorem 1.2, Lemmas 2.1 and 2.2, Lemma 2.3, and pp.7–9 Lemma 3.2/Proposition 3.3. Their main theorem gives the scalar first-passage mean; their proof uses sixth moments, the two quadratic large sieves and a Pólya–Vinogradov global cutoff. We import both exact sieve statements and generalize the plain divisor bound to arbitrary fixed even order. We give an eighth-moment argument and a Burgess cutoff to reach all b<4 for both eventual and first times jointly. The prior mean is not claimed as new.
- H. L. Montgomery and R. C. Vaughan, *Mean values of character sums*, Canadian Journal of Mathematics 31 (1979), 476–487, Lemma 9, cited by Tang–Zhang as source of (3); D. R. Heath-Brown, *A mean value estimate for real character sums*, Acta Arithmetica 72 (1995), 235–275, Corollary 2, source of (4). The arbitrary-coefficient forms used here are exactly those printed in the later Tang–Zhang text.
- D. A. Burgess, classical short character-sum bound (7), for prime modulus and arbitrary fixed r, as in Iwaniec–Kowalski, *Analytic Number Theory*, Theorem 12.6. A stronger modern version with log exponent 1/(4r) appears in Kerr–Shparlinski–Yau, *A refinement of the Burgess bound for character sums*, arXiv:1711.10582; we use only the classical bound with log p.
- A. Hussain and Y. Lamzouri, *The limiting distribution of Legendre paths*, Journal de l'École polytechnique—Mathématiques 11 (2024), 589–611, determines a different macroscopic path scaling, not the unscaled linear-barrier times considered here. The completely multiplicative Rademacher model for fixed finite Legendre coordinates is classical.
- The sibling Kummer-Chebotarev least power nonresidue theorem develops the same finite ramified-label conditioning for arbitrary fixed power orders. Section 2 here is simply the quadratic specialization; no first finite-field independence claim is made.

Prior and independent verification receipts to be appended before release.

## Verification and current prior receipts

Independent combinatorics and discovery reviewers both cold HARD on exact 19,712-byte mathematical baseline. Both reconstructed the finite prime sign fields, eighth-power coefficient bound and the two ranges of the actual quadratic large sieves, Burgess cutoff including the periodic remainder, integer-rounded geometric grid and deterministic moment tail, both strict exponent margins b<4, model moments of arbitrary fixed order, and total variation via finite truncation. No gap identified; quoted analytic theorems are imported.

The current E0981 registry and its primary source notes, along with the direct Tang–Zhang v2 PDF, were checked January 2, 2027. The actual Tang–Zhang statements concern the first-passage mean; their printed p.3 sieve lemmas are exactly (3) and (4). The stronger modern Burgess bound is directly stated by Kerr, Shparlinski and Kam Hung Yau at https://arxiv.org/abs/1711.10582 (v2), and implies (7). Targeted latest searches for quadratic character first/last passage moments, joint barrier laws and progression conditioning did not locate the exact joint moment theorem. The latest full-record WRS 14,045 and AIRR 5,340 scan (05:19 UTC) found no matching character-barrier/first-passage results. Director own full current tree b6ad629d broad TangZhang/Elliott/CharacterSumThreshold/QuadraticPassage/#981 returned zero relevant paths. Scope is distinct from both established scalar mean results, which remain fully credited.

Further precise classical scope: Elliott's source is DOI 10.1016/1385-7258(69)90006-7. The edition-level primary-page review (the original scan is not independently available here) also identifies his Lemma 1 Burgess cutoff, Lemma 4 multiplicative grid for all future crossings, Lemmas 5–7 fourth-moment tail, and p.171 remark that higher moments could improve the mean error. Those exact ingredients are credited as classical antecedents to Sections 4–5. The new claim is the explicit eighth-moment range below four with the sharper later sieve, and the simultaneous AP profile, not a first geometric grid or first Burgess cutoff for this problem.

## 8. Quantitative strengthening: every inverse power of log log x in weighted total variation

The following strengthening is unconditional and makes the rate explicit without assuming a uniform constant as the moment order grows. For any fixed \(0\le b<4\), any \(A>0\), and any function h on the joint integer vector bounded by \(C_h(1+\max z_j)^b\), we have
\[
 |\mathbf E_{x,a}h(Z_p)-\mathbf E h(Z^*)|
     \ll_{A,b,m,\boldsymbol\epsilon} C_h(\log\log x)^{-A} .       \tag{16}
\]
The estimate is uniform over all h with the stated envelope, so it is equivalently a weighted total-variation rate (with the usual factor two depending on convention). In particular the scalar historical means have relative error \(O_A((\log\log x)^{-A})\) when normalized by the prime count. Elliott's printed mean error was \(O((\log\log x)^{-1/8})\), and his closing remark specifically proposed using higher moments to strengthen it; this is a precise implementation using the later quadratic large sieves. The rate is not claimed for b≥4 or for a progression or barriers varying with x.

**Proof.** Take an arbitrary fixed integer r>b+1, sufficiently large depending on A. Rather than the fourth convolution power in §3, use \(S_p(M)^r\), whose coefficients count products of r integers in [1,M], of length \(N=M^r\). Its squared absolute value is the \(2r\)-th moment. The square condition is bounded by (2). Equations (3) and (4) therefore yield, with the same normalizations and any fixed δ,ρ>0,
\[
 \mathbb P_{x,a}(|S_p(M)|\ge\eta M)\ll M^{-r+\delta}
 \quad(2\le M\le x^{1/(4r)}),                               \tag{17}
\]
using κ=1/4 in (3), and globally
\[
 \mathbb P_{x,a}(|S_p(M)|\ge\eta M)
 \ll (xM^r)^\rho\log x\,(M^{-r+\delta}+x^{-1}M^\delta).      \tag{18}
\]
We emphasize that r is fixed before x tends to infinity; no bound on sieve constants as r grows is required.

Use the same rounded fixed grid and Burgess cutoff as in (8)–(10). The low part of the moment-tail sum is now \(O(T^{b-r+\delta})\) by (17). Choose θ,δ>0 so \((b+\delta)(1/4+\theta)<1\) and \(b-r+\delta<0\). The high sum from (18), restricted to grid points \(x^{1/(4r)}<M\le 2C x^{1/4+\theta}\), is bounded by
\[
 O\left(x^{(1+r(1/4+\theta))\rho}\log x
  \left[x^{(b-r+\delta)/(4r)}+
        x^{-1+(b+\delta)(1/4+\theta)}\right]\right)=O(x^{-c}) \tag{19}
\]
for some \(c>0\), on choosing ρ sufficiently small; both exponents inside the square brackets are strictly negative. The comparison geometric sums are uniform in T. For b=0 the same tail bound uses the indicator of a last crossing (the factor \(G^0=1\)); the grid witness argument remains valid. Using \(1+G\le2G\) for positive G, we have therefore proved a uniform estimate, for \(T\ge T_0\),
\[
 \mathbf E_{x,a}[(1+G_{\epsilon_0})^b
          \mathbf1_{G_{\epsilon_0}>T+1}]
    \ll T^{b-r+\delta}+x^{-c}.                              \tag{20}
\]
For the model, (15) gives the same bound without the power-saving remainder. Choose r and δ so \(r-b-\delta>A+1\).

Now take the finite path cutoff \(Y=\lfloor\log\log x\rfloor\) (for small x enlarge constants), and represent truncated first times by \(\min(f_i,Y+1)\), which is exactly determined by the path through Y. Truncate each eventual time by taking one plus the last observed crossing or one if none, as in §6. Every truncated component is at most its original component. The resulting full vector agrees with the original unless \(G_{\epsilon_0}>Y+1\): if there is no absolute crossing after Y, first times are at most Y+1, and all eventual times are determined by the observed path. Thus (20) bounds the expectation error of replacing h by its truncated-vector evaluation by \(O(C_h(Y^{b-r+\delta}+x^{-c}))\), on both actual and model sides. This bound uses only the envelope for h, not any continuity or Lipschitz property of h.

For the finite vector, use the integer modulus
\[
 Q=8m\prod_{3\le q\le Y\atop q\ {\rm prime}}q.
\]
It is divisible by m. For any odd prime p not dividing Q and p>Y, quadratic reciprocity and the law for \(2/p\) show that all signs \(q/p\) for q≤Y, and hence the finite path, are functions solely of its reduced residue mod Q. Chebyshev's prime bound (or PNT) gives \(\log Q\le\log(8m)+2Y\) for sufficiently large Y, so \(Q\ll_m(\log x)^2\). For each reduced class modulo Q, the Siegel–Walfisz theorem gives
\[
 \pi(x;Q,c)=\frac{\operatorname{Li}(x)}{\varphi(Q)}
                      +O_B(x(\log x)^{-B})                 \tag{21}
\]
uniformly over these Q and c for every fixed B, since Q is bounded by a fixed power of log x. The theorem's standard ineffective constants are immaterial. Each truncated-vector test value has modulus at most \(C_h(Y+2)^b\). Sum (21) with those weights over classes reducing to a mod m, at most Q classes; divide by \(\pi_{\rm odd}(x;m,a)\asymp_m x/\log x\). The error is bounded by \(O_{B,m}(C_h(Y+2)^bQ\log^{1-B}x)\), plus the same negligible normalizer error from the fixed-modulus PNT and an \(O(C_h(Y+2)^b(Y+\omega(m))/\pi_{\rm odd}(x;m,a))\) error from exceptional excluded primes. Both are \(O(C_h(\log x)^{-2})\) by taking B sufficiently large for the fixed b. The uniform distribution of reduced classes modulo Q restricting to a modulo m is exactly the model truncated-vector distribution: this follows either from its finite field construction, or by applying the fixed-modulus PNT and §2 to this particular finite Y. No uniform Chebotarev error over growing fields is assumed; (21) supplies the quantitative finite-path estimate through the ordinary residue classes.

Combining these estimates gives (16) since \(Y\asymp\log\log x\) and \(r-b-\delta>A+1\). In particular it proves the advertised arbitrary logarithmic-power improvement simultaneously for original eventual one-sided, two-sided, and first-passage laws. □

This quantitative appendix retains all earlier source distinctions. Its sole further analytic input is the classical Siegel–Walfisz theorem for moduli bounded by a fixed power of log x (Iwaniec–Kowalski, Theorem 5.29), already used by Elliott for his finite path approximation. Only the uniform test-function weighted rate and the strengthened moments are asserted here, not a first application of that theorem to the historical threshold.

**Final independent audit.** Director, combinatorics, and discovery all cold HARD on the exact integrated 28,126-byte version, including the quantitative §8. They independently reconstructed arbitrary fixed moment order, both strict high-range exponent margins, low moment-tail power, finite cutoff and full vector equality event, quadratic reciprocity signs on Q, and Siegel–Walfisz weighted summation/normalizer. No gap identified. Fresh live full-record WRS 14,045 (HTTP 200 at 05:43 UTC) and AIRR 5,340 (HTTP 200 at 05:42 UTC), January 2, 2027, confirmed no exact matching joint quadratic-barrier moment/weighted-rate title or record. This version is frozen; all analytic inputs are classical imported theorems and no first resolution of the original scalar mean is claimed.

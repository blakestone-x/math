# The exact asymptotic extremal constant for subsingular values of normalized tall matrices

Reviewed third version, December 25, 2026. The initial version (19,023 bytes; SHA-256 e6d121f68415c7f55bd4c61312eecdf3a14966a492fc32ab835759a0f36a4478) passed two internal mathematical audits. The exact strengthened second version (22467 bytes; SHA-256 cfec274c32bcc65cc7dde41dcda0bbc3fa114f81a0d67c1c012b3ec83ba3e6b1) passed a fresh independent mathematical cold audit and a director delta review. It improves the deterministic rate from n^{-1/5} to n^{-1/2}, using the Geometry reviewer’s independently proposed fractional selector and unequal even-test Hermite covariance refinement, followed by the author's trace-aware dimension-loss compensation. It also sharpens the elementary spherical CDF estimate. This reviewed version retains the main geometric mathematics exactly and adds a source-sign and quantile-tie clarification to §5, independently suggested by the cold reviewer. Audit receipts: `Steinerberger-Quantile-Kaczmarz-Exact-Subsingular-Gaussian-Constant-Geometry-Independent-Cold-Audit-20261225.md` (initial version and fractional selector contribution), `Steinerberger-Subsingular-Universal-Gaussian-Constant-Director-Independent-Cold-Audit-20261225.md` (initial version), `Steinerberger-Quantile-Kaczmarz-Subsingular-v2-Predual3-Independent-Cold-Audit-20261225.md` (strengthened version), and `Steinerberger-Subsingular-Trace-Compensated-Root-N-Director-Delta-Audit-20261225.md`. No human-expert or formal review or established priority is claimed.

## 1. Exact questions and result

S. Steinerberger, *Quantile-based Random Kaczmarz for corrupted linear systems of equations*, Information and Inference 12(1) (2023), 448–465, DOI 10.1093/imaiai/iaab029, arXiv:2107.05554, §2.3 physical preprint pages 4–6, explicitly raises three questions surrounding his Gaussian heuristic (⋄): prove its asymptotic singular-value ratio, obtain a quantitative rate in dimension and aspect ratio, and determine whether the same constant universally upper bounds the restricted smallest singular value for arbitrary unit-row matrices. The broader question is also posed in his *Some Open Problems* (March 31, 2026 update), §54, pp.51–52, “Small Subsingular Values.” In particular he asks whether specially structured rows can improve on independent uniform spherical rows in high dimension. We answer those three specific geometric questions, not the separate later Questions 1 and 2 about the maximum adversarial/random corruption fractions of a quantile algorithm.

Let A be any real m×n matrix with unit Euclidean row vectors \(a_1,\ldots,a_m\). For fixed \(0<\alpha<1\), put k=ceil(αm), or use floor(αm) (all results hold for either convention when k≥1). Define
\[
 \sigma_{\alpha,\min}(A)=\min_{S\subseteq[m],\ |S|=k}
       \inf_{\|x\|_2=1}\left(\sum_{i\in S}|\langle a_i,x\rangle|^2\right)^{1/2}.
\]
Let Z be standard real normal, and \(b_\alpha>0\) the unique number with \(P(|Z|\le b_\alpha)=\alpha\). The squared Gaussian constant is
\[
 J_\alpha=E[Z^2\,1_{\{|Z|\le b_\alpha\}}]
 =\frac1{\sqrt{2\pi}}\int_{-b_\alpha}^{b_\alpha}z^2e^{-z^2/2}\,dz
 =\alpha-2b_\alpha\frac{e^{-b_\alpha^2/2}}{\sqrt{2\pi}}.
\]
It is strictly between 0 and α.

**Theorem 1 (uniform deterministic upper bound).** For every fixed \(0<\alpha<1\), there is C_α<∞ such that for every n≥2 and m≥n, every normalized-row A satisfies
\[
 \frac{n}{m}\sigma_{\alpha,\min}^2(A)\le
       J_\alpha+C_\alpha n^{-1/2}. \tag{1}
\]
In particular the upper error is uniform in the number of rows and in the geometry, not an assertion only for generic matrices. The constants can be chosen uniformly over α in a compact subinterval of (0,1).

**Theorem 2 (matching random lower bound and ratio).** Suppose the rows are independent uniform points on \(S^{n-1}\). Along any n→∞ and m/n→∞, there are constants depending only on fixed α such that with probability tending to one,
\[
 \left|\frac{n}{m}\sigma_{\alpha,\min}^2(A)-J_\alpha\right|
 \le C_\alpha\left(n^{-1/2}+
    \sqrt{\frac{n\log(em/n)}{m}}\right), \tag{2}
\]
and
\[
 1\le \frac{n}{m}\sigma_{\max}^2(A)\le 1+C\sqrt{n/m}. \tag{3}
\]
Consequently
\[
 \frac{\sigma_{\alpha,\min}^2(A)}{\sigma_{\max}^2(A)}
 \ \xrightarrow{\mathbb P}\ J_\alpha
\]
with the quantitative error in (2). Moreover
\[
 \lim_{\substack{n\to\infty\\ m/n\to\infty}}
    \sup_{\substack{A\in\mathbb R^{m\times n}\\\|a_i\|_2=1}}
        \frac{n}{m}\sigma_{\alpha,\min}^2(A)=J_\alpha. \tag{4}
\]
Thus the Gaussian heuristic is the actual sharp asymptotic extremum. Structured rows cannot yield a larger limiting constant, in the regime posed by Steinerberger. We make no claim that the uniform sphere maximizes the exact finite-dimensional functional, nor of a sharp error exponent or uniformity as α approaches 0 or 1. When m<n or k<n, the infimum is trivially zero by rank; those regimes do not obstruct (1).

## 2. Deterministic upper bound

The key is that even though the projected coordinates of adversarial deterministic rows in a random direction may be highly dependent, one can remove a high-covariance subspace and then use Gaussian correlation bounds for even tests. To get the quantitative rate, we also account for the **trace lost by projection**, which compensates for the lost dimension, and use fractional row-selection weights before taking the smallest k entries.

Let
\[
 \Sigma=\frac1m\sum_{i=1}^m a_i a_i^T,\quad \operatorname{tr}\Sigma=1.
\]
Write \(\epsilon=n^{-1/2}\), \(\delta=4/n\). Remove the span of the eigenvectors of Σ with eigenvalues strictly exceeding δ, and call its orthogonal complement W. If l is the removed dimension and γ is the sum of removed eigenvalues, then
\[
 l/n\le \gamma/4,\qquad
 d_W=\dim W\ge n(1-\gamma/4)\ge 3n/4,\qquad 0\le\gamma\le1.
\]
This follows from lδ≤γ and tr Σ=1, including the case no eigenvectors are removed. Let \(b_i=\operatorname{Proj}_W a_i\), \(r_i=\|b_i\|\le1\). On W the covariance \(\Sigma_W=m^{-1}\sum_i b_i b_i^T\) has operator norm ≤δ, trace exactly 1−γ, and
\[
 \frac1{m^2}\sum_{i,j}\langle b_i,b_j\rangle^2
    =\operatorname{tr}(\Sigma_W^2)\le\delta,\qquad
 \frac1m\sum_i r_i^2=1-\gamma. \tag{5}
\]

Let G be standard Gaussian on W. For each row with r_i>0, the variable \(Z_i=\langle b_i,G\rangle/r_i\) is standard normal, with pair correlation \(\rho_{ij}=\langle b_i,b_j\rangle/(r_ir_j)\). Rows with r_i=0 have zero actual energy.

We use the elementary Gaussian covariance bound in its two-test form: if U,V are jointly standard normal with correlation ρ and f,g are even real square-integrable functions for the normal law, then
\[
 |\operatorname{Cov}(f(U),g(V))|
 \le \rho^2\sqrt{\operatorname{Var}(f(Z))\operatorname{Var}(g(Z))}. \tag{6}
\]
Indeed expand f−Ef and g−Eg in the orthonormal Hermite basis. The zeroth and odd coefficients are zero. The joint Gaussian generating-function identity gives \(E[H_s(U)H_t(V)]=1_{\{s=t\}}\rho^s\) for normalized Hermite polynomials, by comparing coefficients in \(E[e^{aU-a^2/2}e^{bV-b^2/2}]=e^{\rho ab}\). Extend to L² by completeness and Cauchy-Schwarz. Each surviving covariance term has exponent at least two, so (6) follows from an additional Cauchy-Schwarz on the coefficients, including ρ=±1. This is a classical Gaussian fact, not new.

Fix \(\eta_0^2=J_\alpha/2>0\). Choose \(\theta=\alpha+C_0\epsilon<1\) for n large depending on fixed α; C_0 is a constant chosen below. Put \(B=b_\theta\). Define random fractional weights on rows
\[
 w_i=\begin{cases}
 \theta,&r_i<\eta_0,\\
 1_{\{|Z_i|\le B\}},&r_i\ge\eta_0.
 \end{cases} \tag{7}
\]
Thus in both cases \(Ew_i=\theta\). The deterministic small-row weights here are not a choice of an actual index subset; they are relaxed weights in [0,1] which will be rounded at the end.

By (6), the variance of \(m^{-1}\sum_i w_i\) comes entirely from big rows and is bounded by
\[
 \frac1{m^2}\sum_{i,j:r_i,r_j\ge\eta_0}\rho_{ij}^2
 \le\delta/\eta_0^4.
\]
Choose C_0 large enough depending on α so that Chebyshev gives
\[
 P\left(\frac1m\sum_i w_i<\alpha+(C_0/2)\epsilon\right)
 \le \frac{4\delta}{C_0^2\eta_0^4\epsilon^2}
 =\frac{16}{C_0^2\eta_0^4}\le 1/10.
\]
For large n and m≥n, (C_0/2)ε≥1/m, so on the good-count event \(\sum_i w_i\ge k\).

Write \(E_i=w_i\langle b_i,G\rangle^2\) for the relaxed row energy (zero if r_i=0). It is an even function of Z_i multiplied by r_i²; the function is either θ z² or \(z^2 1_{\{|z|\le B\}}\). Thus \(\operatorname{Var}(E_i)\le 3r_i^4\), by the normal fourth moment, even for the unbounded small-row test. By the two-test (6), for all positive r_i,r_j,
\[
 |\operatorname{Cov}(E_i,E_j)|\le
 3r_i^2r_j^2\rho_{ij}^2=3\langle b_i,b_j\rangle^2,
\]
and the same holds when a zero row is involved (both sides zero). Consequently
\[
 \operatorname{Var}\left(\frac1m\sum_i E_i\right)
      \le3\delta=12/n. \tag{8}
\]
The expectation retains the essential trace-loss information. On big rows it equals \(r_i^2 J_\theta\), which is at most \(J_\theta(1+r_i^2)/2\) because r_i²≤1. On small rows it equals \(\theta r_i^2\le J_\alpha/2\le J_\theta/2\), which is also at most \(J_\theta(1+r_i^2)/2\). Hence by (5)
\[
 E\frac1m\sum_i E_i\le J_\theta(1-\gamma/2). \tag{9a}
\]
Equations (8)–(9a) and Chebyshev imply, for a sufficiently large absolute constant C_1,
\[
 P\left(\frac1m\sum_i E_i>J_\theta(1-\gamma/2)+C_1\epsilon\right)\le1/10.
\]

Finally \(\|G\|^2\) is chi-square with d_W degrees of freedom, variance 2d_W≤2n. For a sufficiently large absolute constant C_2, by Chebyshev,
\[
 P\left(\|G\|^2/n<1-\gamma/4-C_2\epsilon\right)\le1/10.
\]
For large n the threshold here is at least 1/2 uniformly in γ. By a union bound the three good events have simultaneous positive probability. Fix such a realization.

Because \(w_i\in[0,1]\) and \(\sum_i w_i\ge k\), there are fractional weights in [0,1] with sum exactly k obtained by decreasing the original weights (e.g., multiplying them all by \(k/\sum_i w_i\)). This cannot increase their weighted sum of nonnegative energies. For any fixed nonnegative costs, the sum of the k smallest costs is no larger than any fractional weighted sum with weights in [0,1] and sum k: after sorting, replacing mass from a larger-cost coordinate by mass in an unfilled smaller-cost one cannot increase the sum, and this reaches the first k coordinates all weight one. Therefore one may choose an actual subset of k rows whose total energy is at most \(\sum_i E_i\).

Set \(x=G/\|G\|\), so \(\langle a_i,G\rangle=\langle b_i,G\rangle\). We obtain
\[
 \frac{n}{m}\sigma_{\alpha,\min}^2(A)
 \le\frac{J_\theta(1-\gamma/2)+C_1\epsilon}
            {1-\gamma/4-C_2\epsilon}
 \le J_\theta+C_3\epsilon
 \le J_\alpha+C_\alpha\epsilon.
\]
For the middle inequality, subtract \(J_\theta\) times the denominator from the numerator: the result is \(-J_\theta\gamma/4+(C_1+J_\theta C_2)\epsilon\le(C_1+C_2)\epsilon\), using \(J_\theta\le1\), and divide by the denominator ≥1/2. This is the trace-aware compensation: the expected energy drops at least as fast as the dimension loss. For the last inequality \(J_\theta-J_\alpha\le(\theta-\alpha)B^2\), with B bounded for large n depending only on fixed α. Increase C_α to cover the finitely many smaller n using the trivial normalized squared bound ≤1 (choose a unit eigenvector of the minimum eigenvalue of A^TA and bound the subset by total energy). This proves (1). Uniformity over α in compact subsets of (0,1) follows since η_0 is uniformly positive and B uniformly finite there.

The fractional selector and the unequal even-test covariance refinement were independently proposed by the geometry reviewer of the initial n^{-1/5} version, initially yielding n^{-1/3}; the additional trace-aware compensation above improves that rate to n^{-1/2}. We explicitly credit this collaborative improvement. The finite-dimensional comparison still makes no claim that the exact optimum is attained by uniform sphere rows.

## 3. Uniform lower bound for random spherical rows

For any given A and x∈S^{n−1}, define \(v_i(x)=n|\langle a_i,x\rangle|^2\). Let
\[
 F_{A,x}(t)=m^{-1}\#\{i:v_i(x)\le t\},\quad t\ge0,\quad \alpha_m=k/m.
\]
The normalized sum of the smallest k numbers \(v_i(x)\) is exactly
\[
 \frac1m\sum_{j=1}^k v_{(j)}(x)
       =\int_0^\infty(\alpha_m-F_{A,x}(t))_+\,dt. \tag{9}
\]
This follows by integrating the number of indices among the first k with v>t, which equals \((k-\#\{i:v_i\le t\})_+\), including ties; alternatively layer-cake for the finite sum. The minimum of the left side over x equals \((n/m)\sigma_{\alpha,\min}^2(A)\), since for each x the best subset is the k smallest entries and order of the two infima can be interchanged.

For independent uniform rows, the true law of \(v_i(x)\) is \(F_n\), independent of x by rotation. The sets
\[
 \{a\in S^{n-1}:n|\langle a,x\rangle|^2\le t\}
\]
are intersections of two halfspaces. Their shatter coefficient at 2m points is bounded by the square of the halfspace shatter coefficient, at most
\[
 \left(\sum_{j=0}^{n+1}\binom{2m}{j}\right)^2
 \le (2em/(n+1))^{2(n+1)} \tag{10}
\]
when m≥n+1. The classical VC uniform deviation inequality, from symmetrization with an independent sample and a union bound over the finite traces on the combined sample, bounds \(P(\sup_{x,t}|F_{A,x}(t)-F_n(t)|>u)\) by \(C\Pi(2m)e^{-c m u^2}\) with absolute constants, for \(m u^2\) above an absolute constant. Here \(\Pi\) is bounded by (10). This inequality is used in its standard form; no claim to new empirical-process theory. Measurability can be ensured by restricting to a countable dense set of directions and nonnegative thresholds with arbitrarily small upward threshold adjustment: for a given finite sample, approximate the direction and threshold so that all sample points inside the original closed slab remain inside and every outside point, with positive slack, remains outside. The true probability is continuous in the slab parameters for n≥2 because spherical coordinates are atomless; trivial boundary and full slabs also follow by such approximation. Thus the supremum is separable. Take \(u=C_0\sqrt{n\log(em/n)/m}\) with a sufficiently large absolute C_0 to obtain, with failure probability at most e^{-c_0 n},
\[
 \sup_{x,t}|F_{A,x}(t)-F_n(t)|
       \le C_0\sqrt{\frac{n\log(em/n)}m}. \tag{11}
\]
This tends to zero for every m/n→∞, without an additional log n ratio assumption.

We also have the explicit uniform CDF estimate
\[
 \sup_{t\ge0}|F_n(t)-P(Z^2\le t)|=O(n^{-1}). \tag{12}
\]
Here is a direct proof. The density of a rescaled spherical coordinate \(\sqrt n\,a_1\) is, for n≥3,
\[
 f_n(z)=c_n(1-z^2/n)^{(n-3)/2}1_{\{|z|<\sqrt n\}},
 \qquad c_n=\frac{\Gamma(n/2)}{\sqrt{\pi n}\Gamma((n-1)/2)}.
\]
This follows from the standard beta law of the square of a uniform spherical coordinate (also obtained by dividing one squared independent standard Gaussian by their sum). Stirling's estimate with remainder gives \(c_n=(2\pi)^{-1/2}(1+O(1/n))\). Write φ for the standard normal density. For |z|≤√(n/2), using \(\log(1-u)=-u+O(u^2)\) uniformly for 0≤u≤1/2 yields
\[
 \left|\log(f_n(z)/\phi(z))\right|
     \le C(1+z^2+z^4)/n.
\]
Also, the one-sided inequality \(\log(1-u)\le -u\) shows that the logarithm of the density ratio is at most \(C/n+3z^2/(2n)\le C'\) on that whole interval. For any real v≤C', \(|e^v-1|\le C''|v|\) (use the mean value theorem for v≥0 and \(1-e^v\le -v\) for v<0). Thus
\[
 |f_n(z)-\phi(z)|\le C\phi(z)(1+z^2+z^4)/n,
 \quad |z|\le\sqrt{n/2}.
\]
The integral of this bound is O(1/n). On the remaining domain, for n≥6, \(f_n(z)\le C e^{-z^2/4}1_{\{|z|<\sqrt n\}}\) by \(\log(1-u)\le-u\), and φ has its normal Gaussian tail. Both tail integrals beyond √(n/2) are exponentially small. Hence the densities differ in L¹ by O(1/n), implying (12) after pushing forward by the square map. The finitely many small n can be absorbed into the absolute constant.

On the event (11), use (9) and restrict its integral to [0,b_α²]. Write \(F(t)=P(Z^2\le t)\). Then uniformly in x,
\[
 \begin{split}
 \frac1m\sum_{j=1}^k v_{(j)}(x)
 &\ge\int_0^{b_\alpha^2}(\alpha-F(t))\,dt\\
 &\quad - b_\alpha^2\left(
        |\alpha_m-\alpha|+\sup_{x,t}|F_{A,x}(t)-F_n(t)|
                  +\sup_t|F_n(t)-F(t)|\right)\\
 &=J_\alpha-O_\alpha\!\left(n^{-1}+m^{-1}+
          \sqrt{\frac{n\log(em/n)}m}\right).
 \end{split} \tag{13}
\]
The integral equals J_α by the continuous law of Z² and F(b_α²)=α (same layer-cake or integration by parts). The lower bound holds also for floor convention using \(|\alpha_m-\alpha|\le1/m\). Minimize over x. Together with (1), and \(m\ge n\), this proves (2). Its high-probability lower half in particular gives existence of normalized row matrices with limiting optimal value in every sequence n→∞, m/n→∞. The deterministic upper half proves (4).

## 4. The singular-value ratio of the original heuristic

For independent uniform spherical rows, \(\Sigma_m=(n/m)A^T A\) has mean I and trace n exactly. For a fixed unit x, \(Y=n\langle a_i,x\rangle^2\) has uniformly bounded subexponential norm and mean one. Here is a simple moment verification: by rotational invariance and the standard Gaussian radial decomposition, for each positive integer r,
\[
 E(\sqrt n\, a_{i,1})^{2r}
 =\frac{n^r(2r-1)!!}{n(n+2)\cdots(n+2r-2)}
 \le (2r-1)!!\le 2^r r!.
\]
The first identity follows from \(G=Ra\) with independent Gaussian radius and sphere direction, and the chi-square moments \(E R^{2r}=n(n+2)\cdots(n+2r-2)\) for the unscaled radius. This yields uniform exponential moment bounds for Y and hence the usual Bernstein inequality for its centered independent sums (or derive it by expanding the mgf with the displayed factorial moment bound). Thus for any fixed x and 0<u≤1,
\[
 P(|x^T(\Sigma_m-I)x|>u)\le2e^{-c m u^2}.
\]
A Euclidean 1/4-net of the sphere has at most \(9^n\) elements by the standard disjoint-ball volume argument. For symmetric B,
\(\|B\|_{\rm op}\le2\max_{x\text{ in net}}|x^TBx|\): approximate a unit vector attaining the maximum absolute quadratic form within distance1/4, and use the two cross-term bounds totaling at most \(\|B\|_{\rm op}/2\). A union bound with \(u=C_1\sqrt{n/m}\), for C_1 large and m/n→∞, gives \(\|\Sigma_m-I\|_{\rm op}\le2u\) with failure probability ≤2e^{-c_1 n}. The maximum eigenvalue is at least one by its trace and at most 1+2u, proving (3).

Combining (2) and (3) proves exactly the ratio form (⋄) in Steinerberger's §2.3, with a quantitative error in n,m,m/n and no extra log n aspect-ratio condition. The universal ratio upper bound also follows from (1) and \(\sigma_{\max}^2(A)\ge m/n\) for every unit-row matrix, by trace. These statements are about the geometry of row subsets; they do not assert optimality of a particular numerical Kaczmarz method.

## 5. Consequence for the source's conditional guarantee

Steinerberger's §2.2 main theorem, and §2.3 corollary, give a sufficient condition for his q-quantile randomized Kaczmarz method to tolerate all β-fraction corruptions. They condition the explicit numerical β bound on the correctness of (⋄). Our ratio limit removes that particular conditional assumption in the high-aspect-ratio spherical setting. For any fixed \(0<\beta<q<1-\beta\) satisfying the strict inequality
\[
 \frac q{q-\beta}
  \left(\frac{2\sqrt\beta}{\sqrt{1-q-\beta}}
                    +\frac{\beta}{1-q-\beta}\right)
   < J_{q-\beta},
\]
his deterministic convergence theorem applies with probability tending to one to the normalized spherical matrices of Theorem 2. The algorithmic consequence here uses the ordinary orthogonal-projection update \(x^+=x+(b_i-\langle a_i,x\rangle)a_i\), as also used by the source's convergence argument. The literal displayed step (3) in the arXiv v1 §2.1 p.3 has the opposite sign; we do not claim convergence for that literal sign. The source's §3.4 p.10 also uses \(|B|\le qm\) even though its set \(B\) includes every residual tied at the quantile. These are printed-convention caveats, not needed assumptions for our geometric theorems. For completeness the sufficient inequality above gives convergence under either all-ties inclusion or tie-breaking to exactly \(\lceil qm\rceil\) indices: let \(e=x-x_*\), \(k_q=\lceil qm\rceil\) and \(s_\beta=\lfloor\beta m\rfloor\). For the \(k_q\)-th smallest residual \(Q\), at least \(m-k_q+1-s_\beta\) uncorrupted residuals have magnitude at least \(Q\), so \(Q\le \sigma_{\max}\|e\|/\sqrt{m-k_q+1-s_\beta}\). Sum the changes of squared error over all accepted indices before dividing by \(|B|\). Uncorrupted rows decrease that sum by at least \(\sigma_{q-\beta,\min}^2\|e\|^2\) (floor convention), since at least \(k_q-s_\beta\) of the accepted rows are uncorrupted. The total corrupted increase is at most \(2Q\sqrt{s_\beta}\,\sigma_{\max}\|e\|+s_\beta Q^2\), by Cauchy–Schwarz and the bound on accepted residuals. Therefore the change is negative by a uniform strictly positive multiple of \(\|e\|^2/|B|\) whenever the sufficient inequality above holds with the finite matrix ratio in place of \(J_{q-\beta}\): indeed \(m-k_q+1-s_\beta\ge m(1-q-\beta)\), and that source inequality includes the extra factor \(q/(q-\beta)>1\). Since \(|B|\le m\), this gives a uniform conditional contraction for all permitted corruptions and iterates. Thus the stated asymptotic sufficient guarantee applies to the intended projection update, with either quantile tie convention. No result for the incorrect literal sign is inferred.

For example the source's q=0.88, β=0.0056 satisfies the strict inequality. Indeed with α=q−β=.8744, the choice b=1.53 has \(P(|Z|\le b)<.87400<\alpha\) and \(E[Z^2 1_{\{|Z|\le b\}}]>.49524\), while the left side is <.4947. To verify these conservative numerical inequalities purely with rational computations, use \(3.14159<\pi<3.14160\) (hence \(2.50662<\sqrt{2\pi}<2.50664\)), write \(a=b^2/2=1.17045\), use the alternating series
\[
 P(|Z|\le b)=\frac{2b}{\sqrt{2\pi}}\sum_{j=0}^{\infty}
                 \frac{(-a)^j}{j!(2j+1)},\qquad
 E[Z^2 1_{\{|Z|\le b\}}]=P(|Z|\le b)-\frac{2b}{\sqrt{2\pi}}e^{-a}.
\]
The first terms of both alternating sums through j=12, with one next term bounding the remainder, imply
\[
 .87397<P(|Z|\le b)<.87400,\qquad
 .49524<E[Z^2 1_{\{|Z|\le b\}}]<.49530.
\]
These bounds have much more precision than the required strict comparison. For the rational left side use \(\beta/(1-q-\beta)=7/143\) and \(\sqrt{7/143}<.22126\) by squaring, so it is bounded by \((.88/.8744)(2(.22126)+7/143)<.4947\). Therefore this **existing sufficient** corruption guarantee is unconditional in the indicated asymptotic random setting. We make no assertion about the actual maximum corruption tolerated, which is the source's separate Question 1, or the random corruption threshold in Question 2.

## 6. Prior

[1] S. Steinerberger, *Quantile-based Random Kaczmarz for corrupted linear systems of equations*, Info. Inference 12(1) (2023), 448–465, DOI 10.1093/imaiai/iaab029, https://arxiv.org/abs/2107.05554 . Exact definition in §2.1, exact three geometric questions around (⋄) in §2.3 physical PDF p5, sufficient convergence theorem §2.2 and conditional numerical example physical p6. The original Gaussian guess and the algorithmic sufficient condition are fully credited.

[2] S. Steinerberger, *Some Open Problems*, last update March 31, 2026, §54 pp51–52, https://faculty.washington.edu/steinerb/openproblems.pdf . Exact universal upper-bound question and structured-versus-random extremality.

[3] J. Haddock, D. Needell, E. Rebrova, W. Swartworth, *Quantile-Based Iterative Methods for Corrupted Systems of Linear Equations*, SIAM J. Matrix Anal. Appl. 43(2) (2022), 605–637, DOI 10.1137/21M1429187 . Their cited Proposition 3.4 supplies a random lower estimate of order α^{3/2} sqrt(m/n); the present theorem identifies the exact leading constant and proves a universal matching upper. Gaussian coordinate limits, VC deviation, Hermite expansion and net concentration are standard prior tools. The new candidate contribution is the covariance truncation argument for uniform extremal upper bounds, combined with uniform slab concentration to establish the exact optimum and quantitative limit.

Conventional exact searches for “small subsingular values”, Steinerberger restricted singular value Gaussian optimal, and adjacent Quantile Kaczmarz works yielded the original problem and order lower results, not the exact universal constant proof. Independent direct World Research State screening returned zero on exact arXiv:2107.05554 and DOI 10.1093/imaiai/iaab029, and at “Steinerberger small subsingular values” and “Small Subsingular Values”; “restricted singular value Gaussian optimal” found one unrelated Gaussian barycenter record. Independent internal GitHub exact terms small subsingular, Steinerberger restricted singular, Quantile Kaczmarz Gaussian returned zero. These are provisional screens, not exhaustive proof of novelty. The initial result and the strengthened quantitative proof passed internal exact-version mathematical review; no external expert acceptance is claimed. The theorem concerns exact real row-normalized matrices and asymptotic spherical sampling, not hardware, implementation or practical corruption guarantees outside the existing sufficient theorem.

# Exact exponential condition-number rate of every rectangular contiguous Fourier block

Blake Stone — January 1, 2027

## Abstract

We determine the exact exponential rate of the condition number of a contiguous rectangular submatrix of the discrete Fourier transform, completing the unequal-aspect case of Barnett's question and the regime left unresolved by Shah and Urschel's recent sharp square-block theorem. If the limiting row and column fractions are \(0<\beta<\alpha<1\), then
\[
 \lim_{N\to\infty}\frac{\log\kappa_2(F_N)}{N}
 =\int_0^\beta\operatorname{artanh}
             \left(\frac{\cos(\pi\alpha/2)}{\cos(\pi u/2)}\right)\,du .
\]
The same formula holds for the smallest singular value exponent of the unitary-normalized block, and hence twice that value for the smallest eigenvalue exponent of its periodic prolate Gram matrix. The result is proved by selecting determinant-maximizing interpolation nodes from the actual sampled arc, obtaining the exact exponential norm ratio from their cardinal polynomials, and identifying their constrained logarithmic equilibrium measure. The explicit equilibrium density is an established result of Geronimo and Liechty, whose work on discrete Fourier extension we invoke and credit. Differentiating the potential integral gives the displayed elementary formula. The square case reduces to the known Shah–Urschel expression. We do not claim a sharp subexponential prefactor.

## 1. Statement and exact earlier questions

Let \(\Gamma_N=\{e^{2\pi i j/N}:j=0,\ldots,N-1\}\), and let \(F_N\) be a contiguous \(m_N\times n_N\) submatrix of the order-\(N\) DFT with entries \(e^{2\pi i jk/N}\), or the version normalized by \(N^{-1/2}\). Assume \(m_N/N\to\alpha,\ n_N/N\to\beta\), with \(0<\beta<\alpha<1\). The contiguous row and column sets may wrap around the period and depend on \(N\). Multiplication of rows and columns by unimodular scalars and their permutation remove the offsets, so singular values depend only on their cardinalities. Use the positive singular values in the condition number of a rectangular matrix. The block has full column rank, since any \(n_N\) of its distinct row nodes give a nonsingular Vandermonde matrix.

**Theorem 1.** Define
\[
 {\cal L}(\alpha,\beta)=\int_0^\beta
      \frac12\log\frac{\cos(\pi u/2)+\cos(\pi\alpha/2)}
                         {\cos(\pi u/2)-\cos(\pi\alpha/2)}\,du .       \tag{1}
\]
Then
\[
 \lim_{N\to\infty}N^{-1}\log\kappa_2(F_N)={\cal L}(\alpha,\beta).
                                                                    \tag{2}
\]
For the unitary normalization \(N^{-1/2}F_N\),
\[
 \lim_{N\to\infty} -N^{-1}\log\sigma_{\min}(N^{-1/2}F_N)
       ={\cal L}(\alpha,\beta).
                                                                    \tag{3}
\]
Here for clarity \(F_N\) in (3) denotes the unnormalized block. Its normalized \(n_N\times n_N\) Gram matrix has smallest eigenvalue exponent \(2{\cal L}(\alpha,\beta)\). Transposing gives the result for any strictly unequal fractions in \((0,1)\), taking \(\alpha\) to be the larger and \(\beta\) the smaller.

This answers the exact unequal-fraction problem SP-39 in the Open Problems in Numerical Linear Algebra catalogue (status checked December 30, 2026), based on Barnett [B], §5.3, and Shah–Urschel [SU]. Barnett's SIAM Review paper gives strong exponential lower bounds, not the exact general exponent; its §5.3 (arXiv v3 printed p.22) explicitly asks for that universal shape rate and an explanation of the spike near the square diagonal. Shah–Urschel [SU], v3, Corollaries 1.2–1.3 prove the sharp square-block rate and a general upper bound; their Remark 1.4, following equation (1.2), explicitly describes their bounds as loose for nonsquare submatrices and leaves a near-square approach open. Their Theorem 1.5 analyzes square Vandermonde-like matrices by logarithmic potentials, and Section 2 relates condition numbers to cardinal interpolation polynomials. These are relevant antecedents. The new step here is to choose an appropriate square interpolation set within the entire rectangular sample set and prove its asymptotics under the discrete upper density constraint. In the computation of that constrained equilibrium density we use the prior explicit formulas of Geronimo–Liechty [GL].

## 2. A finite interpolation identity up to polynomial factors

For brevity write \(m=m_N,n=n_N\). After a row rotation of all nodes (which amounts to harmless column phases), the contiguous sampling arc is centered at angle zero, with selected arc nodes
\[
 {\cal A}_N=\{e^{i\theta_j}:\theta_j=(2j-m+1)\pi/N,\ 0\le j<m\}.
\]
The full evaluation grid \({\cal G}_N\) is the same rotation of \(\Gamma_N\); all its spacings are \(2\pi/N\), and \({\cal A}_N\subset{\cal G}_N\). The endpoints of its sampled arc tend to \(\pm a\), where \(a=\pi\alpha\). Both sample and grid are invariant under complex conjugation. The rotation can depend on the parity of \(m\); this has no effect on any estimates.

For a polynomial \(p(z)=\sum_{k=0}^{n-1} c_kz^k\), discrete Parseval on \({\cal G}_N\) gives
\[
 N^{-1}\sum_{z\in{\cal G}_N}|p(z)|^2=\sum_{k=0}^{n-1}|c_k|^2
\]
since \(n\le N\). The normalized block maps \(c\) to the sample values divided by \(\sqrt N\). Hence its smallest singular value is positive and its reciprocal is the supremum, over nonzero polynomials of degree at most \(n-1\), of
\[
 \frac{\left(\sum_{{\cal G}_N}|p|^2\right)^{1/2}}
      {\left(\sum_{{\cal A}_N}|p|^2\right)^{1/2}}.
\]
Let
\[
 C_N=\max_{\substack{p\ne0\\\deg p\le n-1}}
             \frac{\max_{z\in{\cal G}_N}|p(z)|}
                  {\max_{z\in{\cal A}_N}|p(z)|}.
\]
The two supremal ratios differ by factors between \(m^{-1/2}\) and \(N^{1/2}\) by the elementary relation between maximum and Euclidean norms. Also the largest singular value of the normalized block lies between \(\sqrt{m/N}\) (first column) and 1 (Fourier unitarity). Consequently
\[
       \log\kappa_2(F_N)=\log C_N+O(\log N).                  \tag{4}
\]

Choose an \(n\)-element subset \(S_N\subset{\cal A}_N\) maximizing the absolute Vandermonde determinant, equivalently maximizing \(\prod_{\{z,w\}\subset S_N}|z-w|\); this is a discrete Fekete set, and exists by finiteness. Write its cardinal interpolation polynomials
\[
 L_{N,i}(z)=\prod_{w\in S_N,\ w\ne z_i}
                 \frac{z-w}{z_i-w},\qquad z_i\in S_N .
\]
Replacing \(z_i\) by any unselected sample point in the determinant shows
\(\max_{z\in{\cal A}_N}|L_{N,i}(z)|=1\). For selected points this also follows from the cardinal property. In particular no arbitrary choice of square sample set would suffice for the following bound; determinant maximization supplies precisely the needed control on every unused row.

Interpolation at \(S_N\) gives \(p(z)=\sum_i p(z_i)L_{N,i}(z)\) for all polynomials in question. Therefore if
\(D_N=\max_{i,z\in{\cal G}_N}|L_{N,i}(z)|\), this identity gives \(C_N\le nD_N\); each cardinal polynomial is itself an admissible test giving \(C_N\ge D_N\). Thus
\[
              \log\kappa_2(F_N)=\log D_N+O(\log N).          \tag{5}
\]
This controls the rectangular problem by a single determinant-maximizing square set; there is no combinatorial factor from summing over all square subsets. We need only find the sharp exponential size of its cardinal polynomials.

## 3. Constrained equilibrium of the selected nodes

Put
\[
  \mu_N=N^{-1}\sum_{z\in S_N}\delta_z,\qquad
  \sigma_N=N^{-1}\sum_{z\in{\cal A}_N}\delta_z.
\]
The measures are on the unit circle, of masses tending to \(\beta,\alpha\). In angle coordinates \(\sigma_N\) tends weakly to
\(\sigma=(2\pi)^{-1}\mathbf1_{[-a,a]}(\theta)\,d\theta\).
Every subsequential weak limit \(\mu\) of \(\mu_N\) has mass \(\beta\), with \(0\le\mu\le\sigma\) since \(\mu_N\le\sigma_N\).

We justify that these weak limits are precisely the unique maximizer of the continuous log-energy
\[
 I(\mu)=\iint\log|z-w|\,d\mu(z)\,d\mu(w),\qquad
             0\le\mu\le\sigma,\quad \mu(\mathbb T)=\beta .   \tag{6}
\]
All feasible measures have bounded densities in angles, so the logarithmic singularity is integrable in (6).

### 3.1. Uniform control of the discrete logarithmic singularity

For any subset \(S\subset{\cal G}_N\) and any \(z\in{\cal G}_N\), set
\[
 U_{N,S}^*(z)=N^{-1}\sum_{w\in S,\ w\ne z}\log|z-w|.
\]
Let \(K_H(z,w)=\max\{\log|z-w|,-H\}\) for \(H>0\), assigning the diagonal value \(-H\). This is a continuous kernel on \(\mathbb T^2\).

The number of full grid points \(w\ne z\) of circular distance at most \(\delta\) from \(z\) is at most \(C(N\delta+1)\). More quantitatively, for the \(k\)-th point on either side of \(z\) at angular distance \(2\pi k/N\le\pi\), its chord distance is \(2\sin(\pi k/N)\ge4k/N\) (the sine concavity bound on \([0,\pi/2]\)). Thus for \(0<\delta<1/2\) we have the bound, uniform over \(S,z,N\),
\[
  N^{-1}\sum_{\substack{w\in S,\ w\ne z\\ |w-z|<\delta}}
       |\log|w-z||\le C\delta(1+|\log\delta|)
                           + C\frac{\log(N+1)}{N}.          \tag{7}
\]
For example bound the left by two sums of \(\log(N/(4k))/N\) for \(1\le k\le\lfloor C N\delta\rfloor\), use the integral comparison for \(\log x\) or \(\sum_{k\le M}\log k\ge M\log M-M\), and absorb roundoff by \(C\log(N+1)/N\). If the index bound is zero the sum is empty. Bounds with larger fixed constants hold uniformly for every shift of the grid.

For the continuous measures dominated by \(\sigma\), the same small-ball integral is bounded by \(C\delta(1+|\log\delta|)\), uniformly over centers on the entire circle, by direct integration of the logarithm in angle. Therefore replacing the log kernel by \(K_H\) in each potential incurs an error tending to zero as \(H\to\infty\), uniformly for discrete grid centers in the ordered limit \(N\to\infty\), then \(H\to\infty\). The omitted diagonal contributes at most \(H/N\). Summing (7) additionally over all selected grid centers and dividing by \(N\) proves the same statement for the off-diagonal energies.

If \(\mu_N\to\mu\) weakly along a subsequence, then \(K_H\) gives uniform convergence of the associated potentials on the circle for each fixed \(H\): the kernel is uniformly continuous, and a finite net in the first variable reduces this assertion to weak convergence of integrals against finitely many continuous functions. It also gives convergence of the double integrals by weak convergence of product measures or by the same finite-net argument. Removing the cutoff as above proves
\[
 \begin{split}
 &\sup_{z\in{\cal G}_N}|U_{N,S_N}^*(z)-U_\mu(z)|\to0,\quad
        U_\mu(z)=\int\log|z-w|\,d\mu(w),\\
 &N^{-2}\sum_{\substack{z,w\in S_N\\z\ne w}}\log|z-w|
                  \longrightarrow I(\mu).                 
 \end{split}\tag{8}
\]
It also proves continuity of \(U_\mu\) on the circle via uniform convergence of the clipped continuous potentials. These are uniform lattice estimates, not an interchange of a weak limit with an unbounded diagonal logarithm without justification.

### 3.2. Recovery of every admissible continuous measure

For every fixed feasible \(\nu\) from (6) construct \(n_N\)-element sets \(T_N\subset{\cal A}_N\) with \(N^{-1}\sum_{z\in T_N}\delta_z\to\nu\). Partition angles into cells of length \(2\pi/N\) centered at each grid point. The cells of the available arc points form a contiguous angle interval of length \(2\pi m_N/N\) converging to \([-a,a]\). Because \(\nu\) has density at most \(1/(2\pi)\), the mass outside these cells tends to zero. For each available cell let \(q_j=N\nu(\mathrm{cell}_j)\in[0,1]\) (the precise assignment of cell boundaries is immaterial). Select its center if
\[
 \left\lfloor\sum_{k\le j}q_k\right\rfloor
       -\left\lfloor\sum_{k<j}q_k\right\rfloor=1 .
\]
This deterministic selection is a subset, its cumulative count differs from the desired cumulative cell mass in units of \(1/N\) by at most \(1/N\), and its total size is \(\beta N+o(N)\). Spatial cell diameters tend to zero. The cumulative discrepancy bound proves weak convergence to \(\nu\), for example first for step functions on finitely many angle intervals and then by uniform approximation for continuous test functions. To reach exactly \(n_N=\beta N+o(N)\), add or remove \(o(N)\) distinct available points. There is enough room because \(0<\beta<\alpha\). The perturbation of the normalized measure is \(o(1)\) in total variation, preserving weak convergence. All sets remain subsets of the same separated lattice, so the energy convergence (8) holds for this sequence as well.

### 3.3. Maximization and uniqueness

The determinant choice maximizes the left off-diagonal energy in (8) at each \(N\), since that energy is twice its logarithm divided by \(N^2\). Comparing against the recovery sets proves \(I(\mu)\ge I(\nu)\) for every feasible \(\nu\). Existence follows from a subsequential limit, and uniqueness, also part of the known theorem [GL], can be seen directly. For a signed difference \(\eta\) of two feasible measures of the same mass, with bounded densities,
\[
  I(\eta)=-\sum_{k=1}^{\infty}\frac{|\int e^{ik\theta}d\eta|^2}{k}\le0,
\]
with equality only for \(\eta=0\). This is the Fourier series of
\(\log|1-e^{i\theta}|=-\sum_{k\ge1}\cos(k\theta)/k\) in \(L^2\) on the circle; bounded densities suffice to pass to the convolution integrals, or one can use its Abel regularizations and \(L^2\) convergence. The zero Fourier mode of the signed difference is zero by equal mass, and if every nonzero Fourier mode is zero the measure vanishes by density of trigonometric polynomials. This gives strict concavity on the feasible set because
\(I((\mu+\nu)/2)=[I(\mu)+I(\nu)]/2-I(\mu-\nu)/4\).
The unique maximizing measure is denoted \(\mu_{\alpha,\beta}\). Hence the whole sequence \(\mu_N\) converges weakly to it and the first convergence of (8) holds without extracting subsequences. It is symmetric under \(\theta\mapsto-\theta\) by uniqueness and symmetry of (6).

## 4. Exact exponential size of the cardinal polynomials

We recall precisely the relevant constrained equilibrium theorem of Geronimo–Liechty [GL]. They minimize the negative of our log-energy on probability measures in an arc \([-a,a]\) with cap \(\xi/(2\pi)\), where \(\xi> \pi/a\) (their \(\xi=m/M\), full root count divided by degree parameter). For our mass \(\beta\), set \(\xi=1/\beta\), apply their result to \(\mu_{\alpha,\beta}/\beta\), and multiply back by \(\beta\). Their Proposition 2.1, equations (2.14)–(2.16), gives
\[
 \frac{d\mu_{\alpha,\beta}}{d\theta}=w_{\alpha,\beta}(\theta)=
 \begin{cases}
 \displaystyle\frac{1}{\pi^2}
  \arctan\!\left(\frac{\sqrt2\tan(\pi\beta/2)\cos(\theta/2)}
                           {\sqrt{\cos\theta-\cos b}}\right),
                       & |\theta|<b,\\[6pt]
 \displaystyle\frac1{2\pi},&b\le|\theta|\le a,\\
 0,&|\theta|>a,
 \end{cases}                                                    \tag{9}
\]
\[
        \cos b=\cos a+(1+\cos a)\tan^2(\pi\beta/2).
                                                                    \tag{10}
\]
Here \(0<b<a<\pi\), because \(\tan(\pi\beta/2)<\tan(a/2)\) and the added term in (10) is strictly positive. The central band \((-b,b)\) has strictly positive density strictly below the cap \(1/(2\pi)\). Their equilibrium conditions (2.13), and multiplier formula in Proposition 2.2, imply that the potential \(U(\theta)=U_{\mu_{\alpha,\beta}}(e^{i\theta})\) is constant on this band, and is everywhere at least that band value on the support of the selected measure. In our normalization let
\[
                      \ell=U(0).                            \tag{11}
\]
No new result about the constrained density itself is claimed.

For each \(N\), let \(\widetilde U_N(z)=U_{N,S_N}^*(z)\), and \(d_N=\min_{z_i\in S_N}\widetilde U_N(z_i)\). We claim
\[
                            d_N\to\ell.                      \tag{12}
\]
For an upper bound, the limiting selected measure has positive density on a neighborhood of 0. For any fixed sufficiently small interval there are selected nodes in it for all large \(N\) by weak convergence (use an open subinterval of positive mass). Thus there is a sequence of selected nodes tending to angle 0. Uniform convergence in (8) gives \(\limsup d_N\le\ell\). For the lower bound use either the potential minimum on the entire chosen arc from [GL] or the following discrete determinant comparison, which also prevents exceptional isolated selected points from being missed. The unselected measures \(\sigma_N-\mu_N\) converge weakly to \(\sigma-\mu_{\alpha,\beta}\), which has positive density on the band. Hence choose unselected available nodes \(z_N\to 1\). The cardinal bound on available nodes gives for every selected \(z_i\)
\[
 0\ge N^{-1}\log|L_{N,i}(z_N)|
   =\widetilde U_N(z_N)-\widetilde U_N(z_i)
                          -N^{-1}\log|z_N-z_i|.
\]
The final term has absolute value \(O(\log N/N)\), uniformly over distinct grid points by lattice separation. Therefore \(\widetilde U_N(z_i)\ge\widetilde U_N(z_N)-O(\log N/N)\). As \(\widetilde U_N(z_N)\to\ell\), this proves (12). This reasoning uses the nonempty central band for strictly unequal fractions.

Outside the sampled arc \({\cal A}_N\), all grid points are unselected, and the same uniform formula gives
\[
 \max_{i,z\in{\cal G}_N\setminus{\cal A}_N}
         N^{-1}\log|L_{N,i}(z)|
 = \max_{z\in{\cal G}_N\setminus{\cal A}_N}\widetilde U_N(z)
                           -d_N+ O(\log N/N).               \tag{13}
\]
The error is uniform over the finite maxima. The limit of the first maximum on the right equals \(\max_{\theta\in[a,2\pi-a]}U(\theta)\), since the grid is dense, the complementary sampled intervals converge to that arc, and \(U\) is continuous. On the open complementary interval the second derivative in \(\theta\) of \(\log|e^{i\theta}-e^{i\phi}|\) is
\(-\frac14\csc^2((\theta-\phi)/2)\), strictly negative. Differentiation under the integral is justified on compact subintervals separated from the support. Thus \(U\) is strictly concave there and, by equality of the measure with its reflection, symmetric about \(\pi\). Its maximum on the closed complementary arc is \(U(\pi)\). On the sampled arc the cardinal polynomials have maximum one exactly, so (12)–(13) imply
\[
          \lim_{N\to\infty}N^{-1}\log D_N
                       =\max\{0,U(\pi)-U(0)\}.
\]
The second branch is strictly positive: alternatively the admissible polynomial \(p(z)=(z-1)^{n_N-1}\) gives full-grid/sampled maximum norm ratio with logarithm per \(N\) tending to
\(\beta\log(1/\sin(a/2))>0\), since the full-grid maximum tends in its base to 2 and the sampled maximum base to \(2\sin(a/2)<2\). Use \(D_N\ge C_N/n_N\). Therefore
\[
 \lim_{N\to\infty}N^{-1}\log\kappa_2(F_N)
 = U(\pi)-U(0)
 =\int_{-a}^a \log|\cot(\theta/2)|\,w_{\alpha,\beta}(\theta)\,d\theta .
                                                                    \tag{14}
\]
This already computes the rate using an explicit constrained density. The integral is finite by the bounded density and logarithmic integrability at zero; the endpoints are strictly away from \(\pm\pi\).

## 5. Elementary evaluation as a one-dimensional integral in the aspect fraction

Fix \(a=\pi\alpha\), and write \(A=\sin(a/2)\). Introduce a running width fraction \(v\in(0,\alpha)\),
\[
   t=\tan(\pi v/2),\quad B(v)^2=A^2-(1-A^2)t^2,\quad
                      s=\sin(|\theta|/2).
\]
The central band in (9) is exactly \(s<B(v)\), and on that band
\[
 w_{\alpha,v}(\theta)=\pi^{-2}
 \arctan\left(\frac{t\sqrt{1-s^2}}{\sqrt{B(v)^2-s^2}}\right).
\]
At fixed \(|\theta|<a\), this is continuous in \(v\) up to its saturation at \(1/(2\pi)\), where it remains constant. At \(v=0\) its pointwise limit is zero away from the endpoint null set. A direct derivative in its unsaturated range gives
\[
       \partial_v w_{\alpha,v}(\theta)
            =\frac1{2\pi}
              \frac{\sqrt{1-s^2}}{\sqrt{B(v)^2-s^2}}.        \tag{15}
\]
Indeed the derivative of the arctangent with respect to \(t\) is
\(\sqrt{1-s^2}/[(1+t^2)\sqrt{B(v)^2-s^2}]\); \(dt/dv=(\pi/2)(1+t^2)\). After saturation set the derivative to zero. At the band endpoint for a fixed \(\theta\ne\pm a\), this formula has at most an integrable inverse square-root singularity in \(v\) (if saturation occurs at \(v>0\), \(dB^2/dv<0\)); at \(v=0\) the derivative is finite for \(|\theta|<a\). So the pointwise function is the integral of (15) from zero, including the constant saturated part. The value at any isolated exceptional endpoint has no effect. We can integrate this derivative against \(\log|\cot(\theta/2)|\): the integrals of its absolute weighting are finite by Tonelli, bounded by \((2\pi)^{-1}\int_{-a}^a|\log|\cot(\theta/2)||\,d\theta\) because the integrated derivative up to \(\beta\) is the bounded density. Consequently Fubini justifies writing (14) as the integral from \(v=0\) to \(\beta\) of its density derivative.

Change variable \(s=\sin(|\theta|/2)\), using symmetry and \(d|\theta|=2\,ds/\sqrt{1-s^2}\). For \(0<v<\beta\) the derivative of the weighted integral is
\[
 \begin{aligned}
 J(B)&=\frac{2}{\pi}\int_0^B
         \frac{\log(\sqrt{1-s^2}/s)}{\sqrt{B^2-s^2}}\,ds\\
 &=\frac{2}{\pi}\int_0^{\pi/2}
       \log\left(\frac{\sqrt{1-B^2\sin^2\phi}}{B\sin\phi}\right)d\phi\\
 &=\log\left(\frac{1+\sqrt{1-B^2}}{B}\right)
  =\operatorname{artanh}(\sqrt{1-B^2}).                     
 \end{aligned}\tag{16}
\]
For the elementary integral, use
\(\int_0^{\pi/2}\log\sin\phi\,d\phi=-(\pi/2)\log2\) and
\(\int_0^{\pi/2}\log(1-B^2\sin^2\phi)\,d\phi
      =\pi\log[(1+\sqrt{1-B^2})/2]\).
The second identity follows, for example, by factoring \(1-B^2\sin^2\phi=
(1+\sqrt{1-B^2})^2|1+q e^{2i\phi}|^2/4\), where
\(q=(1-\sqrt{1-B^2})/(1+\sqrt{1-B^2})\in(0,1)\); the mean log modulus vanishes by the absolutely convergent logarithmic power series, whose cosine integrals on \([0,\pi/2]\) are zero. The first identity follows using \(\sin(2\phi)=2\sin\phi\cos\phi\) and reflection. Finally
\[
        \sqrt{1-B(v)^2}
              =\frac{\cos(a/2)}{\cos(\pi v/2)}.
\]
Substituting into (16) and integrating over \(v\in(0,\beta)\) yields exactly (1). This proves Theorem 1 fully, including existence of the limit for all sequences of sizes with the given limiting fractions.

## 6. Checks, boundaries, and scope

Expression (1) is strictly positive, real analytic on \(0<\beta<\alpha<1\), and strictly increasing and strictly convex in the smaller width fraction \(\beta\) at fixed \(\alpha\); it strictly decreases in \(\alpha\) at fixed \(\beta\). These statements follow directly from the displayed positive smooth integrand and its monotonicities. In the narrow-column limit, at fixed \(\alpha\),
\[
 {\cal L}(\alpha,\beta)=\beta\log\cot(\pi\alpha/4)+O_\alpha(\beta^3),
 \qquad \beta\downarrow0,
\]
since the derivative at zero is \(\operatorname{artanh}(\cos(\pi\alpha/2))=\log\cot(\pi\alpha/4)\) and the even smooth integrand has zero first derivative in \(u\) at 0.

At the square boundary \(\beta\uparrow\alpha\), the explicit densities in (9) tend pointwise almost everywhere to \(1/(2\pi)\) on \([-a,a]\), as \(b\downarrow0\), and are uniformly bounded by this cap. Dominated convergence in (14) therefore gives
\[
 \lim_{\beta\uparrow\alpha}{\cal L}(\alpha,\beta)
       =\frac{1}{2\pi}\int_{-a}^{a}\log|\cot(\theta/2)|\,d\theta
       =\frac{2}{\pi}\int_0^{\pi\alpha/2}\log\cot\phi\,d\phi,
\]
exactly the established square rate [SU, Corollary 1.2]. Thus the unequal-fraction formula has the expected continuous boundary value, including \(2G/\pi\) at \(\alpha=1/2\). This also explains the near-diagonal spike asked about in [B, §5.3]: putting \(\varepsilon=\alpha-\beta\downarrow0\) at fixed \(\alpha\), direct expansion of the integrand in (1) gives
\[
 {\cal L}(\alpha,\alpha)-{\cal L}(\alpha,\alpha-\varepsilon)
 =\frac{\varepsilon}{2}\left[\log\frac1\varepsilon+1+
               \log\frac{4\cot(\pi\alpha/2)}{\pi}\right]+O_\alpha(\varepsilon^2).
\]
Indeed at \(u=\alpha-h\), the denominator in the logarithm is \((\pi/2)\sin(\pi\alpha/2)h+O(h^2)\) and the numerator is \(2\cos(\pi\alpha/2)+O(h)\), so integration from \(h=0\) to \(\varepsilon\) gives the formula. The exact rate has a logarithmically divergent slope transverse to the diagonal at fixed larger fraction. We do not re-claim the square theorem or its sharper logarithmic prefactor. For general strictly unequal fractions no sharp prefactor, finite-\(N\) remainder, or singular-vector shape is obtained by the weak-limit proof. Our method and result are specific to contiguous columns and contiguous sample rows, with positive fixed aspect fractions; arbitrary disconnected row sets may require different constrained equilibrium measures.

The smallest normalized singular value result (3) follows from (4), or from the largest normalized singular value bound between \(\sqrt{m_N/N}\) and 1 and the condition number ratio. The Gram matrix identity gives its squared smallest singular value, giving the precise factor two. No claim about stochastic Fourier matrices is made.

## References and priority

[B] A. H. Barnett, *How exponentially ill-conditioned are contiguous submatrices of the Fourier matrix?*, SIAM Review 64 (2022), 105–131, DOI 10.1137/20M1336837, arXiv:2004.09643v3, https://arxiv.org/abs/2004.09643 . Section 5.3 (arXiv v3 printed p.22) explicitly asks for the universal shape exponent and sudden near-square spike; earlier results prove lower bounds and the symmetry. The author established exponential scaling, complement and transpose symmetries, and explicit lower bounds without a complete rate formula for the fixed rectangular shape.

[SU] R. Shah and J. Urschel, *On the exponential rate of the condition number of Fourier submatrices and Vandermonde matrices*, arXiv:2604.15135v3 (April 29, 2026), https://arxiv.org/html/2604.15135v3 . Actual Corollaries 1.2–1.3, Remark 1.4 after equation (1.2), Theorem 1.5 and Section 2. Their sharp square result, general upper bound and square logarithmic-potential/cardinal-polynomial framework are directly credited. The actual Remark 1.4 still says their nonsquare bounds are loose and leaves a possible approach based on square submatrices for later work.

[GL] J. S. Geronimo and K. Liechty, *The Fourier extension method and discrete orthogonal polynomials on an arc of the circle*, Advances in Mathematics 365 (2020), 107064; arXiv:1901.03453v2, https://arxiv.org/pdf/1901.03453v2 . Actual Propositions 2.1–2.2, equations (2.10)–(2.17), give the constrained equilibrium problem, its probability density and multiplier, used explicitly in our Section 4. Propositions 2.8–2.9 give strong discrete orthogonal polynomial and norm asymptotics; these are related prior information, and we make no claim that the equilibrium density or its potential analysis is new. We derive the exact rectangular operator norm using determinant-maximizing cardinal interpolation and elementary weak energy convergence rather than importing a stronger Riemann–Hilbert asymptotic or asserting a new first relationship between Fourier extension and orthogonal polynomials.

[NLA] Open Problems in Numerical Linear Algebra, SP-39, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-39/README.md . Explicit statement: unequal fixed limiting fractions, existence and value of normalized log condition number. Status checked December 30, 2026 by the catalogue.

Targeted primary searches for exact rectangular Fourier condition exponent, constrained arc equilibrium and explicit asymptotics located [B], [SU] and [GL] as the closest sources, with the square theorem and equilibrium density credited. Raw WRS (14,045) and AIRR (5,021) exact ID/name/rectangular Fourier and discrete Fekete searches returned zero matches; own repository exact IDs 2604.15135 and 1901.03453 returned zero. No matching full strict unequal-fraction condition exponent or integral (1) was located. This is a bounded priority check, not a claim that every component of the method is novel.

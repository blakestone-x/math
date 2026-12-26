# Independent challenge to local sparsity adaptation

26 December 2026. I find the claim plausible and obtain a proof. Only the true law needs the local cardinality restriction. Neither separation nor a bound on the number of fitted atoms is required. A useful simplification is an exact interpolation polynomial for a whole cluster, avoiding conditioning on its smallest internal gap. Here and below \(d,K,c,M,q,\beta,\gamma\) are fixed, \(K\ge1\), \(c,M,q,\beta>0\), \(0\le\gamma<1/2\). Constants may depend on them.

## A reduction to finite-frequency Fourier data

Use Euclidean norms in the square-root coordinate and the sum norm on rates. Equivalent fixed-dimensional norms change only constants. Let \(H_\mu\) be the law of \(Y_i=S_i\sqrt{\lambda_i}\) with independent fair signs and \(\lambda\sim\mu\). Then \(Y^{\circ2}=\lambda\) and \(|Y|^2=\|\lambda\|_1\). By the classical noncentral chi-square identity, randomizing a Poisson count \(X_i\) into an independent fair sign times \(\sqrt{\mathrm{Gamma}(X_i+1/2,1)}\) gives the conditional law of \(Y_i+Z_i\), with \(Z_i\) independent centered Gaussian of variance \(1/2\). The identity follows by the Poisson sum for the Laplace transform of the squared output, which gives
\((1+s)^{-1/2}\exp(-\lambda_i s/(1+s))\).
The coordinates are conditionally independent. Consequently, for any law \(\nu\),
\[
 |\widehat H_\mu(t)-\widehat H_\nu(t)|
      \le e^{|t|^2/4}\|P_\mu-P_\nu\|_{\rm TV}.
\]
Here the TV norm is the full variation norm. Take \(R=(\log n)^{1/(1-2\gamma)}\) and \(F=b_0\sqrt{\log n}=b_0R^{1/2-\gamma}\) with \(b_0>0\) fixed and small. The unrestricted NPMLE satisfies
\[
 \mathbb E\|P_\mu-P_\nu\|_{\rm TV}\le C n^{-\kappa},
 \qquad
 \mathbb E H_\nu\{|y|\ge t\}\le C t^{-2q},\quad t\ge1,
\]
using the existing multivariate likelihood bounds, with some \(\kappa>0\) depending on the tail and dimension. So for \(b_0^2/4<\kappa/2\),
\[
 \mathbb E\sup_{|t|\le F}
      |\widehat H_\mu(t)-\widehat H_\nu(t)|
           \le C n^{-\kappa/2}=O_D(R^{-D})\quad\text{for every fixed }D.
 \tag{1}
\]
The choice of \(b_0\) is made only in the proof. The following argument applies to any estimator with the two displayed likelihood consequences.

Use \(H=H_\mu\), \(G=H_\nu\). Call a test frequency-limited to \(f\) if it is the Fourier transform of a finite complex measure supported on \(\{|t|\le f\}\). Its coefficient norm below refers to the variation of such a representing measure. Products add the frequency limits and multiply the coefficient norm bounds. A test of frequency limit \(F\) and coefficient norm \(R^{O(1)}\) has integral discrepancy \(O_D(R^{-D})\) in expected absolute value for every fixed \(D\), by (1). The same holds jointly for polynomially many such tests by summing the bounds. The tests below are constructed using only the true support.

## Local certificates on a separated set

For any finite set \(\Lambda\subset\mathbb R^d\) with separation at least \(A\) for a sufficiently large constant \(A=A_d\), there exists \(p_\Lambda\) with frequency limit two, \(0\le p_\Lambda\le1\), vanishing on \(\Lambda\), and
\[
    p_\Lambda(y)\ \ge\ c_d \min(1,\operatorname{dist}(y,\Lambda)^2),
    \qquad \|p_\Lambda\|_{\rm coeff}\le C_d(1+|\Lambda|).
 \tag{2}
\]
For the empty set use 1. Take a smooth, even, radial probability weight \(w\) supported in the unit ball, positive on its interior. Set \(v_y(t)=e^{it\cdot y}\) in \(L^2(w)\) and take \(p_\Lambda(y)\) to be the squared distance of \(v_y\) from the complex span of the \(v_s,\ s\in\Lambda\). The Gram matrix has diagonal one and off-diagonal entries \(\widehat w(s-s')\). Uniform packing and rapid decay make every absolute off-diagonal row sum smaller than \(1/2\) as \(A\) grows. The inverse has absolute row sums at most 2. The projection formula writes \(1-p_\Lambda\) as the quadratic form of that inverse on the correlations \(\widehat w(y-s)\). This gives the frequency limit and coefficient bound in (2), and also a Lipschitz bound independent of cardinality by taking distances in the Hilbert space.

For completeness, fix a unit direction \(u\). At a site \(s\), the derivative \(i(t\cdot u)v_s\) is orthogonal to \(v_s\) by evenness, has norm bounded below uniformly by positivity, and has squared sum of correlations with all the other \(v_{s'}\) tending uniformly to zero as \(A\) grows, by rapid decay of the gradient and packing. Its projection onto the span therefore has arbitrarily small norm. The second derivative in the Hilbert norm is at most one. A Taylor bound proves (2) for \(|y-s|\le r_d\) with some fixed \(r_d>0\). For larger distances, at most one site is within \(A/3\). Its correlation has modulus at most \(\sup_{|z|\ge r_d}|\widehat w(z)|<1\), while the squared sum of other correlations is uniformly small by packing. The inverse Gram norm is \(1+o(1)\) as \(A\) grows. This proves the remaining bound. The estimates use only cardinality-independent constants.

## Geometry of the local restriction

Put \(J=2^d K\), \(h=F/(8J^2)\) and \(\rho=b\sqrt R\) with \(b>0\) sufficiently small after \(A,d,J,b_0,c,\gamma\). The signed root support
\(\mathcal S=\operatorname{supp} H\cap\{|y|\le\rho\}\)
has at most \(J\) elements in each ball of radius \(A/h\) centered at any of its elements. In fact,
\[
 \|z^{\circ2}-y^{\circ2}\|_1\le(2|y|+|z-y|)|z-y|.
\]
Dividing the right side at \(|z-y|=A/h\) by \((1+|y|^2)^\gamma\) gives at most
\(C(A/h)(1+\rho)^{1-2\gamma}+C(A/h)^2\).
The limsup as \(R\to\infty\) tends to zero with \(b\). Each rate vector has at most \(2^d\) signed roots, proving the claim including points near coordinate hyperplanes. In particular \(\mathcal S\) has polynomially many elements by packing. Greedy coloring gives \(J\) colors with same-color separation at least \(A/h\).

For any subset \(U\subset\mathcal S\), apply (2) on the scaled points \(h s\) of each color and evaluate the product at \(hy\). The resulting \(P_U\) is between zero and one, has frequency limit \(2Jh\), polynomial coefficient norm, vanishes on \(U\), and satisfies
\[
       P_U(y)\ \ge\ c_* \min(1,h\operatorname{dist}(y,U))^{2J}.
 \tag{3}
\]
The chosen constants are uniform over subsets. This is a continuous version of the product step for Rayleigh-regular positive sources in Morgenshtern and Candès.

## A single localization and precise matching

Choose a nonnegative Schwartz probability density \(k\) with Fourier support in the unit ball, for example the squared modulus of an inverse Fourier transform of a smooth compactly supported function of half the bandwidth, suitably normalized. Put \(k_B(y)=B^d k(By)\). Use the test
\[
                 w_R=\mathbf1_{\{|y|\le\rho/2\}}*k_{F/4}.
\]
It lies between zero and one, has frequency limit \(F/4\) and polynomial coefficient norm by Fourier inversion. It is \(1+O_D(R^{-D})\) on \(|y|\le\rho/4\) and \(O_D(R^{-D})\) on \(|y|\ge\rho\) for every \(D\), since \(F\rho\) grows as a positive power of \(R\). Put \(H_0=w_R H\), \(G_0=w_R G\), keeping them as subprobabilities. Their expected discarded masses are \(O(R^{-q})\). The true weighted mass outside \(\mathcal S\) is \(O_D(R^{-D})\). Using \(w_RP_{\mathcal S}\) in (1) and then (3) shows
\[
 \mathbb E\int\min(1,h\operatorname{dist}(y,\mathcal S))^{2J}\,dG_0(y)
               =O_D(R^{-D})\quad\text{for every fixed }D.
 \tag{4}
\]
For large \(R\) the true tail bound ensures \(\mathcal S\ne\emptyset\). Project \(G_0\) to nearest points of \(\mathcal S\) using a fixed tie-breaking order and write \(\widetilde G_0\) for the projection. By (4), for any tests of polynomial sup norm and polynomial Lipschitz constants, the expected absolute discrepancy arising from this projection is \(O_D(R^{-D})\). Indeed use the common bound \(R^{O(1)}\min(1,h\,\operatorname{dist})\) and Hölder's inequality. This argument is uniform over all tests with such bounds.

Choose any fixed large \(D_1\), let \(\tau=R^{-D_1}\), and join any two sites in \(\mathcal S\) at distance less than \(\tau/h\). Each component \(C\) has at most \(J\) points, since \(J+1\) connected points would have \(J+1\) sites within \(J\tau/h<A/h\) of one of them. Its diameter is at most \(J\tau/h\), and its external gap is at least \(\tau/h\). Put
\[
 P=P_{\mathcal S\setminus C},\qquad
 Q_C(y)=1-\prod_{s\in C}\left(1-\frac{P(y)}{P(s)}\right).
\]
This gives *exactly* one on \(C\) and zero on \(\mathcal S\setminus C\). The denominators are at least \(c_*\tau^{2J}\) by (3). Consequently \(Q_C\) has frequency limit at most \(2J^2h=F/4\) and coefficient norm at most \(R^{O(1)}\) for fixed \(D_1\), uniformly in \(C\). Its supremum and Lipschitz bounds are polynomial as well by its Fourier representation. This proves
\[
 \mathbb E\sum_C |H_0(C)-\widetilde G_0(C)|=O_D(R^{-D})\quad
                             \text{for every fixed }D .
\]
Use \(w_R Q_C\) in (1), (4) for the projection and the small mass of \(H_0\) off the sites. There are only polynomially many components. The construction allows arbitrarily small internal gaps without increasing the norm beyond a fixed polynomial.

Within each component match the smaller of these two masses to the corresponding original weighted fitted mass, restricting that fitted mass to the appropriate nearest-site cells. This is an ordinary subcoupling and does not normalize by a possibly tiny block without multiplying back by the matched mass. Drop matched pairs for which the fitted point has distance more than \(\tau/h\) from the sites. Their expected total mass is \(O_D(R^{-D})\) by (4). The surviving matched points have root distance at most \((J+1)\tau/h\), so that their rate vectors have distance at most \(C\rho\tau/h\). Since \(D_1\) can be chosen arbitrarily large, this is smaller than any prescribed fixed negative power of \(R\). The two remaining root measures \(H_1,G_1\) have equal mass with expectation \(O(R^{-q})\), since the initial localization discarded only that much, and the unmatched weighted mass is smaller than every fixed power. Thus the clipped upper estimate follows immediately. Couplings here can be chosen by the finite partitions, proportional splitting and normalized products, with zero terms omitted. For the statistical application the sample space is countable.

## Power cost of the unmatched remainder

For \(q>\beta\) each unmatched root measure \(A=H_1,G_1\) satisfies
\[
 \mathbb E\int |y|^\beta\,dA(y)
       \le C R^{\beta/2-q}.
\]
Use the expected mass bound below \(\sqrt R\) and the inherited tail bound above. The frequency discrepancy of these remainders on \(|t|\le F\) has expected supremum at most
\[
      C n^{-\kappa/2}+C F\tau/h
            \le C n^{-\kappa/2}+C R^{-D_1}
\]
by (1) and the matched root distances. Convolve each remainder with \(k_F\). Coupling \(y\) to \(y+U/F\), \(U\sim k\), and squaring coordinates costs at most
\[
 C_\beta \left(F^{-\beta}\mathbb E\int|y|^\beta\,dA(y)
                    + F^{-2\beta}\mathbb E A(\mathbb R^d)\right)
        \lesssim R^{\gamma\beta-q}.
\]
This uses \(\|(y+u)^{\circ2}-y^{\circ2}\|_1\le 2|y||u|+|u|^2\). The two convolved densities differ in expected supremum by at most \(C F^d (n^{-\kappa/2}+R^{-D_1})\), by Fourier inversion. They still have expected tail \(O(t^{-2q})\) for \(t\ge1\) by a union bound and rapid kernel decay. Match their common part exactly and couple remaining equal masses arbitrarily. The expected cost after squaring is bounded up to a constant by the weighted integral of the absolute density difference with weight \(|y|^{2\beta}\). Splitting at \(|y|=R^B\) gives
\[
 C R^{B(d+2\beta)} F^d(n^{-\kappa/2}+R^{-D_1})
         + C R^{-2B(q-\beta)}.
\]
Choose \(B>q/(2(q-\beta))\), then \(D_1>B(d+2\beta)+d+q+1\), increasing it also for the desired matched displacement costs. The expression is \(O(R^{-q})\). Gluing the couplings of these equal finite measures and using the fixed power inequality for sums proves the full upper estimate. The argument uses fixed-dimensional constants only.

## Testing the lower rates

A block can be placed on the first coordinate axis. Take \(U=A_0R\) with \(A_0\) large, spacing \(s=C_0 U^\gamma\) with \(C_0>1+2c\,3^\gamma\), and \(m=\lfloor\epsilon U^{1-2\gamma}\rfloor\) with \(\epsilon>0\) small. Use the \(m+1\) sites \(U+js,\ 0\le j\le m\) in \([U,2U]\) and the atom 0. Here first choose \(\epsilon\) so \(ms\le U\), also for \(\gamma=0\). For sufficiently large \(U\), any ball as in the question hitting a site of this block has center norm at most \(3U\), since its radius grows sublinearly, and its radius is at most \(c(1+3U)^\gamma\). Thus by strict slack in \(C_0\) it cannot hit two block points, or a block point and zero. Both alternatives satisfy even \(K=1\).

Take the even and odd parts of the binomial weights \(2^{1-m}\binom mj\) as two probability laws on this block. Give each law overall weight \(\alpha=C_1 U^{-q}\) and the common atom at zero the remaining mass. Taking \(C_1\le M2^{-q}\) ensures the weak tail. The prior clipped separation is at least \(\alpha\), and the power separation at least \(\alpha s^\beta\), since every block site lies that far from any site in the other support. With \(r=1-z,\ |z|\le1\), their count generating function difference is
\[
 \alpha 2^{1-m} e^{-Ur}(1-e^{-sr})^m .
\]
Since \(\Re r\ge |r|^2/2\) and \(|1-e^{-sr}|\le s|r|\), its modulus is at most
\[
 2\alpha \sup_{t\ge0} e^{-Ut^2/2}(s t/2)^m
       =2\alpha \left(\frac{s^2m}{4eU}\right)^{m/2}
       \le 2\alpha\,2^{-m}
\]
after decreasing \(\epsilon\). Summing Cauchy's coefficient bound up to \(4U\) and using a Poisson upper-tail bound after this gives count TV \(O(U 2^{-m}+e^{-c_2 U})\). Fixing \(A_0\) large enough after the other constants makes the product observations indistinguishable, since \(m\asymp A_0^{1-2\gamma}\log n\). The two-point argument, taking roots for powers greater than one before using the triangle inequality, gives the stated lower bounds. Total variation risk is bounded below by a positive constant even on unknown singleton laws with rates in \((0,1)\). For each sample the expected output measure of a randomized rule has countably many atoms. The sample space is countable, so a true rate can be chosen outside all these sets, giving full variation discrepancy with probability one.

## Independent checks and assumptions

* The rate \(R^{\gamma\beta-q}\) comes from transporting the high residual of mass \(O(R^{-q})\) by root displacement \(O(1/F)\). Charging that residual its whole \(\beta\)-moment would give a weaker rate. A direct transport proof must handle this step.
* Only the low support is colored. A test vanishing there may have a polynomially small contribution from more remote true sites, which would be too large after dividing by small denominators. The common spatial localization \(w_R\) makes that contribution smaller than every fixed inverse power while keeping all tests inside the observed frequency ball.
* The normalization in \(Q_C\) uses separation **between** components only. In particular residual configurations with two true sites at distance \(e^{-n}\) have no unfavorable small denominator.
* The count and mass bounds are for fixed \(K,d\). The constants and admissible \(b\) can become very poor as these quantities grow or \(\gamma\) tends to \(1/2\). The proof gives no uniform transition at that endpoint.
* The estimator is unrestricted. All use of the true support and tail parameters occurs after the estimator has been fitted. Uniformity over supports follows from bounds for \(J,d\), not any known atom locations, lower mass or finite ambient range.

## Literature and overlap

I checked arXiv combinations around Rayleigh regularity, positive sources, cluster super-resolution, separation, Wasserstein recovery, prior demixing and NPMLE adaptation, supplemented by Crossref bibliographic queries. I read the cited theorem or relevant context in primary preprints. These findings supplement poisson-literature.md and lattice-prob.md.

1. Veniamin I. Morgenshtern and Emmanuel J. Candès, [*Super-Resolution of Positive Sources: the Discrete Setup*](https://arxiv.org/abs/1504.00717), [DOI](https://doi.org/10.1137/15M1016552). This is the closest proof antecedent. Definition 1 is a partition into separated subsets. Theorem 1 treats nonnegative grid sources in one and two dimensions. Section 4.1.2, Lemma 2 gives the quadratic single-color certificate. Section 4.1.3, (35)–(37), explicitly multiplies those certificates after dividing the frequency budget, obtaining a distance-to-support lower bound with exponent \(2r\) for \(r\) colors. The draft should cite this argument prominently if it uses the analogous product. Their discrete-resolution TV guarantee has a grid-dependent penalty. In our calculation, there is no assumed fine grid and no minimum spacing within colors before we construct the partition. Clusters are matched at a chosen transport tolerance.
2. Veniamin I. Morgenshtern, [*Super-Resolution of Positive Sources on an Arbitrarily Fine Grid*](https://arxiv.org/abs/2005.06756), [DOI](https://doi.org/10.1007/s00041-021-09888-1). Theorem 1 uses Rayleigh regularity on the low-resolution scale and requires separation by at least twice the designated high-resolution length. Loss is measured after high-resolution smoothing. Section 2.2.6 discusses gridless extensions. This is close to the classification of low sites, but the desired result allows arbitrarily small true gaps compared with every prescribed target length.
3. Armin Eftekhari, Tamir Bendory and Gongguo Tang, [*Stable Super-Resolution of Images: A Theoretical Study*](https://arxiv.org/abs/1805.09513), prove generalized Wasserstein stability for nonnegative two-dimensional images via separated sparse approximations. Bakytzhan Kurmanbek and Elina Robeva, [*Multivariate Super-Resolution without Separation*](https://arxiv.org/abs/2210.09979), Theorems 2.2 and 3.7, extend a Tchebychev-system approach. The exact case assumes a bound on the number of sources and enough measurements per dimension. Their noisy theorem includes an approximating configuration and a separation parameter. They also use two families of certificates controlling error near and away from support.
4. Mathias Hockmann and Stefan Kunis, [*Sparse super resolution is Lipschitz continuous*](https://arxiv.org/abs/2108.11925), especially Theorem 3.18, study low-pass inversion in Wasserstein-one between separated sparse configurations. Ping Liu and Habib Ammari, [*Super-resolution of positive near-colliding point sources*](https://arxiv.org/abs/2212.00536), Theorem 2.3, analyze amplitude and location errors for a near-collision model with intracluster spacings and lower amplitude conditions. These are important related stability questions. Here there is no assumed sparse fitted configuration and we do not try to recover individual unresolved internal labels.
5. Clarice Poon, Nicolas Keriven and Gabriel Peyré, [*The geometry of off-the-grid compressed sensing*](https://arxiv.org/abs/1802.08464), study separation in the intrinsic Fisher geometry of the measurement model and BLASSO stability. The Poisson square-root coordinate is consistent with that general viewpoint. The exact statistical channel used here is the classical noncentral chi-square mixture, e.g. Ludwig Baringhaus and Rudolf Grübel, [*Mixture representations of noncentral distributions*](https://arxiv.org/abs/2206.10236), (1)–(3).
6. Yan Zhang and Stanislav Volgushev, [*Adaptivity of the NPMLE to finitely discrete mixing distributions in Gaussian/Poisson mixtures*](https://arxiv.org/abs/2604.12087), Section 2.5, Corollary 2.3, treat a fixed compact parameter space with finite true support and constants depending on that prior including separation. Jake Soloff, Adityanand Guntuboyina and Bodhisattva Sen, [*Multivariate, Heteroscedastic Empirical Bayes via Nonparametric Maximum Likelihood*](https://arxiv.org/abs/2109.03466), Theorems 11 and 13 of v2, discuss Gaussian Wasserstein demixing and the special case of a point mass. These adaptation results are more informative in fixed low-complexity examples. They do not provide a uniform rate for the unbounded local-cardinality class.
7. Yanjun Han, Yandi Shen and Yihong Wu, [*Self-regularization and structural adaptation of NPMLE for Gaussian mixture models in all dimensions*](https://arxiv.org/abs/2610.40566), Theorem 1.2, concern fitted support cardinality for a fixed finitely supported Gaussian mixing distribution. Shayan Hundrieser and Tudor Manole, [*Minimax Optimality of the NPMLE for Gaussian Mixtures in Hellinger Distance*](https://arxiv.org/abs/2610.30109), concern mixture-density Hellinger loss, as does the Poisson local result of Han, Martínez León and Qian, [arXiv 2612.29396](https://arxiv.org/abs/2612.29396), Theorem 1.3. None is a prior transport theorem of the proposed form.

I found no precise matching result for the weak-tail, unbounded, locally sparse Poisson rate model with unknown locations and unrestricted likelihood estimation. The main overlap is methodological, especially the positive certificate product in items 1–2. The transfer to signed roots, use of a high-accuracy single localization in an unbounded model, exact cluster test and residual matched transport identify how the present proof goes beyond those tools. This is a qualified search, not a worldwide priority determination.

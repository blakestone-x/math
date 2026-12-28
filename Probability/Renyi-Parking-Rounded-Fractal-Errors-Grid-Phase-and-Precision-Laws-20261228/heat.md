# What the whole list curve does and does not determine

Internal review and supplementary arguments, 28 December 2026. These are proposed mathematical proofs. The notation follows Sections 1–2 of the manuscript. The rank increments are $D_j$, the limiting profile is a nonnegative nonincreasing $Q\in L^2(0,\infty)$, and
$$
 d_j(c)=\int_0^\infty Q(t)e^{-ct}(ct)^j/j!\,dt,\qquad
 R_Q(c)=\frac{c\sum_{j\ge0} d_j(c)^2}{\|Q\|_2^2}.
$$

## Audit of the recovery identity

I find no substantive error in either the flat-channel theorem or the heat profile corollary.

* All conditional products are well defined for almost all mark clouds. For each fixed time the sum of the posterior exceedance probabilities has finite expectation $1/t$. Countably many rational times and monotonicity suffice for all times. Scores sum to one because the rate process gives a unique winner almost surely.
* On any finite restriction the history optimizer is the normalized squared conditional mean of the square root densities. Projection bounds all joint actions from above. The mean cost of completing unseen positions by empties is bounded by the discarded integral of $1-C_y$, which tends to zero. A priori arbitrary conditional actions therefore cannot increase the infinite-product value.
* For $v_R=\pi_y((0,R])/R$, the contraction bound $\|v_R\|_2^2\le1/R$ and $\|v-v_R\|_2=o(\sqrt I)$ imply $I\to0$ in the iterated limit. At each fixed tolerance the squared mass of $v$ above that tolerance is negligible compared with $I$. This validates the quadratic approximation to $H-C$. The scalar integral $\int\sqrt r\,e^{-rt/2}dr=\sqrt{2\pi}t^{-3/2}$ gives exactly $\pi/(2\tau^2)$ after squaring, integrating and halving.
* Variance of the competitor product at time $t$ equals $e^{-2/t}(e^{J(t)}-1)$, with $J(t)\le1/t$. Its square root and $\|\psi(t)\|_2\le Ct^{-1}\sqrt{J(t/2)}$ give the claimed $O(I)$ in the joint mean-square norm by Campbell and Minkowski. No independence of the different win scores is used. Sorting finite sequences padded by zeros is contractive in Euclidean norm. Truncation gives the same assertion for infinite nonnegative square-summable sequences. The positive weight process has the image intensity of $v$ under $\mu$, allowing atoms and an arbitrarily large mass near zero. If it has infinite zero mass, omitting zero marks and padding the finite positive part causes no difficulty.
* In polar coordinates the planar heat kernel with time $1/4$ has prefactor $1/\pi$. Changing to squared radii introduces two factors $1/2$. The angular integral contributes $4\pi^2 I_0(2\sqrt{st})$, giving the stated transform with prefactor $\pi$. With $\|F\|_2^2=\pi I$ all constants in the ratio cancel. The Laguerre basis normalization is correct, including the factor $2c$ in the inverse formula.
* Universal realizability works for $\eta,N\to\infty$. In particular the remaining bin channel has density of the unassigned fraction divided by its bin mass, pointwise at most $2/M$. Tags give exactly $c_n\,dt$ in the emitted part. The tail cutoff and height cutoff can be increased arbitrarily slowly, giving the required $L^2$ convergence and preserving monotonicity. The necessary condition for fixed scales below makes the scope of this construction precise.

## 1. The exact restriction for prescribed scales

If $\eta\to\infty$ and $N$ is prescribed, the nonzero decreasing nonnegative profile $Q\in L^2$ is realizable by some sequence of flat channels exactly when
$$
 \int_0^\infty Q(t)\,dt\le \liminf N
$$
in the extended sense. In particular when $N\to\infty$ there is no additional restriction. For necessity take any fixed $R$ and replace $v$ by $v_R$ as above. By contraction of decreasing rearrangement on $L^2$, the corresponding profile $\eta v_R^*((\eta/N)t)$ differs from $Q_n$ by $o(1)$ in $L^2$. Its integral is $N$, since $\int v_R\,d\mu=1$. Fatou along a subsequence attaining the liminf proves necessity.

For sufficiency when $\int Q<\infty$, use bounded monotone truncations $\widetilde Q_n$ of compact support increasing to $Q$, with height $o(\eta)$. Multiply them by $\min(1,(1-\epsilon_n)N/\int \widetilde Q_n)$ for $\epsilon_n\downarrow0$. This multiplier tends to one. The derivative-free tag construction of Section 2 of the manuscript still applies. At least $\epsilon_n$ of each rate remains for the residual bins. Use width $M=(1+\eta N)^2/\epsilon_n$ so the bins have masses at least $(1+\eta N)^2$. This proves the same norm bounds since $N$ is bounded below away from zero. The case of nonintegrable $Q$ has $N\to\infty$ and uses the original construction. This proves sufficiency.

## 2. Exact inversion with no uniform stability

For any fixed $c>0$ and any integer $J\ge1$ there are nonnegative decreasing profiles $Q_\epsilon$ supported in $[0,1]$ with identical first $J$ increments and identical integral, such that $\|Q_\epsilon\|_2^2\to\infty$. Moreover their **complete** increment sequences converge in $\ell^1$ to those of a bounded reference profile. Thus even a small aggregate error on all list increments need not give any control on the leading history coefficient. The construction allows exact equality on any prescribed finite set of increments.

Take $Q_0(t)=(1-t)_+$. On an interval strictly inside $(0,1)$ the functions $1,P_0(ct),\ldots,P_{J-1}(ct)$ are linearly independent. Indeed a nonzero constant cannot equal an exponential times a polynomial on an open interval. Therefore there are $J+1$ interior sampling points with invertible evaluation matrix, and hence smooth bumps $\phi_k$ supported near them with invertible matrix of integrals against the same functions. Set
$$
 Q_\epsilon(t)=Q_0(t)+\epsilon^{-3/4}\mathbf1_{(0,\epsilon)}(t)
                             +\sum_{k=0}^{J} a_k(\epsilon)\phi_k(t).
$$
Choose the coefficients to cancel the moments of the spike on these $J+1$ functions. They are $O(\epsilon^{1/4})$ since the matrix is fixed and invertible. Positivity and monotonicity persist for small $\epsilon$, because the smooth perturbation is supported on an interior compact set where $Q_0$ is strictly positive with derivative $-1$, and the spike is decreasing. The spike contributes $\epsilon^{-1/2}$ in squared norm. On the other hand,
$$
 \sum_{j\ge0}|d_j(Q_\epsilon;c)-d_j(Q_0;c)|
 \le\|Q_\epsilon-Q_0\|_1=O(\epsilon^{1/4})
$$
by the Poisson partition of unity. Each such profile is realizable by Section 2 of the manuscript. They are bounded individually but have no common height bound. This last distinction is essential.

## 3. One full list is more informative than every quadratic heat value together

There exist two smooth, positive, strictly decreasing, integrable profiles with equal norm, equal integral and **identical $R_Q(c)$ for every $c>0$**, yet different $d_0(c)$ for every $c>0$. This is a sign ambiguity in recovering a real radial function from the modulus of its Fourier transform. In contrast the full list increments at any one ratio determine the profile by the Laguerre expansion.

Here is an explicit construction in Fourier variables with angular-frequency normalization. Put
$$
 A(t)=\int_1^2 \left(\frac{\sin(at)}{at}\right)^6 da,\qquad
 g(t)=\int_t^\infty s A(s)\,ds.
$$
There are positive constant lower and upper bounds for $(1+t)^6 A(t)$. Indeed on a bounded interval $A$ is continuous and positive. At large $t$ use the integral of $\sin^6$ over $[t,2t]$ and $1\le a\le2$. Consequently $g(t)\asymp(1+t)^{-4}$ and $-g'(t)\asymp t(1+t)^{-6}$.

The Fourier transform of $A(|x|)$ on the plane is supported on $|\xi|\le12$. To see this, $\sin(a|x|)/(a|x|)$ is the characteristic function of the projection of the uniform probability on the radius-$a$ sphere in $\mathbb R^3$ onto the first two coordinates, by direct spherical integration. The sixth power uses six independent copies. Integration in $a$ preserves the support bound. Since $\nabla g(|x|)=-x A(|x|)$, differentiation in frequency preserves this bound for $\widehat{g(|\cdot|)}$ too. More precisely each $\xi_j\widehat g$ is supported there in distributions, so $\widehat g$ vanishes outside the disk.

Let $h$ be a real radial Schwartz function whose Fourier transform is a nonnegative nonzero smooth radial bump supported on $13<|\xi|<14$. Then $h'(0)=0$, and both $|h(t)|/g(t)$ and $|h'(t)|/(-g'(t))$ are bounded for $t>0$ by smoothness and rapid decay. For small $\epsilon>0$,
$$
 Q_\pm(t)=g(\sqrt t)\pm\epsilon h(\sqrt t)
$$
are positive and strictly decreasing. The profiles are smooth at $t=0$ by even analyticity in the radius. Their squared norms agree by disjoint frequency supports and their integrals agree since $\widehat h(0)=0$. The Fourier moduli of their radial functions agree pointwise, giving equality of all $R(c)$. But
$$
 d_0(Q_+;c)-d_0(Q_-;c)=\frac{2\epsilon}{\pi}
       \int_{\mathbb R^2} h(|x|)e^{-c|x|^2}\,dx>0
$$
for every $c>0$ by strict positivity of the Gaussian transform. Disjoint additional annuli with sufficiently rapidly decaying coefficients give arbitrary finite families of such sign choices.

The compact support case differs. If two nonzero compactly supported profiles have the same norm and all $R(c)$, uniqueness of Laplace transforms applied to squared radial frequency shows equality of their Fourier moduli. Their radial transforms restricted to a coordinate axis are real entire functions. Equality of their squares forces equality up to a global sign by analyticity. Positivity at zero selects the positive sign. The same argument applies with exponential decay in the radius, using an analytic strip.

## 4. Exact endpoint rates of the heat curve

At the low end, for any nonnegative $Q\in L^2$,
$$
 \lim_{c\downarrow0} R_Q(c)/c =
                 \frac{(\int Q)^2}{\|Q\|_2^2},
$$
allowing infinity. This follows from the $d_0$ term and monotone convergence for the lower bound and $\sum d_j=\int Q$ for the finite upper bound.

At the high end, for bounded decreasing profiles, write $\Delta Q(t)=Q(t-)-Q(t+)$ for the jump size. Then
$$
 \boxed{\quad\lim_{c\to\infty}\sqrt c\,(1-R_Q(c))
     =\frac{\sum_{t>0}\sqrt t\,(\Delta Q(t))^2}
             {\sqrt{\pi}\,\|Q\|_2^2}.\quad}
$$
Thus this coefficient detects exactly the jumps of the profile, even in the presence of a continuous singular part. Let $f(x)=Q(|x|^2)$ and write $f$ as the positive Stieltjes mixture $\int\mathbf1_{\{|x|<r\}}\,\rho(dr)$ where $\rho$ is the decrement measure of $Q(r^2)$. The identity holds almost everywhere. For a translation by $z$, integrate the products of the differences for radii $r,s$. The product vanishes for $|r-s|>|z|$ and its absolute integral is at most $4\min(r,s)|z|$ by slicing the disks parallel to $z$. For equal radii the integral divided by $|z|$ tends to $4r$, by the same slicing. The dominating function is integrable since
$$
 \iint\min(r,s)\rho(dr)\rho(ds)=\int_0^\infty Q(t^2)^2dt<\infty.
$$
Boundedness is used near zero and square integrability at infinity. Dominated convergence gives the limiting squared translation norm divided by $|z|$ as $4\sum_r r \rho(\{r\})^2$. The heat loss is half the mean squared translation under the density $(c/\pi)e^{-c|z|^2}$, divided by $\|f\|_2^2=\pi\|Q\|_2^2$. The mean radius is $\sqrt\pi/(2\sqrt c)$, proving the formula.

For comparison,
$$
 \lim_{c\to\infty}c(1-R_Q(c))
   =\frac{\int_0^\infty t|Q'(t)|^2dt}{\|Q\|_2^2}
$$
for locally absolutely continuous $Q$ on $(0,\infty)$, with infinity allowed. The limit is infinite when the radial function has no square-integrable weak gradient. This follows from the Fourier representation by monotone convergence and the radial gradient formula. The usual extension across the origin in the finite energy case also follows by radial integration by parts on annuli since $t^{1/2}Q(t)\to0$ at zero for decreasing square-integrable $Q$.

## 5. A sharper endpoint for the actual critical camera profiles

For the critical and onset sequences in the list and precision theorem of the manuscript, take $\eta\to\infty$ and $c_n=\eta/N\to0$. Use any of the admitted subsequences with profile $Q$. Then
$$
 \frac{\pi\sum_j D_j^2}{2\tau^2G}
 \sim \frac{d_*^2}{\|Q\|_2^2}\ c_n\log^2(1/c_n),
 \qquad
 R_Q(c)\sim \frac{d_*^2}{\|Q\|_2^2}\ c\log^2(1/c)
       \quad (c\downarrow0).
$$
These are separate relative statements. The additive heat approximation by itself does not imply the first relative equivalent.

For the first, set $U=\log(1/c_n)\to\infty$. The small-list law gives $D_1\sim d_* U/N$ while for each fixed $j\ge2$ both $\mathcal S_j$ and $\mathcal S_{j-1}$ have the same leading equivalent, hence $D_j=o(U/N)$. The upper bound by signal bands in Note C, Section 4, with $x=U+\log j$, gives $\mathcal S_j\le C(1+U+\log j)/N$ uniformly in $j$ including large arguments. The threshold error there is $O(1/N)$ and the insertion probability is bounded by the same expression. Since $D_j\le\mathcal S_j/j$, dominated convergence with summable majorant $C(1+\log j)^2/j^2$ proves
$$
 \sum_j D_j^2\sim D_1^2\sim d_*^2 U^2/N^2.
$$
Use the history limit for $G$. In particular the entire leading quadratic rank statistic at this end comes from the first guess.

For the second claim fix any limiting camera profile $Q$ and any positive numbers $c_l\downarrow0$. In the Poisson model one can vary $\eta$ while preserving $a,B,n,\theta$, since $\lambda/\eta$ is held fixed and the grid phase is a parameter. For each fixed $c_l$, use $\eta=c_l N$ on an arbitrarily late element of the defining subsequence. By the finite positive ratio conclusion choose that element so late that $\eta\ge l$, the indices increase, and the aggregate ratio differs from $R_Q(c_l)$ by at most $c_l\log^2(1/c_l)/l$. The resulting diagonal obeys the first result with the same profile since the rearranged $z_i$ with masses $Nm_i$ are unchanged by varying $\eta$ this way. This proves the second claim along any sequence.

A related consequence is
$$
 \int_0^x Q(t)\,dt\sim d_*\log x\qquad (x\to\infty).
$$
For any $x_l\to\infty$ use $\eta=N^2$ and $K=\lfloor N x_l\rfloor$ at a sufficiently late element of the defining sequence. For each fixed $x_l$ the macro corollary gives $N\mathcal S_K$ within $1/l$ of the displayed integral. Require also $N\ge l(1+\log x_l)$. The small-list law along the diagonal gives exactly the claimed equivalent. In particular these camera profiles are never integrable, though their square is integrable. None of the diagonal arguments assert interchange of arbitrary street approximations beyond their proved range.


## 6. An exact criterion using the first two limiting ranks

This is a possible further consequence of the recovery identity for any decreasing profile. It gives another proof of the limiting-camera equivalent above and a borderline regime in which every bounded set of ranks loses all the quadratic mass. Write
$$
 A(x)=\int_0^x Q(t)\,dt,\qquad
 H(x)=\int_x^\infty Q(t)^2\,dt.
$$
The ratio $d_1(c)/d_0(c)$ has a limit $\alpha$ as $c\downarrow0$ **if and only if** $A$ is regularly varying at infinity with index $\alpha$, meaning $A(zx)/A(x)\to z^\alpha$ at every fixed $z>0$. The only possible range is $0\le\alpha\le1/2$. At every such index,
$$
 d_0(c)\sim\Gamma(1+\alpha) A(1/c),\qquad
 d_j(c)/d_0(c)\to (\alpha)_j/j!
$$
where $(\alpha)_j$ is the rising factorial with $(\alpha)_0=1$.

Indeed $d_1(c)/d_0(c)=-c(\log d_0(c))'$, so a ratio limit gives $d_0(zc)/d_0(c)\to z^{-\alpha}$ upon integration. Under probability weight $e^{-ct}Q(t)\,dt/d_0(c)$, the variable $ct$ has Laplace transform $d_0((1+s)c)/d_0(c)\to (1+s)^{-\alpha}$. Hence it converges weakly to Gamma$(\alpha,1)$, interpreted as the unit point mass at zero when $\alpha=0$. Integrating $e^u\mathbf1_{\{u\le z\}}$ gives $A(z/c)/d_0(c)\to z^\alpha/\Gamma(1+\alpha)$ for $z>0$. Positivity and $A(x)\le\|Q\|_2\sqrt x$ bound the index, since a ratio limit with larger index contradicts this bound along powers of two.

Conversely, for regularly varying $A$, integrating by parts gives
$$
 \frac{d_j(c)}{A(1/c)}=-\int_0^\infty
      \frac{A(u/c)}{A(1/c)}P_j'(u)\,du.
$$
For any $\beta>\alpha$, the ratio inside is bounded by $C_\beta(1+u^\beta)$ for small $c$, by iterating $A(2x)\le2^\beta A(x)$ and using monotonicity. Dominated convergence gives the asserted limits, integrating $-u^\alpha P_j'(u)$, including the boundary at zero for $\alpha=0$.

For $0\le\alpha<1/2$, the normalized vector $d_j(c)/d_0(c)$ converges in $\ell^2$ and
$$
 \boxed{R_Q(c)\sim\frac{\Gamma(1+\alpha)^2\Gamma(1-2\alpha)}
                 {\Gamma(1-\alpha)^2\|Q\|_2^2}\ c A(1/c)^2 .}
$$
In fact the fraction of quadratic mass due to the very first guess tends to $\Gamma(1-\alpha)^2/\Gamma(1-2\alpha)$. To prove domination let $T_{j+1}$ be the $(j+1)$st unit-rate Poisson epoch. Then $\sum_{k=0}^j d_k(c)=\mathbb E A(T_{j+1}/c)$. Monotonicity of $Q$ gives decreasing $d_j(c)=\mathbb E Q(T_{j+1}/c)/c$. Using $\alpha<\beta<1/2$ in the previous bound and Jensen gives $d_j(c)/d_0(c)\le C(j+1)^{\beta-1}$. Sum the limit squares by Gauss's identity or integrate the series for $(1-t)^{-\alpha}$ against Beta$(\alpha,1-\alpha)$ and use the beta integral. At index zero the sum is simply one. Consequently
$$
 \frac{d_0(c)^2}{\sum_{j\ge0}d_j(c)^2}\to1
     \quad\Longleftrightarrow\quad A\text{ is slowly varying}.
$$
The reverse implication in this last equivalence uses that first-rank domination forces $d_1/d_0\to0$.

At $\alpha=1/2$, all fixed ranks together carry a vanishing fraction in the sense that every fixed finite block does. The precise substitute equivalent is
$$
 \boxed{R_Q(c)\sim \frac{H(1/c)}{\|Q\|_2^2}.}
$$
Here $xQ(x)/A(x)\to1/2$ by bounding $Q(x)$ between the average of $Q$ on $[x,(1+\epsilon)x]$ and that on $[(1-\epsilon)x,x]$ and then sending $\epsilon\to0$. Thus $Q$ varies regularly with index $-1/2$. For any fixed $z>1$,
$$
 \frac{H(x)-H(zx)}{xQ(x)^2}
     =\int_1^z (Q(tx)/Q(x))^2\,dt\ \to\ \log z .
$$
Since $z$ may be arbitrarily large, $H(x)/(xQ(x)^2)\to\infty$ and $H$ is slowly varying. In particular $cA(1/c)^2=o(H(1/c))$. Split $Q$ at $1/c$. The lower part contributes at most $c A(1/c)^2$ to the squared transform norm $c\sum d_j^2$ by the $\ell^1$ bound, and the upper part at most $H(1/c)$ by contraction. The triangle inequality proves the upper equivalent bound. For a lower bound, for every $\epsilon>0$ choose $J$ large enough that $\mathbb P(T_{j+1}\le(1+\epsilon)(j+1))\ge1-\epsilon$ for $j\ge J$. By monotonicity
$$
 c\sum_{j\ge J}d_j(c)^2\ge
 \frac{(1-\epsilon)^2}{1+\epsilon}
 H((1+\epsilon)(J+1)/c)
$$
by integral comparison. Slow variation and then $\epsilon\downarrow0$ finish. For example $Q(t)=(t+e)^{-1/2}/\log(t+e)$ gives $H(x)=1/\log(x+e)$, so $R_Q(c)\sim1/\log(1/c)$ despite $d_1(c)/d_0(c)\to1/2$ and $c d_0(c)^2=O(1/\log^2(1/c))$.

The ratio criterion is a direct application of the classical Laplace–Stieltjes regular variation theorem. The rank fractions and their borderline tail form are consequences in this model. No separate priority claim is needed.


## 7. Literature and scope of the claim

I checked public mathematical literature via Crossref, zbMATH Open, HAL metadata, OpenAlex, arXiv and journal PDFs. The following distinctions matter.

* The operator
$$
  T_cQ(s)=c\sum_{j\ge0}P_j(cs)\int_0^\infty Q(t)P_j(ct)\,dt
$$
is the classical **Szász–Durrmeyer operator** with the integer approximation parameter extended to a positive real number. See V. Gupta and G. S. Srivastava, ‘Saturation theorem for Szász-Durrmeyer operators’, Demonstratio Mathematica 29 (1996), 7–16, [DOI](https://doi.org/10.1515/dema-1996-0103), exact formula in [zbMATH review](https://zbmath.org/927854). I verified the identical formula in T. Świderski, ‘Inverse theorem for the Szász-Durrmeyer operators’, Rev. Anal. Numér. Théor. Approx. 38 (2009), 182–190, [DOI](https://doi.org/10.33993/jnaat382-914), [PDF, p. 182, operator $L_n$](https://ictp.acad.ro/jnaat/journal/article/download/2009-vol38-no2-art9/Swiderski-pdf). That paper notes a connection with boundary problems and cites Świderski (2003), [DOI](https://doi.org/10.1515/dema-2003-0213) and E. Wachnicki, ‘On a Gauss-Weierstrass generalized integral’ (2000), [zbMATH](https://zbmath.org/1619723), classified under the heat equation. The exact historical attribution varies across sources, so this note makes no attribution of priority for the operator. The radial heat representation is also the standard squared Bessel transition of dimension two. Its generator in the coordinate $s=|x|^2$ with heat time parametrized by $1/c$ is $s\partial_{ss}+\partial_s$.
* The mixed Poisson projection formula is known. See F. Roueff and T. Rydén, ‘Nonparametric estimation of mixing densities for discrete distributions’, Ann. Statist. 33 (2005), 2066–2108, [DOI](https://doi.org/10.1214/009053605000000381), [full paper](https://arxiv.org/abs/math/0602217). I verified Section 5.1, equations (29)–(31) and their following display, together with Appendix A.4. They write orthonormal functions as triangular sums of count probabilities with coefficients equal to the monomial coefficients of orthonormal polynomials against $e^{-2t}dt$ divided by $1/j!$ in the Poisson case. Thus $q_k(t)=\sqrt2 L_k(2t)$ gives exactly $\sqrt2\binom kj(-2)^j$ up to an irrelevant row sign. The extra factor $\sqrt c$ comes by dilation. Taking population frequencies and Parseval gives the formula in the manuscript for an integrable normalized mixing density. The manuscript also covers nonintegrable $L^2$ profiles. Related statistical estimation work is F. Comte and V. Genon-Catalot, ‘Adaptive Laguerre density estimation for mixed Poisson models’ (2015), [DOI](https://doi.org/10.1214/15-EJS1028), [HAL](https://hal.science/hal-00848158v2). I checked its metadata and abstract. The two main PDF locations for that item did not return a readable full text.
* The high-$c$ jump expression is a radial instance of a known heat characterization. See M. Miranda Jr., D. Pallara, F. Paronetto and M. Preunkert, ‘Short-time heat flow and functions of bounded variation in $\mathbb R^N$’, [DOI](https://doi.org/10.5802/afst.1142), [PDF](https://www.numdam.org/item/AFST_2007_6_16_1_125_0.pdf). I checked Theorem 4.3, page 143, with $u=v$ and time $1/(4c)$. The direct disk proof in this note uses just boundedness and decreasing $L^2$ for $Q$, allowing nonintegrable tails in the plane.
* The regular variation equivalence uses standard Karamata theory, e.g. N. H. Bingham, C. M. Goldie and J. L. Teugels, [Regular Variation](https://doi.org/10.1017/CBO9780511721434). The necessary estimates in this note are proved directly.
* I found no prior source among those checked for the **posterior recovery reduction** connecting mean optimal ranked winner scores and optimal history affinity, or its application to the rounded Cantor camera. The operator, the heat semigroup, and the inversion technique are all classical tools. None of these searches can prove absence of a prior result under other names.

# Large-modulus roots of every fixed power of the Eulerian triangle

Let \(P_{n,r}(x)=\sum_k(A^r)(n,k)x^k\) be row \(n\) of the ordinary Eulerian matrix power, and \(Q_{n,r}(y)=y^nP_{n,r}(1/y)\). This extends the [square's coupled saddle](coupled-saddle-gap.md). At a collision of more than two saddle factors, the correct local model is a real-rooted polynomial evolved by the backward heat operator.

**Theorem.** Fix any positive integer \(r\). For all sufficiently large \(n\), every zero of \(P_{n,r}\) of modulus at least \(e^{4\sqrt n}\) is simple, real, and negative. More precisely, for every fixed \(K>0\), all zeros of \(Q_{n,r}\) in
\[
 e^{-K\sqrt{n\log n}}\le |y|\le e^{-4\sqrt n}
\]
are simple negative, and a uniform moving version of the [previous fixed-rank extreme-root formula](edges.tex) controls the roots at even smaller \(|y|\). This is an exterior statement; except for the separate square proof, it does not assert complete real-rootedness.

## 1. The reversed multivariate model

The exact coefficient of \(y^d\) in \(Q_{n,r}\), for \(d<n\), is the sum over \(\sum_i\ell_i=d\) of
\(\prod_{i=1}^r A(n-\sum_{j<i}\ell_j,\ell_i+1)\). Fix \(4\sqrt n\le v\le K\sqrt{n\log n}\). Write \(y=e^{-v}w\) and set
\[
 \Phi(\mathbf x)=\sum_{i=1}^r\left(n-\sum_{j<i}x_j\right)\log(x_i+1)-v\sum_{i=1}^r x_i .
\]
Its critical equations are
\[
 x_i+1=\frac{n-\sum_{j<i}x_j}{v+\sum_{j>i}\log(x_j+1)} .
\]
They have a solution with every \(x_i+1=(1+o(1))n/v\), uniformly in \(v\). Indeed the right sides map the box \(x_i+1\in[n/(2v),2n/v]\) strictly inside itself for large \(n\), and their row sums of absolute derivatives are \(O_r(1/v)\), so this map is a contraction. Round the coordinates to integers \(L_i\). Put \(a_i=\ell_i-L_i\), \(N_i=n-\sum_{j<i}L_j\), \(\delta_i=(L_i+1)^{-1}\), and \(\delta=v/n\). Define the one-dimensional factors
\[
 F_i(w)=\sum_{a_i\ge-L_i} f_{i,a_i} w^{a_i},
 \qquad f_{i,a}=\left(1+\frac{a}{L_i+1}\right)^{N_i}
 e^{-va}\prod_{j>i}(L_j+1)^{-a}.
\]
The model weight of the full composition, divided by \(\exp(\Phi(\mathbf L))w^{\sum L_i}\), is exactly the separate product of the \(f_{i,a_i}w^{a_i}\) multiplied by
\[
 \mathcal C(\mathbf a)=\prod_{i<j}(1+\delta_j a_j)^{-a_i}.
 \tag{1}
\]

The following uniform estimates are direct extensions of those in the coupled-saddle proof; we give all changes. On \(|a|\le\log n\),
\[
 \log f_{i,a}=d_i a-\kappa_i a^2/2+o(1),\qquad
 \kappa_i=N_i/(L_i+1)^2,\qquad |d_i|\le\kappa_i/2+o(1).
 \tag{2}
\]
Here \(d_i=N_i/(L_i+1)-v-\sum_{j>i}\log(L_j+1)\); rounding other coordinates changes the slope by \(O_r(v/n)=o(1)\), while rounding its own changes it by at most \(\kappa_i/2+o(1)\). The cubic Taylor bound is \(O_r(v^3(\log n)^3/n^2)=o(1)\). We have \(\kappa_i=(1+o(1))v^2/n\ge16-o(1)\) and \(\delta_i/\delta\to1\). Thus all weighted moments \(\sum_a |a|^m2^{|a|} f_{i,a}\) with any fixed \(m\) are bounded, after including the negligible tails below.

On the saddle box \(x_i+1\in[n/(2v),2n/v]\), the negative Hessian of \(\Phi\) dominates \(c_r v^2/n\) times the identity: its diagonals are \((n-\sum_{j<i}x_j)/(x_i+1)^2\), while each off-diagonal has magnitude \(O(v/n)\). This gives a Gaussian bound centered at the saddle; rounding costs at most \(\exp(O_r(v^2/n))\), and inserting \(1/2\le |w|\le2\) costs at most \(2^{\sum|a_i|}\). Hence the weight outside the \(\log n\) neighborhood but in this box is smaller than any power of \(n^{-1}\), including fixed moments. Outside the box drop the factors \((\ell_i+1)^{-\sum_{j<i}\ell_j}\le1\), and use the independent concave weights \(n\log(\ell_i+1)-(v-\log|w|)\ell_i\); a coordinate outside the box costs \(\Omega(n)\) from their maximum, whereas the gap between that maximum and the chosen normalization is \(o(n)\), since all center coordinates are \((1+o(1))n/v\) and their interaction log is \(O_r((n/v)\log n)=o(n)\). There are at most \(n^r\) actual compositions, so the outer tail is negligible. For the separate infinite sums, use the same one-dimensional curvature and an eventually decreasing geometric tail beyond \(2n/v\). In the \(\log n\) neighborhood, the Eulerian factors are their power models with relative error smaller than any power of \(n^{-1}\), because \((1+e^{-N/k})^{N+1}-1\) bounds the inclusion–exclusion error when \(N\asymp n,\ k=O(n/v)\). Globally they are bounded by their power models, by the increasing-run injection.

Write \(D=w\partial_w\). Expand (1) through any fixed order \(R\) in the \(\delta_i\), uniformly on that neighborhood. The degree-\(q\) piece in the \(\delta_i\) is a polynomial in the \(a_i\) of total degree at most \(2q\); its top-degree part is
\[
 \frac1{q!}\left(-\sum_{i<j}\delta_j a_i a_j\right)^q,
 \tag{3}
\]
since the degree-\(j\) logarithmic term has \(a\)-degree \(j+1<2j\) for \(j\ge2\). The error, summed against the separate weights on \(1/2\le|w|\le2\), is \(O_r(\delta^{R+1})\): Taylor-expand \(\sum_{i<j}-a_i\log(1+\delta_j a_j)\), then its exponential; the pointwise error is \(\delta^{R+1}\) times a fixed polynomial in the absolute \(a_i\), with a bounded exponential multiplier as \(\delta(\log n)^2=o(1)\). Use the moment bounds and add the superpolynomial tails. Thus for \(W(w)=Q_{n,r}(e^{-v}w)/(\exp(\Phi(\mathbf L))w^{\sum L_i})\), its expansion is obtained by applying the polynomial in the separate logarithmic derivatives \(D_i\) to \(\prod_i F_i(w)\), treating each \(D_i\) as acting only on the \(i\)-th factor, with error \(O_r(\delta^{R+1})\). In particular \(W=\prod_i F_i+O_r(\delta)\).

## 2. Collision limits and exclusion of nonreal zeros

Each separate factor enjoys the same elementary local classification as for the square. For clarity, from (2) retain the \(0\)-th term and the adjacent term in the direction of the sign of \(d_i\); the discarded opposite term is \(\le e^{-8+o(1)}\), and terms \(|a|\ge2\) are bounded by \(\exp(-(8-o(1))(a^2-|a|)+o(1))\). Thus the Laurent binomial \(1+\lambda w^\varepsilon\), \(\varepsilon=\pm1,\ 0<\lambda\le1+o(1)\), approximates the factor with error (and first two logarithmic-derivative errors) less than \(0.001\) on \(1/2\le|w|\le2\). On \(\mathcal D=\{|w+1|\le1/4\}\), after multiplication by \(w\) if needed, this is within \(0.002\) in value and \(0.01\) in derivative of a real linear binomial \(b+cw\) with one coefficient equal to 1. If \(c\ge1/3\) and \(|-b/c+1|\le1/8\), Rouché on the circle of radius \(1/100\) about \(-b/c\) supplies a simple negative root \(\alpha_i\); in \(\mathcal D\) we may write \(F_i=(w-\alpha_i)g_i(w)\), with \(g_i,1/g_i\) and all fixed-order derivatives on smaller disks uniformly bounded. The bound \(g_i\) away from zero follows by integrating the derivative of the linear approximation from \(\alpha_i\). In every other case the factor is bounded away from zero on \(\mathcal D_0=\{|w+1|\le1/16\}\), by the linear lower bound (if \(c<1/3\), then \(b=1\)). 

To show uniform simplicity and reality, suppose otherwise along some sequence of degrees and magnitudes in the prescribed annulus. Take the zero \(w_0\) of \(W\) on \(|w_0|=1\) which is nonreal or multiple. Since \(\prod F_i(w_0)=O_r(\delta)\), at least one factor is \(o(1)\), so its linear approximation shows \(|w_0+1|<0.01\): the tentative zero lies within \(0.005\) of \(w_0\) and is real negative. Pass to a subsequence when necessary to fix which factors have classified roots. If all classified roots stay at distances \(\gg\sqrt\delta\) from \(w_0\), then divide the expansion in derivatives by \(\prod_i F_i(w_0)\). Each differentiated factor divided by its original value is \(o(\delta^{-1/2})\), since each classified root is simple with the above uniform bounds and the nonclassified factors are bounded below. Each order-\(q\) term differentiates at most \(2q\) distinct factors, so its relative contribution is \(o(1)\). Take \(R=r\); the remainder divided by \(\prod_i F_i(w_0)\) is \(o(1)\) as well, since each original factor is \(\gg\sqrt\delta\) in this case. This contradicts \(W(w_0)=0\).

Otherwise pass to a further subsequence so the distances of classified roots from \(w_0\), divided by \(\sqrt\delta\), are each bounded or tend to infinity. There is a nonempty cluster \(I\) of \(p\) bounded distances. Center at one real root \(m=\alpha_{i_0}\) in the cluster and set \(w=m+\sqrt\delta z\). Pass to limits \(m\to m_0\ne0\), and \(r_i=(\alpha_i-m)/\sqrt\delta\to r_i^*\in\mathbb R\) for \(i\in I\). Normalize by
\(\delta^{p/2}\prod_{i\in I}g_i(w)\prod_{i\notin I}F_i(w)\), which is analytic and nonvanishing on each fixed scaled compact set for large \(n\).

Here every untouched cluster factor contributes one \(\sqrt\delta\), while a touched factor loses that \(\sqrt\delta\); touching any outside factor costs only \(o(\delta^{-1/2})\). At order \(q\), at most \(2q\) factors can be touched. Thus only terms touching exactly \(2q\) *distinct cluster factors* survive in the limit. By (3) these are precisely disjoint pair matchings of \(2q\) vertices. Each pair contributes \(-m_0^2\) since \(\delta_j/\delta\to1\) and \(DF_i/g_i\to m_0\) at cluster vertices. A subset of \(2q\) vertices has \((2q)!/(2^q q!)\) matchings, so the limit is
\[
 \sum_{q=0}^{\lfloor p/2\rfloor}
 \frac{(-m_0^2/2)^q}{q!}\,
 \partial_z^{2q}\!\prod_{i\in I}(z-r_i^*)
 =\exp\bigl(-(m_0^2/2)\partial_z^2\bigr)\prod_{i\in I}(z-r_i^*).
 \tag{4}
\]
The convergence is locally uniform: the remainder at \(R=r\) loses at most \(r/2\) powers of \(\delta\) upon normalization, and all preceding derivative estimates are uniform on compact scaled disks.

For completeness, \(e^{-t\partial_z^2}\) takes any real-rooted real polynomial to a simple real-rooted one for \(t>0\). Real-rootedness follows from
\((1-(t/N)\partial_z^2)^N\to e^{-t\partial_z^2}\) and factoring each iterate as \((1-\sqrt{t/N}\partial_z)(1+\sqrt{t/N}\partial_z)\): \(f+c f'\) is real-rooted for every real \(c\), by the strictly decreasing partial fractions of \(f'/f\) between distinct roots and direct treatment of multiplicities. To show strictness, if at positive time there were a real root of multiplicity \(m'\ge2\), apply a small backward-in-time step \(e^{h\partial_z^2}\) and rescale about that root by \(\sqrt h\). Up to nonzero normalization the rescaled polynomials converge coefficientwise to \(e^{\partial_z^2}z^{m'}\). This polynomial is not real-rooted: its \(z^{m'-1}\) coefficient is zero but the \(z^{m'-2}\) coefficient is \(m'(m'-1)>0\), contradicting the nonpositive second elementary symmetric function of real roots with sum zero. This contradicts real-rootedness at all earlier positive times, by closure (or Hurwitz's theorem).

The scaled versions of \(w_0\) stay bounded and any limit is a root of (4). A small disk about that simple real limit contains exactly one zero of the normalized polynomials for large \(n\), by Rouché; conjugation makes it real and the count makes it simple. The roots lie near a negative real \(m\). This contradicts the chosen sequence and proves the annular assertion.

## 3. Moving extreme ranks for fixed \(r\)

This paragraph supplies the overlap. Let \(a=s+1,\ b=s+2,\ \rho=a/b\), and \(J(t)=(t+1)\rho^t\), maximized at \(s,s+1\). Use the same normalization as in the [fixed rank theorem](edges.tex), now divided also by \(w^{rs}\). On every annulus \(c_0\le |w|\le C_0 a^{r-1}\), the normalized \(Q_{n,r}(\rho^n w)\) tends uniformly, in additive error, to the model polynomial
\[
 L_{r,s}(w)=\sum_{h=0}^r
 \rho^{\binom h2}e_h(1,q,\ldots,q^{r-1})(w/a^{r-1})^h,\qquad q=a\rho^s,
\]
uniformly for \(s\le c_r\sqrt{n/\log n}\) with sufficiently small fixed \(c_r>0\). To check uniformity of the earlier fixed-rank argument, use exactly the bound of [the moving square edge](moving-large-edge.md) in \(r\) coordinates. Within \(a/2\le \ell_i+1\le2a\), letting \(d_i\) be the distance to \(\{s,s+1\}\), the loss in the leading exponent is at least \(n\sum_i d_i^2/(8a^2)\). The remaining factor is \(a^{s\binom r2}\prod_{p<i}(\ell_i+1)^{-\ell_p}|w|^{\sum_i\ell_i-rs}\), whose absolute logarithm is at most \(C_r(\sum_i d_i+r)\log(a+2)\): write each pair's log as \((s-\ell_p)\log a-\ell_p\log((\ell_i+1)/a)\). Thus \(c_r\) small makes the summed off-central error \(o(1)\) over at most \(n^r\) terms. Outside this box one coordinate gives a fixed loss \(\Omega(n)\), growing linearly as \(n(\ell_i+1-2a)_+/a\) in far right coordinates, which absorbs the rough factor \(\exp(C_r(a+\sum_i\ell_i)\log(a+2))\). The central \(2^r\) terms have relative Eulerian inclusion–exclusion errors smaller than any power of \(n^{-1}\). Finitely many bounded \(s\) follow directly from the earlier locally uniform limit. This proves the uniform model.

The positive magnitudes \(\lambda_{s,h}\) of its simple negative roots satisfy
\(\lambda_{s,h}\sim e^{r-h}a^{h-1}\) as \(s\to\infty\), for \(1\le h\le r\). Indeed \(q\sim a/e\), so \(e_h(1,q,\ldots,q^{r-1})\sim q^{h(2r-h-1)/2}\). Ratios of neighboring polynomial coefficients thus give the indicated scales, with each successive scale a factor asymptotic to \(a/e\) larger. At each scale the two associated monomials dominate on a small relative circle about their nonzero balancing root (the remaining coefficient ratios vanish); Rouché proves the asymptotic. For bounded \(s\) use strict separation from the fixed-rank theorem. It follows that the unit-normalized model has a uniform positive modulus on each small fixed relative root circle and on the inner and outer circles \(|w|=\lambda_{s,1}/2,\ 2\lambda_{s,r}\) by its linear factorization. Consequently the moving model gives the simple negative roots of relative ranks \(rs+1,\dots,rs+r\) uniformly up to \(s=c_r\sqrt{n/\log n}\), and the outer circle for that last group has no remaining nonreal roots inside. The negative log of that last circle's radius in \(y\) is \((1/c_r+o(1))\sqrt{n\log n}\), which overlaps the annulus by taking \(K>1/c_r\). This completes the exterior theorem.

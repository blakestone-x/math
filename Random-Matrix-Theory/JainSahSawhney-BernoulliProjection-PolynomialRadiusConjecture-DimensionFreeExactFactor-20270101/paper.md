# A dimension-independent sharp-concentration radius for Bernoulli projections

Blake Stone — January 1, 2027

## Abstract

Jain, Sah and Sawhney's 2021 paper on random-matrix rank deficiency proves that the concentration function of a \(k\)-dimensional orthogonal projection of an iid \(\operatorname{Ber}(p)\) vector is at most \((1-p)^k\) at a radius exponentially small in \(k\), and explicitly conjectures that the radius can instead be polynomial in \(p\) and \(1/k\). We prove the stronger, dimension-independent choice
\[
                  \theta(p,k)=\frac{\sqrt p}{100}.
\]
The coefficient \((1-p)^k\) is exactly sharp, as witnessed by coordinate projections. Large frame columns can be peeled off with an exactly sharp conditional factor \(1-p\); a Gaussian Fourier majorant and the geometric Brascamp–Lieb inequality handle a residual frame consisting of small columns, without any loss in dimension. An alternative proof using a compact Fourier box gives the polynomial radius \(\sqrt{p/k}/100\) without Brascamp–Lieb. The large-/small-column strategy and geometric inequality are established machinery of Rudelson and Vershynin, explicitly credited below. Our contribution is the exact sharp Bernoulli factor at a dimension-independent radius, resolving the quantitative question in the stated source.

## 1. The question and main theorem

For a real random vector \(Y\) let
\[
 \mathcal L(Y,r)=\sup_z\Pr(\|Y-z\|_2\le r).
\]
Let \(0<p\le1/2\), let \(X=(X_1,\ldots,X_n)\) have independent \(\operatorname{Ber}(p)\) coordinates taking values 0 and 1, with \(\Pr(X_j=1)=p\), and let \(V\) be a real \(k\times n\) matrix with orthonormal rows (\(VV^T=I_k\)).

Jain, Sah and Sawhney [JSS, arXiv:2103.02467, Lemma 2.5, printed p.4] prove \(\mathcal L(VX,\theta)\le(1-p)^k\) for some radius \(\theta=\theta(p,k)>0\). Immediately after that lemma they explicitly conjecture that \(\theta\) can be chosen polynomially in \(p\) and \(1/k\), rather than their proof's exponentially small radius.

**Theorem 1.** For every \(0<p\le1/2\) and every \(n\ge k\ge1\),
\[
                  \boxed{\mathcal L\left(VX,\frac{\sqrt p}{100}\right)
                                     \le(1-p)^k.}           \tag{1}
\]
In particular the conjectured radius is possible, with no dependence on \(k\) or \(n\). The right side cannot be decreased uniformly, since for a coordinate projection \(VX=(X_1,\ldots,X_k)\), the origin has mass \((1-p)^k\).

The proof works equally with independent \(\operatorname{Ber}(p_j)\) coordinates, if \(0<p\le p_j\le1/2\) for every \(j\), and the upper bound remains \((1-p)^k\). In the symmetric sign model, scaling \(2X-\mathbf1\) translates and doubles the projection, so (1) implies the sharp coefficient \(2^{-k}\) at radius \(\sqrt{2}/100\).

The value \(1/100\) is a convenient explicit constant, not an optimal numerical threshold. The improvement asserted here is the exact exponent coefficient at a radius independent of the dimension, not a new general projection concentration theorem.

## 2. Exact removal of large columns

Write the columns of \(V\) as \(a_1,\ldots,a_n\in\mathbb R^k\). Their frame identity is
\[
                         \sum_j a_j a_j^T=I_k.               \tag{2}
\]
We prove the following simple reduction, valid at an arbitrary radius \(r>0\). If a column, say \(a_1\), has norm strictly larger than \(2r\), let \(Q\) be the orthogonal projection onto its perpendicular subspace. Set
\[
                  S=\sum_j a_j X_j,\qquad S'=\sum_{j\ge2}Qa_j X_j.
\]
For any fixed center \(z\), condition on \(X_2,\ldots,X_n\). The two possible values of \(S\) when \(X_1=0,1\) are separated by distance \(\|a_1\|>2r\), so at most one of them can lie in the closed ball \(B(z,r)\). That conditional probability is at most \(1-p\). Moreover membership in \(B(z,r)\) is impossible unless \(S'\in B(Qz,r)\), since orthogonal projection contracts distances and kills the first column. Thus
\[
                   \Pr(S\in B(z,r))
                   \le(1-p)\Pr(S'\in B(Qz,r)),              \tag{3}
\]
and consequently \(\mathcal L(S,r)\le(1-p)\mathcal L(S',r)\).

The projected remaining columns are still a tight frame in the \((k-1)\)-dimensional perpendicular subspace: applying \(Q\) on both sides of (2) gives
\[
               \sum_{j\ge2}(Qa_j)(Qa_j)^T= Q I_k Q=Q,
\]
which equals the identity on that subspace. The remaining random variables retain their independent original distributions. For varying parameters \(p_j\in[p,1/2]\), the exact conditional factor in (3) is \(1-p_1\le1-p\), so the same inequality holds.

Repeat this operation as long as a column of the current frame has norm larger than \(2r\). This requires at most \(k\) steps, since each step reduces the dimension by one. Denote the final dimension by \(d\in\{0,\ldots,k\}\). If \(d=0\), the final concentration is one, and (3) proves the desired bound. Otherwise the final frame \(b_j\in\mathbb R^d\) satisfies
\[
                      \sum_j b_jb_j^T=I_d,\qquad
                      \max_j\|b_j\|\le2r.                    \tag{4}
\]
It remains to show that its concentration at radius \(r=\sqrt p/100\) is at most \((1-p)^d\). Multiplication by \((1-p)^{k-d}\) from the peeled columns will then give (1).

The novelty is not removal of large columns per se; that is a standard part of Rudelson and Vershynin's projection estimates [RV, §6]. Here the conditional two-point argument preserves exactly \(1-p\), without a generic constant multiplier.

## 3. Dimension-free estimate for the small-column frame

Let \(S=\sum_j b_jX_j\) with the frame (4), where \(d\ge1\), and fix a center \(z\in\mathbb R^d\). For \(r>0\) the Gaussian majorant gives
\[
 \Pr(\|S-z\|\le r)
 \le e^{1/2}\mathbb E\exp(-\|S-z\|^2/(2r^2)).
\]
Using the elementary absolutely integrable Fourier representation of the Gaussian, and then the triangle inequality, we obtain
\[
 \Pr(\|S-z\|\le r)
 \le e^{1/2}\frac{r^d}{(2\pi)^{d/2}}
     \int_{\mathbb R^d} e^{-r^2\|t\|^2/2}
          \prod_j |\phi_j(\langle b_j,t\rangle)|\,dt,        \tag{5}
\]
where \(\phi_j(u)=1-p_j+p_j e^{iu}\); the common iid case is \(p_j=p\). The Gaussian factor justifies the exchange of expectation and integration by absolute convergence.

Ignore zero columns, which do not affect the frame or characteristic function. Write \(b_j=\sqrt{c_j}\,u_j\), where \(\|u_j\|=1\) and \(0<c_j\le4r^2\). The identities in (4) give
\[
             \sum_j c_j u_j u_j^T=I_d,\qquad \sum_j c_j=d.
\]
Define the nonnegative integrable functions
\[
              f_j(s)=e^{-r^2 s^2/2}
                     |\phi_j(\sqrt{c_j}\,s)|^{1/c_j}.
\]
The integrand in (5) is exactly \(\prod_j f_j(\langle u_j,t\rangle)^{c_j}\). The geometric rank-one Brascamp–Lieb inequality (as in [RV, Theorem 5.2], attributed to Brascamp and Lieb) says under the indicated tight-frame identity that
\[
 \int_{\mathbb R^d}\prod_j f_j(\langle u_j,t\rangle)^{c_j}\,dt
              \le\prod_j\left(\int_{\mathbb R}f_j(s)\,ds\right)^{c_j}.
                                                               \tag{6}
\]
We estimate every one-dimensional integral at the requisite Bernoulli scale, rather than applying a generic coordinate-concentration bound.

For \(u\in[-\pi,\pi]\) the elementary inequality \(|\sin(u/2)|\ge |u|/\pi\) gives
\[
\begin{split}
 |\phi_j(u)|^2
     &=1-4p_j(1-p_j)\sin^2(u/2)\\
     &\le \exp[-4p_j(1-p_j)u^2/\pi^2].
\end{split}
\]
Since \(p_j\ge p\) and \(p_j\le1/2\), it follows that
\[
                  |\phi_j(u)|\le e^{-pu^2/\pi^2}
                                        \quad(|u|\le\pi).    \tag{7}
\]
The modulus is \(2\pi\)-periodic. For each integer \(\ell\), partition the real axis into the intervals of half-width \(\pi/\sqrt{c_j}\) centered at \(s_\ell=2\pi\ell/\sqrt{c_j}\). Boundaries have no impact on integration. On that interval (7) yields
\[
              |\phi_j(\sqrt{c_j}\,s)|^{1/c_j}
                    \le \exp[-p(s-s_\ell)^2/\pi^2].         \tag{8}
\]
For \(|\ell|\ge1\), every point there has \(|s|\ge\pi|\ell|/\sqrt{c_j}\). As \(c_j\le4r^2\), the Gaussian factor on the interval is at most
\[
              \exp[-\pi^2 r^2\ell^2/(2c_j)]
                             \le\exp[-\pi^2\ell^2/8].
\]
For the central interval simply bound that factor by one. Extending the integral in (8) to the whole real axis gives \(\pi\sqrt{\pi/p}\). Therefore uniformly in \(c_j\in(0,4r^2]\),
\[
\begin{split}
 \int_{\mathbb R} f_j(s)\,ds
 &\le \frac{\pi\sqrt\pi}{\sqrt p}
          \left(1+2\sum_{\ell\ge1}e^{-\pi^2\ell^2/8}\right)\\
 &\le\frac{3\pi\sqrt\pi}{\sqrt p}.
\end{split}                                                   \tag{9}
\]
The last inequality follows from \(\pi^2/8>1\), \(\ell^2\ge\ell\), and \(1+2/(e-1)<3\). In particular this estimate does not hide any dependence on the number of columns or the final dimension.

Insert (9) into (6), use \(\sum c_j=d\), and then insert (6) into (5). We obtain, for every center,
\[
 \Pr(\|S-z\|\le r)
 \le e^{1/2}
           \left(\frac{3\pi}{\sqrt2}\frac r{\sqrt p}\right)^d
 \le\left(3\sqrt2\,\pi\frac r{\sqrt p}\right)^d.              \tag{10}
\]
The final inequality uses \(e^{1/2}<2\le 2^d\) for \(d\ge1\). Choose \(r=\sqrt p/100\). Since \(3\sqrt2\,\pi/100<1/2\le1-p\), (10) proves \(\mathcal L(S,r)\le(1-p)^d\). This is the precise final small-column estimate required by the peeling argument in Section 2 and completes the proof of Theorem 1.

The proof's organization follows the classical small-/large-frame-column Fourier and Brascamp–Lieb strategy of [RV, §§5–6]. Its modification is the Bernoulli-specific periodic damping in (7)–(9), combined with exact conditional peeling rather than a generic continuous-distribution tensorization.

## 4. An elementary alternative proving the original polynomial-radius conjecture

If one prefers to avoid the geometric Brascamp–Lieb theorem, the stated conjecture in [JSS] also has a purely elementary Fourier proof. In the same peeling reduction, now choose
\(r=\sqrt{p/k}/100\). In a remaining spread frame of dimension \(1\le d\le k\), put \(R=4\sqrt d\,r\ge r\). A Euclidean \(r\)-ball is contained in a coordinate box of half-width \(R\).

The elementary function
\[
 \psi_R(x)=\left(\frac{\sin(x/(2R))}{x/(2R)}\right)^2
           =\int_{-1/R}^{1/R} R(1-R|t|)e^{itx}\,dt
\]
(with its continuous value one at zero) is nonnegative and at least \(1/2\) for \(|x|\le R\), by the sine Taylor bound on \([-1/2,1/2]\). Therefore the indicator of that box is bounded by the product of the \(d\) functions \(2\psi_R(S_i-z_i)\). Taking expectations and using their displayed Fourier representation gives
\[
 \Pr(\|S-z\|\le r)\le (2R)^d
     \int_{[-1/R,1/R]^d}
                    \prod_j|\phi_j(\langle b_j,t\rangle)|\,dt .
\]
Throughout the frequency cube, \(\|t\|\le\sqrt d/R\); (4) yields \(|\langle b_j,t\rangle|\le2r\sqrt d/R=1/2\). Inequality (7) then implies that the integrand is at most \(\exp(-p\|t\|^2/\pi^2)\), using the tight-frame identity. Enlarging the integration domain yields
\[
 \Pr(\|S-z\|\le r)
 \le (2R\,\pi\sqrt\pi/\sqrt p)^d
 =\left(8\pi\sqrt\pi\,\frac{r\sqrt d}{\sqrt p}\right)^d
 \le (8\pi\sqrt\pi/100)^d
 <(1-p)^d .
\]
Here \(8\pi\sqrt\pi<50\) and \(d\le k\). This completes the elementary proof of the original polynomial-radius requirement. The Brascamp–Lieb proof above is stronger because the final answer is dimension independent.

## 5. A limitation on the possible dependence on small \(p\)

It is natural to ask whether the radius can even be a fixed positive constant independent of both \(k\) and \(p\). It cannot. Already at \(k=1\) take \(V=(1,\ldots,1)/\sqrt n\), so that \(VX-\mathbb EVX\) converges to a normal variable of variance \(p(1-p)\) as \(n\to\infty\), by the ordinary central limit theorem for fixed \(p\).

If a radius \(r(p)\) has the exact sharp concentration property uniformly in \(n\) for \(k=1\), then by this convergence and the continuous normal distribution,
\[
 \Pr\!\left(|Z|\le \frac{r(p)}{\sqrt{p(1-p)}}\right)
                         \le1-p,\qquad Z\sim N(0,1).
\]
Equivalently \(r(p)\le\sqrt{p(1-p)}\,\Phi^{-1}(1-p/2)\), where \(\Phi\) is the standard normal CDF. In particular
\[
                  r(p)\le \sqrt{2p\log(1/p)}(1+o(1))
                                \quad(p\downarrow0),
\]
by the elementary Gaussian tail asymptotic (or integration by parts). Thus the dimension-free radius \(\sqrt p/100\) has the necessary small-\(p\) scale up to logarithmic factors; no sharp optimal \(p\)-dependence or constant is asserted here. At every \(p\), the one-coordinate projection also imposes \(r(p)<1/2\) for closed balls, since a ball of radius \(1/2\) centered at \(1/2\) captures both atoms.

## 6. References and precise scope

[JSS] Vishesh Jain, Ashwin Sah, Mehtaab Sawhney, *Rank deficiency of random matrices*, arXiv:2103.02467 (2021), https://arxiv.org/pdf/2103.02467 . Actual Lemma 2.5 and the remark immediately following it, printed p.4, state the exact upper bound \((1-p)^k\) and conjecture a polynomial radius in \(p,1/k\). We answer this separate explicit quantitative conjecture. This is not a claim that the rank-deficiency logarithmic-rate theorem in [JSS] was unknown.

[RV] Mark Rudelson, Roman Vershynin, *Small ball probabilities for linear images of high dimensional distributions*, International Mathematics Research Notices **2015**(19), 9594–9617, arXiv:1402.4492v2, https://arxiv.org/pdf/1402.4492v2 . Actual §5, Proposition 5.1, and Theorem 5.2 use the rank-one geometric Brascamp–Lieb inequality for projected distributions with small frame columns; actual §6 proves a precise tensorization to remove large columns; §7 combines the two. We explicitly credit both the method and that statement of the geometric inequality. Their general concentration bounds permit a constant factor in the coordinate concentration probability; the exact coefficient \((1-p)^k\) for the Bernoulli law and a dimension-independent radius are the target here.

The compact Fourier tent majorant and ordinary Gaussian characteristic function are classical; neither proof claims a new form of Fourier inversion or of the Brascamp–Lieb inequality. There is no reliance here on Xie's or Hu–Song–Wu's recent random-matrix preprints.

Targeted current and historical searches for the actual JSS remark, its author/source identifiers, polynomial and dimension-free Bernoulli projection concentration radius, and exact coefficient \((1-p)^k\), found [JSS], the closely related [RV] strategy, and general projection concentration results, but no matching dimension-independent exact-factor theorem. This is a bounded priority comparison, not a claim of first use of the constituent tools.

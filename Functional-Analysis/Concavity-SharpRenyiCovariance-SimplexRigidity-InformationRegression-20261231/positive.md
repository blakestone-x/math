# Sharp Rényi–covariance inequalities for positively concave densities, with simplex rigidity and affine-regression deficit

## 1. Main theorem and exact inputs

Fix integers \(n,m\ge1\). Let \(f\) be a full-dimensional probability density on \(\mathbb R^n\), \(1/m\)-concave, meaning \(\rho=f^{1/m}\) is concave on its positive support. Let \(X\) have density \(f\), mean \(b_X\), and covariance \(\Sigma>0\). For \(\alpha\in(0,1)\cup(1,\infty)\), set
\[
 h_\alpha(f)=\frac{1}{1-\alpha}\log\int f^\alpha,\qquad
 h_\infty(f)=-\log\|f\|_\infty .
\]
Let
\[
 D_k=\frac{(k!)^2}{(k+1)^{k+1}(k+2)^k},
 \qquad D_{n,m}^{*}=\frac{(n!)^2(m+1)}{(n+m+1)^{n+1}(n+m+2)^n},
 \qquad B_n(t)=\frac{\Gamma(n+t+1)}{n!\Gamma(t+1)} .
\]
Define the explicit constant
\[
 C_{n,m}(\alpha)=-\frac12\log D_{n,m}^{*}
  +\frac{\log B_n(m\alpha)-\alpha\log B_n(m)}{\alpha-1}\quad(1<\alpha<\infty),
 \qquad C_{n,m}(\infty)=-\frac12\log D_{n,m}^{*}-\log B_n(m).
 \tag{1}
\]
Write \(E=\mathbb E_f\rho(X)^2>0\), and
\[
 R=\inf_{\substack{a\in\mathbb R\\v\in\mathbb R^n}}
            \mathbb E_f(\rho(X)-a-\langle v,X\rangle)^2
 =\operatorname{Var}_f(\rho(X))-\operatorname{Cov}_f(X,\rho(X))^{\mathsf T}
        \Sigma^{-1}\operatorname{Cov}_f(X,\rho(X)).
 \tag{2}
\]
Here the expectations are with respect to the density \(f\).

Theorem. Conditional on the sharp simplex isotropic-constant theorem in dimension \(n+m\), for every \(\alpha\in[1+2/m,\infty]\),
\[
 \boxed{\quad h_\alpha(f)\ge \tfrac12\log\det\Sigma+C_{n,m}(\alpha)
             +\tfrac12\log\!\left(1+m(m+2)\frac RE\right).\quad} \tag{3}
\]
In particular the unenhanced constant \(C_{n,m}(\alpha)\) is sharp; equality in that sharp lower bound holds exactly for densities proportional to the \(m\)-th power of one barycentric coordinate on a full-dimensional simplex. They are precisely the invertible affine images of the \(\operatorname{Dirichlet}(m+1,1,\ldots,1)\) law in simplex coordinates. The positive residual term gives affine-height rigidity: if the deficit above the sharp constant is at most \(\delta\), then
\[
 R/E\le \frac{e^{2\delta}-1}{m(m+2)}. \tag{4}
\]
We do not assert a full quantitative distance to simplex density, or a minimum formula at orders below \(1+2/m\).

The geometric input is OpenAI, *A sharp entropy bound and the simplex inequality for isotropic constants*, 5 October 2026, family 101, Theorem 1.1, which states for each convex body \(K\subset\mathbb R^d\) that its isotropic constant is bounded by that of a simplex, with equality only for simplices. In volume/covariance normalization this is
\[
 \det\operatorname{Cov}(U_K)\le |K|^2 D_d, \tag{S}
\]
with equality exactly for simplices. Here \(U_K\) is uniform probability on \(K\); the stated constant \(L_{\Delta_d}=(d!)^{1/d}/[(d+1)^{(d+1)/(2d)}\sqrt{d+2}]\) gives (S) after raising it to \(2d\). Primary manuscript:
https://github.com/openai/math/blob/main/preprints/A-sharp-entropy-bound-and-the-simplex-inequality-for-isotropic-constants-October-5-2026/isotropic-simplex.pdf .
We do not re-prove (S); this finite-concavity theorem is a consequence of that asserted input. The source's scalar certificate does not constitute formalization of the full geometric headline, and no kernel replay is claimed.

The centered homothetic-fiber lift and its exact covariance formula are classical antecedents, explicitly in Matthieu Fradelizi and Francisco Marín Sola, *Entropy, slicing problem and functional Mahler's conjecture*, arXiv:2406.07406v1, https://arxiv.org/html/2406.07406v1, Lemma 5.1. Their Proposition 5.2 uses the limit of such lifts to transfer strong slicing to Shannon entropy. We credit this exact mechanism. The added here finite-concavity result comprises the sharp high-order Rényi constant, full simplex-fiber equality analysis, and noncentered-fiber Schur-complement improvement. The order propagation uses the established Fradelizi–Li–Madiman normalized-moment/Rényi comparison (Section 4).

## 2. The lift, including its noncentered covariance

The hypotheses ensure that \(\rho\) is bounded and its positive support is bounded. To see this, choose a closed ball inside the positive convex support where \(\rho\ge a>0\) by concavity and continuity inside. If the support were unbounded, the convex combinations with weight \(1/2\) of that ball and an unbounded sequence of positive points would yield infinitely many disjoint balls of the same radius with \(\rho\ge a/2\), contradicting integrability of \(f=\rho^m\). If \(\rho\) were unbounded, midpoint balls with that same fixed ball would have arbitrarily large lower bounds, again contradiction. Change its boundary values to the upper semicontinuous concave extension on the compact support closure \(C\), by closing its hypograph; those boundary values do not affect the integrals. Thus \(\rho\ge0\) is bounded upper semicontinuous and concave on \(C\); it is positive in the interior. This gives finite moments and justifies every subsequent covariance.

Let \(\Delta\subset\mathbb R^m\) be any unit-volume simplex containing the origin (not necessarily at its centroid), with mean \(b\) and covariance \(Q=\operatorname{Cov}(U_\Delta)>0\). Define
\[
 K_\Delta=\{(x,y):x\in C,\quad y\in\rho(x)\Delta\}\subset\mathbb R^{n+m}. \tag{5}
\]
It is compact by upper semicontinuity and the nested closed dilates of a convex body containing zero, and convex: a convex combination of two fibers lies in the dilate of \(\Delta\) with the corresponding convex combination of heights, which is no larger than the height at the interpolated base point. Its interior is nonempty because \(\rho\) is positive on a base neighborhood and \(\Delta\) has full-dimensional interior. Fubini gives \(|K_\Delta|=\int \rho(x)^m dx=1\). For \((X,Y)\) uniform on \(K_\Delta\), \(X\) has density \(f\) and \(Y\mid X=x\) is uniform on \(\rho(x)\Delta\). Consequently
\[
 \mathbb E[Y\mid X]=\rho(X)b,\qquad
 \operatorname{Cov}(Y\mid X)=\rho(X)^2 Q.
\]
By the conditional covariance decomposition and bilinearity,
\[
 \operatorname{Cov}(X,Y)=\operatorname{Cov}(X,\rho(X))b^{\mathsf T},
 \qquad
 \operatorname{Cov}(Y)=E Q+\operatorname{Var}(\rho(X))bb^{\mathsf T}.
\]
Since \(\Sigma>0\), the Schur complement in the joint covariance yields the exact determinant
\[
 \begin{aligned}
 \det\operatorname{Cov}(U_{K_\Delta})
 &=\det\Sigma\;\det(EQ+Rbb^{\mathsf T})\\
 &=\det\Sigma\; E^m\det Q\left(1+\frac RE b^{\mathsf T}Q^{-1}b\right).
 \tag{6}
 \end{aligned}
\]
This extends the centered-fiber formula of Fradelizi–Marín Sola Lemma 5.1 by retaining the off-center regression term. The quantity \(R\ge0\) is the least-squares residual in (2).

In particular, choose \(\Delta\) to be a translated regular simplex with one vertex at the origin and volume one. Translation does not change its covariance, and
\[
 \det Q=D_m,\qquad b^{\mathsf T}Q^{-1}b=m(m+2). \tag{7}
\]
For a derivation, write the vertices of a centered regular simplex as \(v_0,\ldots,v_m\), of common radius \(r\), with pairwise scalar product \(-r^2/m\). Then \(\sum v_i=0\), \(\sum v_i v_i^{\mathsf T}=(m+1)r^2 I/m\); uniform simplex barycentric coordinates have second moments \(2/((m+1)(m+2))\) on the diagonal and \(1/((m+1)(m+2))\) off. Thus \(Q=r^2 I/[m(m+2)]\), while translating by \(-v_0\) gives \(b=-v_0\), proving the second identity. For the first identity, the volume of an edge-length \(a\) regular simplex of dimension \(k\) is \(a^k\sqrt{k+1}/(2^{k/2}k!)\), by the Gram determinant of its \(k\) edges from a vertex (dot products \(a^2/2\) off diagonal). Its covariance is \(a^2 I/[2(k+1)(k+2)]\) because \(a^2=2(k+1)r^2/k\). Setting volume to one gives exactly \(D_k\) above.

Applying (S) to (5), using volume one and (6)–(7), yields
\[
 \det\Sigma\; E^m D_m\left(1+m(m+2)\frac RE\right)\le D_{n+m}.
\]
Since \(E=\int f^{1+2/m}\) and \(h_{1+2/m}=-\tfrac m2\log E\), we get
\[
 h_{1+2/m}(f)-\tfrac12\log\det\Sigma
 \ge \tfrac12\log(D_m/D_{n+m})
     +\tfrac12\log(1+m(m+2)R/E). \tag{8}
\]

## 3. Equality in the sharp anchor bound and its constant

To classify equality in the unenhanced inequality (8), take instead a centered unit-volume regular simplex as the fiber in (5). The same proof gives (8) with the residual factor omitted. Equality in this centered argument must attain (S); hence the lifted \(K_\Delta\) is a simplex in \(\mathbb R^{n+m}\).

We now use its vertex structure. Each projection \(x\) of a vertex of \(K_\Delta\) with \(\rho(x)>0\) contributes at least \(m+1\) vertices of the lifted simplex: a vertex \((x,y)\) must already be a vertex of its fiber, since otherwise it lies in a nontrivial segment inside the fiber; permutations of the vertices of the centered regular simplex are linear automorphisms preserving every fiber, and carry \(y\) to every other fiber vertex. All such points therefore are vertices of the lift. A projection with zero height contributes exactly one lifted vertex. There must be some positive-height projected vertex because otherwise all lifted vertices have \(y=0\), contradicting its full dimension. The distinct projected vertices span the \(n\)-dimensional support \(C\), so there are at least \(n+1\) of them. If the number of positive projected vertices is \(j\ge1\), the total number of lifted vertices is at least \(n+1+mj\). A simplex of dimension \(n+m\) has exactly \(n+m+1\) vertices; thus \(j=1\) and there are exactly \(n+1\) distinct projected vertices \(x_0,\ldots,x_n\). They must be affinely independent. Exactly one, say \(x_0\), has positive height. Since the entire lift is the convex hull of the \(m+1\) vertices over \(x_0\) and the single zero-height vertices over \(x_1,\ldots,x_n\), the fiber at base point \(x\) is exactly \(\lambda_0(x)\rho(x_0)\Delta\), where \(\lambda_0\) is its barycentric coordinate. Hence \(\rho(x)=\rho(x_0)\lambda_0(x)\), and \(f\) has the asserted form.

Conversely if \(f(x)=c\lambda_0(x)^m\) on the simplex \(C\) and zero off it, the lift is immediately the convex hull of those \(m+n+1\) points, affinely independent because the projected simplex is full-dimensional and the fiber simplex has full dimension in its independent coordinate directions. Thus it is a simplex, giving equality in (8), with \(R=0\) because \(\rho\) is affine on \(C\).

We compute the entropy of this extremizer at every order. On a simplex of volume \(|C|\),
\(\int_C\lambda_0^t dx=|C|/B_n(t)\) for \(t\ge0\), by the beta integral (the fraction of volume with \(\lambda_0\ge u\) is \((1-u)^n\)). Therefore the probability normalization is \(c=B_n(m)/|C|\), and
\[
 h_\alpha(f_*)=\log|C|
   +\frac{\log B_n(m\alpha)-\alpha\log B_n(m)}{\alpha-1}.
\]
For covariance it is enough to use the reference simplex \(C=\operatorname{conv}(0,e_1,\ldots,e_n)\), of volume \(1/n!\), with \(\lambda_0=1-\sum_i x_i\). The barycentric law is Dirichlet with parameters \((m+1,1,\ldots,1)\); put \(N=n+m+1\). Its base-coordinate means and second moments are
\[
 \mathbb E x_i=1/N,\quad\mathbb E x_i^2=2/[N(N+1)],\quad
 \mathbb E x_ix_j=1/[N(N+1)]\ (i\ne j),
\]
directly from the simplex monomial beta-integrals. The covariance matrix is
\((NI-\mathbf1\mathbf1^{\mathsf T})/[N^2(N+1)]\), with determinant
\((m+1)/[N^{n+1}(N+1)^n]\). Hence after affine change to any simplex, \(\det\Sigma(f_*)=|C|^2 D_{n,m}^{*}\). This proves (1) is exactly \(h_\alpha(f_*)-\tfrac12\log\det\Sigma(f_*)\). At \(\alpha_0=1+2/m\) the equality lift just proved shows
\(C_{n,m}(\alpha_0)=\tfrac12\log(D_m/D_{n+m})\), also obtainable by factorial cancellation. The \(\alpha=\infty\) formula follows by the endpoint limit since \(\log B_n(m\alpha)=O(\log\alpha)\) for fixed \(n,m\).

## 4. All orders above the anchor

Use the exact normalized-moment theorem of M. Fradelizi, J. Li, M. Madiman, *Concentration of information content for convex measures*, Electron. J. Probab. 25 (2020), paper 20, DOI 10.1214/20-EJP416, arXiv:1512.01490v2, https://arxiv.org/html/1512.01490v2, Theorem 3.1 and Corollary 7.1. Applied to a \(1/m\)-concave density, their theorem says
\[
 q\longmapsto G(q)=\log\bigl[B_n(mq)\int f^q\bigr]
\]
is concave for \(q>0\) (the normalizing constant in their product \(\prod_{j=1}^n(q+j/m)\) differs from \(B_n(mq)\) only by a constant). This is the standard Borell–Berwald normalized moment inequality. Since \(G(1)=\log B_n(m)\), for \(q>1\)
\[
 h_q(f)-\frac{\log B_n(mq)-q\log B_n(m)}{q-1}
      =-\frac{G(q)-G(1)}{q-1}+\log B_n(m)
\]
is nondecreasing, because the secant slope of a concave function from 1 decreases. Thus the deficit \(h_q(f)-\tfrac12\log\det\Sigma-C_{n,m}(q)\) is nondecreasing for \(q>1\). The residual improvement established at the anchor (8) propagates with precisely the same additive term to every \(\alpha\ge\alpha_0\).

It propagates also to infinity by \(\lim_{\alpha\to\infty}h_\alpha(f)=h_\infty(f)\), which follows from the \(L^\alpha\)-norm limit since a bounded density with compact support has finite measure support. Equality in the unenhanced sharp bound at any order in the claimed range forces equality at the anchor, hence the simplex-cone shape classified in Section 3. Conversely that shape attains the stated constant at every order by the explicit beta integral, and \(R=0\). Rearranging the positive residual term gives (4).

Notice why this argument has the particular range: the covariance uses the second moment of a fiber of dimension \(m\), fixing the anchor \(\alpha_0=1+2/m\). The normalized-entropy comparison propagates a lower bound to larger orders, not to smaller ones. We make no sharpness assertion below the anchor or for arbitrary non-reciprocal-integer positive concavity parameter.

## 5. A classical limit and another direct consequence of the same sources

The centered-fiber mechanism in Fradelizi–Marín Sola's Lemma 5.1 and Proposition 5.2 already uses \(m\to\infty\) to transfer strong slicing to Shannon entropy, so the limit is not a separate priority claim. In our finite-power constant, \(D_m/D_{n+m}\to e^{2n}\) for fixed \(n\), by Stirling or the elementary factorial ratio. This illustrates the limiting sharp Shannon constant \(n\).

OpenAI family 101 Theorem 1.2 directly states the sharp Shannon inequality
\(h(f)\ge n+\tfrac12\log\det\Sigma\) for every full-dimensional log-concave density, with equality exactly for affine images of independent one-sided exponentials. The same Fradelizi–Li–Madiman comparison at \(s=0\), whose normalized logarithmic moment is \(G_0(q)=\log(q^n\int f^q)\), gives the sharp all-order consequence
\[
 h_\alpha(f)\ge\tfrac12\log\det\Sigma+n\frac{\log\alpha}{\alpha-1},
 \qquad 1\le\alpha\le\infty,
\]
with the usual limits at 1 and infinity. Indeed \(h_\alpha-n\log\alpha/(\alpha-1)\) is nondecreasing in \(\alpha\), and its Shannon value is \(h(f)-n\). Equality at any later order forces Shannon equality; the product one-sided exponential has exactly \(\int f^\alpha=\alpha^{-n}\) in identity-covariance coordinates, and affine transformations preserve the stated gap. The infinity bound also follows from Fradelizi–Marín Sola Remark 3.1, which explicitly notes that their functional strong slicing conjecture for entropy implies their maximum-density formulation (Conjecture 3(i)). This classical transfer is included as context, not claimed as a new independent resolution of that conjecture.

## References and precise contribution

- OpenAI, *A sharp entropy bound and the simplex inequality for isotropic constants*, October 5 2026, family 101, Theorems 1.1 and 1.2, primary links in Section 1. Inputs used conditionally.
- Matthieu Fradelizi, Francisco Marín Sola, *Entropy, slicing problem and functional Mahler's conjecture*, arXiv:2406.07406v1, Lemma 5.1 and Proposition 5.2: exact centered homothetic-fiber covariance lift and entropy limit; explicitly credited. Remark 3.1 already transfers sharp Shannon to min-entropy/isotropic density maximum.
- Matthieu Fradelizi, Jiange Li, Mokshay Madiman, *Concentration of information content for convex measures*, EJP 25 (2020), DOI 10.1214/20-EJP416, Theorem 3.1 and Corollary 7.1, exact generalized Berwald comparison and endpoint limits; used directly.
- Classical simplex beta/Dirichlet integral and covariance formulas, derived in Section 3.

The finite-concavity inequality (3), full equality classification and noncentered-fiber affine-regression residual are the scope of the new consequence. The centered lift itself, Berwald comparison, and sharp geometric simplex/Shannon inputs are prior. The exact finite-power scope received independent mathematical and priority review; the primary geometric theorem remains a stated dependency.

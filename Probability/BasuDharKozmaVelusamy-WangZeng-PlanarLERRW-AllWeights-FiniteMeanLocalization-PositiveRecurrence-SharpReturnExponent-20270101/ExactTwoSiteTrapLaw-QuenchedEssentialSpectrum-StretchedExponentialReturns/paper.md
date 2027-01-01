# Exact two-site trap law and full quenched essential spectrum for all-weight planar edge-reinforced random walk

Blake Stone — January 1, 2027

## Abstract

For every fixed positive initial edge weight \(a\), use the exponentially localized reversible mixing chain of the planar linearly edge-reinforced random walk. Its quenched transition operator has almost surely the full essential spectrum \([-1,1]\), despite positive recurrence and exponential spatial stationary tails. For every edge away from the root the product of the two directed transition probabilities has exactly the law of a product of two independent Beta variables with explicit parameters. The probability that this product is within \(u\) of one is asymptotic to an explicit constant times \(u^{3a+1/2}\). Widely separated edge traps are independent in this statistic, yielding an exact almost-sure logarithmic exponent for the smallest two-site trap deficit in a growing ball. Combining this law with the uniform exponential cost of canonical paths gives a quenched first-return survival lower bound of stretched-exponential form with any exponent greater than \((6a+1)/(6a+5)\). In particular the quenched first-return law has no positive exponential moment. The essential-spectrum statement is established by local Weyl sequences, independently of a precise return-tail exponent. We do not assert a matching quenched stretched-exponential upper bound or an optimal exponent for the full first-return law.

## 1. Model and exact inputs

Let \(o=0\in\mathbb Z^2\), with the nearest-neighbor graph. Fix \(a>0\). We work with the joint \((W,U,\beta)\) mixing law constructed in [1,2], where \(W_e\) are iid \(\operatorname{Gamma}(a,1)\) and \(U_o=1\), \(U_x>0\). Conditional on this law the LERRW jump sequence is an ordinary reversible Markov chain with
\[
 c_{xy}=W_{xy}U_xU_y,\quad
 \pi_x=\sum_{y\sim x}c_{xy},\quad
 P(x,y)=p_{xy}=c_{xy}/\pi_x,\qquad
 \mu_x=\pi_x/\sum_z\pi_z .
 \tag{1}
\]
The supplied all-weight localization result [1] gives \(\sum_x\pi_x<\infty\) almost surely, hence \(\mu\) is well-defined and the irreducible chain is positive recurrent. The joint law [2] retains the potential \(\beta\) from finite torus laws; it provides an almost-sure constant \(C_\omega>0\) and a deterministic \(A_a<\infty\) such that for each vertex \(x\ne o\), the fixed monotone shortest path \(\gamma_x\) from \(o\) to \(x\) satisfies
\[
 q_x:=\prod_{(i,j)\in\gamma_x}p_{ij}
       \ge C_\omega e^{-A_a |x|_1}.
 \tag{2}
\]
This is [2, Eq. (11)], which is simultaneous over all sites. Its path visits the root only at its initial vertex.

We make precise the local potential law and field identity used here. For any finite set \(D\) of vertices, let \(W_D\) be the symmetric weighted adjacency matrix restricted to \(D\), with zero diagonal, and \(\eta_i=\sum_{j\notin D:j\sim i}W_{ij}\). Given all \(W\), the law of \(\beta_D\) is the measure \(\nu_D^{W_D,\eta}\) with
\[
 H_D=2\operatorname{diag}(\beta_i)_{i\in D}-W_D,\quad
 d\nu_D^{W_D,\eta}=
 (2/\pi)^{|D|/2}{\bf1}_{\{H_D>0\}}
 \frac{\exp(-\frac12{\bf1}^{\mathsf T}H_D{\bf1}
            -\frac12\eta^{\mathsf T}H_D^{-1}\eta
            +\eta^{\mathsf T}{\bf1})}{\sqrt{\det H_D}}\prod_{i\in D}d\beta_i .
 \tag{3}
\]
Here \(\pi\) in \(2/\pi\) is the circular constant. This is the actual potential law of Sabot–Tarrès–Zeng and its extension, recorded in Wang–Zeng [3, printed Eq. (7)] with its Laplace transform Eq. (8). The marginal on \(D\) has the law (3) because the full Laplace transform, with arguments outside \(D\) zero, gives exactly the transform for internal \(W_D\) and external sums \(\eta_i\). In the finite torus construction this conditional local law depends only on edges incident to \(D\). For every fixed finite set \(D\), the finite joint law of these edges and \(\beta_D\) agrees exactly with the lattice law for all sufficiently large tori. Therefore the same joint marginal law holds in the weak limit retained in [2]; no interchange of infinite-volume densities is needed. In particular, if several finite sets of vertices are disjoint and pairwise nonadjacent to one another, their internal potential laws are conditionally independent given the local weights (their Laplace transform factorizes), and the incident edge weight arrays are disjoint and independent. Hence these local joint arrays are independent also without conditioning on weights.

In addition to the nonnegative inequality in [2, Eq. (10)], the exact field equation holds off the root in this very same joint law:
\[
 2\beta_i U_i=\sum_{j\sim i}W_{ij}U_j,\quad i\ne o.
 \tag{4}
\]
Indeed on the finite tori \(U_i=G(o,i)/G(o,o)\) and the inverse-matrix equation is precisely (4) off the pin. For each fixed \(i\ne o\), this relation is an equality between continuous functions of finitely many positive coordinates; the finite-torus embedding agrees eventually, and the equality passes as a closed condition under the joint weak limit. Taking the countable intersection proves (4). The pin may have an additional positive source; we never use (4) at \(o\).

For an undirected nearest-neighbor edge \(e=\{x,y\}\) with \(x,y\ne o\), define
\[
 \rho_e=\frac{W_e}{2\sqrt{\beta_x\beta_y}},\qquad
 D_e=1-p_{xy}p_{yx}=1-\rho_e^2 .
 \tag{5}
\]
Here the second equality is exact by (1),(4): \(\pi_i=2\beta_i U_i^2\) off the root. By (3) on the two endpoints, \(0<\rho_e<1\) almost surely. It is this *discrete transition* deficit that we analyze, not the spectral parameter of the unnormalized random Schrödinger matrix.

## 2. Exact single-edge law

**Theorem 1.** Put
\[
 q=2a+\tfrac12,\qquad \zeta=3a+\tfrac12 .
\]
For every edge \(e=\{x,y\}\) not incident to \(o\), the random pair product \(p_{xy}p_{yx}=\rho_e^2\) has the law
\[
 \rho_e^2\ \stackrel{d}{=}\ B_1B_2,\quad
 B_1\sim\operatorname{Beta}\!\left(\tfrac a2,\tfrac{3a}2+\tfrac12\right),
 \quad
 B_2\sim\operatorname{Beta}\!\left(\tfrac{a+1}2,\tfrac{3a}2\right),
 \tag{6}
\]
where \(B_1,B_2\) in the displayed representation are independent. Its deficit has the exact asymptotic
\[
  \Pr(D_e\le u)\sim
  \frac{\Gamma(q)^2}{\Gamma(a/2)\Gamma((a+1)/2)\Gamma(\zeta+1)}
   u^\zeta\qquad(u\downarrow0).
 \tag{7}
\]
The variables \(\rho_e\) for edges with pairwise nonadjacent disjoint endpoint sets are mutually independent. No independence of arbitrary adjacent-edge variables is asserted.

### 2.1 Density and normalization

Take a fixed pair \(\{x,y\}\). Write \(w=W_e,\ u=2\beta_x,\ v=2\beta_y\), and \(b=3a\). The three external weights at each endpoint have sum \(\eta_1,\eta_2\), respectively. These two sums and \(w\) are independent, with laws \(\operatorname{Gamma}(b,1),\operatorname{Gamma}(b,1),\operatorname{Gamma}(a,1)\). Their edge sets are distinct. By (3) on the pair,
\[
 H=\begin{pmatrix}u&-w\\-w&v\end{pmatrix},\qquad
 -\tfrac12{\bf1}^{\mathsf T}H{\bf1}=-(u+v)/2+w.
\]
Multiplying the potential density by the gamma densities of \(w,\eta_1,\eta_2\) cancels \(e^w\) against \(e^{-w}\) and \(e^{\eta_1+\eta_2}\) against \(e^{-\eta_1-\eta_2}\). Since \(d\beta_xd\beta_y=du\,dv/4\), the resulting joint density with respect to \(du\,dv\,dw\), after integrating the two external sums, is
\[
 \frac{1}{2\pi\,\Gamma(a)\Gamma(b)^2}
 {\bf1}_{\{H>0\}}
 \frac{w^{a-1}e^{-(u+v)/2}}{\sqrt{\det H}}
 \int_{(0,\infty)^2}\eta_1^{b-1}\eta_2^{b-1}
 e^{-\eta^{\mathsf T}H^{-1}\eta/2}\,d\eta_1d\eta_2 .
 \tag{8}
\]
All integrals here are nonnegative; this identity is simply marginalization of probability densities. Now change \(w=\rho\sqrt{uv}\), \(0<\rho<1\), with \(u,v\) fixed, Jacobian \(\sqrt{uv}\). Then
\[
 \det H=uv(1-\rho^2),\qquad
 H^{-1}=\frac1{1-\rho^2}
 \begin{pmatrix}u^{-1}&\rho/\sqrt{uv}\\ \rho/\sqrt{uv}&v^{-1}\end{pmatrix}.
\]
In the inner integral put
\(\eta_1=\sqrt{u}\sqrt{1-\rho^2}\,z_1,\quad
  \eta_2=\sqrt{v}\sqrt{1-\rho^2}\,z_2\).
The quadratic exponent becomes \(-(z_1^2+2\rho z_1z_2+z_2^2)/2\), and the power plus Jacobian factor is \((uv)^{b/2}(1-\rho^2)^b\). Thus (8) transforms to
\[
 C_a e^{-(u+v)/2}(uv)^{(a+b-1)/2}
 \rho^{a-1}(1-\rho^2)^{b-1/2} I_b(\rho)\,du\,dv\,d\rho ,
 \tag{9}
\]
where \(C_a=1/(2\pi\Gamma(a)\Gamma(b)^2)\) and
\[
 I_b(r)=\int_{(0,\infty)^2}(z_1z_2)^{b-1}
                   e^{-(z_1^2+2r z_1z_2+z_2^2)/2}\,dz_1dz_2 .
\]
For \(b>0\), \(I_b(r)\) is positive and finite on \(0\le r\le1\); the factor at \(r=0\) is an integrable dominating product, so continuity follows by dominated convergence. In particular it is bounded above and away from zero on this interval. The \(\rho\)-factor is integrable at both endpoints because \(a>0\) and \(b-1/2>-1\). Therefore (9) truly factorizes into three independent coordinates: \(u,v\) each have Gamma shape
\((a+b+1)/2=q\) and scale \(2\), and \(\rho\) has density proportional to the displayed third factor. For exact normalization of the last density, multiply that factor by \(C_a[2^q\Gamma(q)]^2\), since both \(u\) and \(v\) integrals equal \(2^q\Gamma(q)\). The total density is normalized already by its source (8). Thus \(\beta_x,\beta_y\) are independent Gamma\((q,1)\) and independent of \(\rho\).

We stress the known antecedent: Ding's 2026 Berkeley dissertation [5, Lemmas 4.4.6–4.4.8] proves independence of the whole normalized finite-graph edge field from the Gamma vertex potential field after averaging over Gamma conductances, and gives the normalized edge-field density. Formula (9) is a direct local derivation here (also valid by the limiting marginal property above). Independence itself is not claimed new.

### 2.2 Beta-product representation

Since \(w=\rho\sqrt{uv}\), \(w\sim\operatorname{Gamma}(a,1)\), and \(\rho,u,v\) are independent, for each nonnegative integer \(m\) their moments give
\[
 \mathbb E(\rho^{2m})
 =\frac{\Gamma(a+2m)}{\Gamma(a)}
   2^{-2m}\frac{\Gamma(q)^2}{\Gamma(q+m)^2}
 =\frac{(a/2)_m((a+1)/2)_m}{(q)_m^2}.
 \tag{10}
\]
The last equality follows by separating the even and odd factors in the rising product \((a)_{2m}\). Both second beta parameters in (6) are positive, and by the beta moment formula the product of two independent beta variables in (6) has the moments (10), since the sum of parameters equals \(q\) for each. Probability laws on \([0,1]\) are determined by their polynomial moments (uniform approximation by polynomials of continuous functions on that interval), proving (6).

For (7), let \(X=1-B_1,Y=1-B_2\). Write \(A_1=a/2,A_2=(a+1)/2,\ B_1'=3a/2+1/2,\ B_2'=3a/2\); the prime notation here denotes beta parameters, not new random variables. Their densities at small values satisfy
\[
 f_X(x)\sim \frac{\Gamma(q)}{\Gamma(A_1)\Gamma(B_1')}x^{B_1'-1},
 \qquad
 f_Y(y)\sim \frac{\Gamma(q)}{\Gamma(A_2)\Gamma(B_2')}y^{B_2'-1}.
\]
The event \(1-B_1B_2=X+Y-XY\le u\) forces \(0\le X,Y\le u\) because \(X+Y-XY\ge\max(X,Y)\). On the resulting square set \(X=u x,Y=u y\). Its indicator converges except on a null line to the simplex indicator \(x+y\le1\). For \(u\le1/2\) the density factors after extraction of their powers are bounded by a constant times \(x^{B_1'-1}y^{B_2'-1}\), integrable on the unit square. Dominated convergence and the beta integral
\(\int_{x,y\ge0,x+y\le1} x^{B_1'-1}y^{B_2'-1}dx\,dy=\Gamma(B_1')\Gamma(B_2')/\Gamma(B_1'+B_2'+1)\)
prove (7), since \(B_1'+B_2'=\zeta\). Independence for the separated edge pairs is the local joint-array independence following (3).

As a simpler consistency check, the residual \(\beta_x+\beta_y-W_e\) is itself independent of \(W_e\) and \(\operatorname{Gamma}(1+3a,1)\)-distributed. Apply the [3, Eq. (8)] Laplace transform at equal arguments \(\lambda\) to the two endpoints conditional on their incident weights. The internal-edge term is exactly \(e^{-\lambda W_e}\); after subtraction and integrating the external Gamma sum of shape \(6a\), the remaining transform is \((1+\lambda)^{-1}(1+\lambda)^{-3a}\). Small residuals alone would give a weaker trapping exponent than the exact determinant-based law above.

## 3. Almost-sure extreme two-site deficit and quenched first return

For \(R\ge2\) define
\[
 d_R=\min\{D_{\{x,y\}}:\ x,y\in\mathbb Z^2\setminus\{o\},
       \ |x|_1,|y|_1\le R,\ x\sim y\}.
\]
This minimum is positive for finite \(R\), and the sets over which it is taken increase with \(R\).

**Theorem 2.** Almost surely in the mixing environment,
\[
  \lim_{R\to\infty}\frac{\log d_R}{\log R}=-\frac2\zeta .
 \tag{11}
\]
Moreover, for every
\(\theta\in(\zeta/(\zeta+2),1)=((6a+1)/(6a+5),1)\)
there are deterministic finite \(A_{a,\theta}>0\) and an almost surely positive random \(c_\omega\) such that for all sufficiently large integers \(n\) (the threshold may depend on the environment),
\[
  \Pr^\omega_o(T_o^+>n)\ge c_\omega\exp(-A_{a,\theta}n^\theta),
 \quad T_o^+=\inf\{n\ge1:X_n=o\}.
 \tag{12}
\]
In particular \(\mathbf E_o^\omega e^{tT_o^+}=\infty\) for every \(t>0\), almost surely. This is a lower bound on the survival tail, not a matching upper bound.

To prove (11), (7) provides for small \(u\) deterministic constants \(c,C>0\) with
\(c u^\zeta\le\Pr(D_e\le u)\le C u^\zeta\),
the same law for every non-pin edge. There are at most \(C'R^2\) edges in the ball, so for any \(\delta>0\), the union bound gives
\[
 \Pr\{d_R\le R^{-2/\zeta-\delta}\}
       \le C''R^{-\delta\zeta}.
\]
Along dyadic radii \(R=2^j\) this is summable. For the other direction choose horizontal edges with left endpoint \((4m,4n)\), in a fixed rectangle inside the annulus \(R/2\le |x|_1\le R-2\) and with side lengths each a fixed positive multiple of \(R\); for all large \(R\) this gives at least \(c'R^2\) edges. For example use left endpoint coordinates in \([R/2,5R/8]\times[0,R/8]\), shrinking endpoints by fixed constants for integer constraints. The two endpoints lie in the annulus and ball for all sufficiently large \(R\). Their vertex pairs are disjoint and pairwise nonadjacent. By Theorem 1 the deficits on these edges are independent. For \(0<\delta<2/\zeta\),
\[
  \Pr\{\text{no such edge has }D_e\le R^{-2/\zeta+\delta}\}
       \le \exp(-c''R^{\delta\zeta}),
 \tag{13}
\]
which is summable even over integral \(R\). Borel–Cantelli for a countable sequence \(\delta\downarrow0\), and monotonicity of \(d_R\) across dyadic radii for the first inequality, proves (11). Equation (13) also gives, for any fixed \(0<\kappa<2/\zeta\), a trap with deficit at most \(R^{-\kappa}\) in the chosen annulus for all sufficiently large integer \(R\), almost surely. The trap may depend on \(R\) and \(\omega\).

Fix an environment satisfying these conclusions and the path bound (2). For a given \(\theta\) as in the statement, choose \(\kappa=\theta^{-1}-1\in(0,2/\zeta)\) and \(R=\lceil n^\theta\rceil\). For large \(n\), \(R<n\) and a trap edge \(e=\{x,y\}\) as above exists with \(|x|_1=r\le R\) and \(D_e\le R^{-\kappa}\). Both vertices are away from the root. First follow the prescribed path \(\gamma_x\) with probability \(q_x\ge C_\omega e^{-A_aR}\), which avoids the root after its first step. Then traverse the edge \(x,y\) back and forth for the remaining \(n-r\) steps. Since each of \(p_{xy},p_{yx}\) is at most one and their product is \(1-D_e\), each is at least \(1-D_e\), so this part has conditional probability at least \((1-R^{-\kappa})^{n-r}\ge\exp(-2n R^{-\kappa})\) for \(R\) large. It never visits \(o\). Therefore
\[
 \Pr_o^\omega(T_o^+>n)\ge
 C_\omega\exp(-A_aR-2nR^{-\kappa}).
\]
Both exponent terms are \(O(n^\theta)\) because \(1-\theta\kappa=\theta\). Absorbing ceiling constants proves (12). The construction is valid for each \(\theta\) in a countable dense set; monotonicity of the claimed lower bound in the exponent (a larger exponent gives a weaker lower bound) extends the almost-sure event to all admissible real \(\theta\). Finally a positive exponential moment would imply an exponentially decaying survival tail by Markov's inequality, contradicting (12).

This lower bound coexists with the fact that the same quenched chain has some finite return-time moments above order one [7]. Neither statement is an assertion about averaging over environments. In particular the much heavier annealed return power law in [1] and the annealed critical half-moment result are not rederived here.

## 4. The entire essential spectrum

**Theorem 3.** For almost every mixing environment, the self-adjoint transition operator \(P\) on \(\ell^2(\mu)\) has
\[
       \sigma_{\rm ess}(P)=[-1,1].
 \tag{14}
\]
In particular the \(L^2(\mu)\) Poincaré spectral gap at the top of the spectrum is zero, and the lazy transition \((I+P)/2\) has essential spectrum \([0,1]\). This is a statement about the normalized reversible Markov transition operator, not about the spectrum of \(H_\beta\). It makes no claim about spectral type inside the interval.

By stationarity and Jensen, \(P\) is a contraction on \(\ell^2(\mu)\); reversibility makes it self-adjoint. Its spectrum lies in \([-1,1]\). Conjugate by the unitary \(f\mapsto(\sqrt{\mu_x}f(x))_x\) to a symmetric operator \(S\) on ordinary \(\ell^2(\mathbb Z^2)\). The off-diagonal nonzero entries are
\[
 S_{xy}=\frac{c_{xy}}{\sqrt{\pi_x\pi_y}}
       =\frac{W_{xy}}{2\sqrt{\beta_x\beta_y}},\qquad x,y\ne o,\ x\sim y,
 \tag{15}
\]
using (4). This equality is needed only in finite neighborhoods far away from the pin. The diagonal is zero.

Fix \(0\le r<1\) and a small tolerance \(\epsilon>0\). Let \(x,y\) be neighboring distant vertices, and let \(D\) consist of these vertices and all their neighbors. There is a strictly positive-probability local event on which
\[
 |S_{xy}-r|<\epsilon,\qquad
 0\le S_{xz},S_{yz}<\epsilon
 \quad\text{for every other neighboring site }z
 \tag{16}
\]
(where only existing edges are included). We justify this without assuming independent normalized edge weights. Choose \(\beta_i\) on all sites of \(D\) in small open intervals around 1. Choose the internal edge \(W_{xy}\) in a small positive interval near \(2r\) (near zero but strictly positive if \(r=0\)), and all other edges of the finite induced graph on \(D\) in small positive intervals near zero. All external edges incident to \(D\) can be in arbitrary fixed positive bounded intervals, for example sufficiently small ones. The intervals can be chosen so that \(H_D=2\operatorname{diag}\beta-W_D\) is strictly diagonally dominant with positive diagonal throughout the indicated open boxes: at the two endpoints the internal row sum is near \(2r<2\); all other rows have small internal sum. Symmetry then gives positive definiteness. They can also be chosen so (15) implies (16). The finitely many specified weight intervals have positive probability by the full support of the Gamma edge distribution. Given those weights, the actual conditional density (3) is strictly positive on the open potential box since \(H_D>0\) and \(\eta_i\) are finite. Integrating first over that box and then over those weights shows the event has strictly positive unconditional probability. No uniform lower probability as \(\epsilon\to0\) is necessary.

Translate this local event to infinitely many widely separated placements of the same oriented edge, with their vertex sets \(D\) pairwise disjoint and nonadjacent and every placement away from the pin. Their joint local arrays are independent by the argument following (3), and the event probability is the same at each placement. Thus for every fixed tolerance \(\epsilon\), almost surely infinitely many placements satisfy (16). For each rational \(r\in[0,1)\) and integer \(m\ge1\) apply this with \(\epsilon=1/m\). On their countable intersection choose successively placements with pair supports disjoint and escaping to infinity.

On such a pair define unit vectors in ordinary \(\ell^2(\mathbb Z^2)\)
\[
 f_m^+=(\delta_{x_m}+\delta_{y_m})/\sqrt2,\qquad
 f_m^-=(\delta_{x_m}-\delta_{y_m})/\sqrt2 .
\]
On the two support vertices \(S\) acts through the single edge entry \(S_{x_my_m}\), and its squared norm on the complement is bounded by a fixed constant times the square of the largest off-pair incident entry, by bounded degree. Thus
\[
  \|(S-r)f_m^+\|_2\to0,\qquad
  \|(S+r)f_m^-\|_2\to0 .
\]
The vectors in each sequence have disjoint supports, hence are orthonormal and weakly converge to zero. The singular-sequence characterization of essential spectrum for a bounded self-adjoint operator implies \(r,-r\in\sigma_{\rm ess}(S)\). Take rational \(r\) dense in \([0,1)\) and use closedness of the essential spectrum; the entire interval \([-1,1]\) is contained. The reverse containment came from contraction. Unitary equivalence proves (14). The lazy statement follows by spectral mapping.

For clarity, zero Poincaré gap also follows directly from the traps, without any spectral terminology. For a two-site set \(A=\{x,y\}\) on a far trap, each outgoing probability from \(A\) is at most \(D_e\), because \(p_{xy},p_{yx}\ge1-D_e\). Its indicator has Dirichlet energy at most \(D_e\mu(A)\) and variance \(\mu(A)(1-\mu(A))\). By (13) choose far traps with deficits tending to zero; \(\mu(A)\to0\) by finiteness of stationary mass. The Rayleigh quotient tends to zero, directly proving zero Poincaré gap. We state the full essential spectrum because the elementary argument with arbitrary local entry values gives strictly more than this endpoint consequence.

## 5. Sources, scope and distinctions

Sabot–Tarrès–Zeng's potential density and its extension are established tools; they are quoted in the precise form (3) from [3] and [4]. Ding [5] gives the finite-graph normalized-edge independence structure, including the independent Gamma marginal vertex potential and normalized edge moment formulas. Our single-edge Beta-product law can equivalently be obtained from that moment structure; the explicit pair calculation above keeps the constants and limiting marginal normalization direct. We do not claim discovery of the normalized-edge field, a new field independence theorem, or a new mixing measure. The contributions are the exact two-site deficit law in the off-pin infinite transition model, its sharp spatial extreme exponent, the resulting explicit non-exponential quenched first-return lower bound, and the full essential spectrum of the normalized positive recurrent transition chain. The canonical path and localization inputs are [1,2]. General quenched return moments above the mean are handled separately by [7]. Merkl–Rolles ladder localization [8] is historical antecedent to spatial localization, but not an all-a planar spectral result. No result here identifies the optimal quenched return exponent, the local spectral measure, or the spectrum of the unnormalized supersymmetric random Schrödinger operator.

[1] B. Stone, *Planar linearly edge-reinforced random walk: all weights, finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027. https://github.com/blakestone-x/math/blob/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.md .

[2] B. Stone, *Logarithmic growth of the entire planar edge-reinforced random walk range at every initial weight*, January 1, 2027, Sections 2–3, particularly Eqs. (7),(11). https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/ExactLogarithmicRange-AroundOriginBallSandwich/paper.md .

[3] J. Wang and X. Zeng, *Exponential decay of fractional moments in the \(\mathbb H^{2|2}\) model on \(\mathbb Z^2\)*, arXiv:2610.10982v2, https://arxiv.org/pdf/2610.10982v2 . Printed Section 3, p.7, Eqs. (7),(8) (potential density and Laplace transform); also the two-vertex conditional formulas in Section 4.

[4] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, arXiv:1507.07944. https://arxiv.org/abs/1507.07944 . In particular Lemma 4 and the infinite potential law.

[5] Q. (Devon) Ding, *Aspects of Local Time Processes with Applications*, PhD dissertation, University of California Berkeley, UCB/EECS-2026-169, May 15, 2026. https://www2.eecs.berkeley.edu/Pubs/TechRpts/2026/EECS-2026-169.pdf . Chapter 4, Lemmas 4.4.6–4.4.8, printed pp.94–95, and subsequent normalized-edge moment and pathwise bounds. These finite-graph independence and normalization formulas are direct antecedents.

[6] R. Basu, A. Dhar, G. Kozma and P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1. https://arxiv.org/abs/2612.47168v1 . Remark 2 and the earlier return-tail context.

[7] B. Stone, *Quenched return-time moments beyond the mean for exponentially localized reinforced walks*, January 1, 2027, immutable companion in the same all-weight planar LERRW cluster: https://github.com/blakestone-x/math/blob/f86a1f306d019e6c267ffd66499484d2bc6adaff/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/QuenchedReturnMomentsBeyondMean/paper.md . Stationary hitting lemma and quenched higher moments; no matching stretched-exponential result.

[8] F. Merkl and S. W. W. Rolles, *Asymptotic behavior of edge-reinforced random walks*, Ann. Probab. 35 (2007), 115–140, DOI 10.1214/009117906000000674.

[9] C. Sabot and P. Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, J. Eur. Math. Soc. 17 (2015), 2353–2378; https://arxiv.org/abs/1111.3991 . The Gamma coupling representation is classical and used through [1].

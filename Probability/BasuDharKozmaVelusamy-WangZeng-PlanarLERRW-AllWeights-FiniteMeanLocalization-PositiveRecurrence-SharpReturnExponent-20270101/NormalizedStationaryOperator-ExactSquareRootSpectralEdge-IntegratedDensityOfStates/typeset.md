# Exact square-root integrated spectral edge for the stationary normalized operator of all-weight planar LERRW

Blake Stone — January 1, 2027

## Abstract

For every initial weight \(a>0\), the exponentially localized planar linearly edge-reinforced random walk has a stationary normalized-potential adjacency operator defined from its Gamma couplings and unpinned random potential. We prove that the integrated density of states of this operator has *exact square-root spectral edge mass* at both \(1\) and \(-1\), with an explicit coefficient involving the square root of the root stationary mass of the localized mixing chain. Equivalently its averaged even moments decay as an exact \(n^{-1/2}\) law. This edge exponent is independent of \(a\), and differs from the exponent \(3a+1/2\) of individual two-site trap deficits. The proof converts closed spectral walks into ordinary linearly reinforced paths with an exact factor depending on root visit count, then sums that factor by a beta mixture of a regenerative return generating function. It does not assume uniform quenched mixing estimates or integrability of inverse root stationary mass. The operator is stationary and differs from the symmetrized rooted quenched transition operator by a finite-rank perturbation at the pin; consequently their box-normalized spectral densities coincide. We do not identify the quenched local spectral measure at the pin or assert an optimal quenched first-return decay rate.

## 1. Definition and statement

Fix \(a>0\) on the nearest-neighbor square lattice. We use the joint law \((W,U,\beta)\), with iid \(W_e\sim\operatorname{Gamma}(a,1)\) (unit rate), positive \(U_x\), \(U_o=1\), and positive auxiliary potential \(\beta_x\), from the all-weight localization and retained-potential constructions [1,2]. The root is \(o=0\). Conditional on \((W,U)\), define the reversible transition chain \(P\) and its stationary probability by
\[
  c_{xy}=W_{xy}U_xU_y,\qquad
  \pi_x=\sum_{y\sim x}c_{xy},\qquad
  p_{xy}=\frac{c_{xy}}{\pi_x},\qquad
  \mu_x=\frac{\pi_x}{\sum_z\pi_z}.
 \tag{1}
\]
By [1] the total stationary mass is almost surely finite and positive; hence \(P\) is irreducible positive recurrent. Its path law averaged over the mixing law is exactly that of LERRW started from \(o\) with initial edge weight \(a\) on every edge (Sabot–Tarrès Gamma representation, retained in [1]). The symbol \(\mathbb E\sqrt{\mu_o}\) in the results means expectation under this exact mixing law. It is a strictly positive finite number in \((0,1]\). No explicit deterministic formula for it is needed.

Define the *stationary normalized* symmetric adjacency on ordinary \(\ell^2(\mathbb Z^2)\) by
\[
       T(x,y)=\frac{W_{xy}}{2\sqrt{\beta_x\beta_y}},\quad x\sim y ,
 \qquad T(x,x)=0 ,
 \tag{2}
\]
and zero on other pairs. The normalization uses \(\beta\) also at \(o\), so in general \(T\) is not the symmetrized Markov operator at the pin. We prove below that it is a bounded self-adjoint contraction, has a stationary ergodic law, and defines a nonrandom integrated density of states \(\nu\) by the averaged local spectral measure
\[
 \int f(\lambda)\,\nu(d\lambda)
   =\mathbb E\,\langle\delta_o,f(T)\delta_o\rangle
 \tag{3}
\]
for bounded continuous \(f\). It is supported on \([-1,1]\) and symmetric. Equivalently \(\nu\) is the almost-sure weak limit of empirical eigenvalue laws of principal-submatrix restrictions of \(T\) to growing centered lattice boxes.

**Theorem.** Set \(\alpha=2a,\ q=\alpha+1/2\). Then
\[
    m_n:=\mathbb E\, \langle\delta_o,T^{2n}\delta_o\rangle
       \sim \mathcal D_a\, n^{-1/2},
 \qquad
    \mathcal D_a=\frac{\Gamma(q)}{\Gamma(\alpha)}
                        \mathbb E\sqrt{2\mu_o}
 \tag{4}
\]
as \(n\to\infty\). The one-sided spectral edge masses have the exact asymptotics
\[
 \begin{aligned}
 \nu([1-\varepsilon,1])&\sim \mathcal C_a\sqrt{\varepsilon},\\
 \nu([-1,-1+\varepsilon])&\sim \mathcal C_a\sqrt{\varepsilon},
 \qquad
 \mathcal C_a=\frac{2\Gamma(2a+1/2)}{\sqrt\pi\,\Gamma(2a)}
                           \mathbb E\sqrt{\mu_o}
 \end{aligned}
 \tag{5}
\]
as \(\varepsilon\downarrow0\). In particular \(\nu\) has no atom at either endpoint. The symmetrized quenched Markov transition operator associated with (1) has the same integrated density of states in the box-normalized sense, but its rooted local spectral measure is different and has a stationary atom. Statements (4)–(5) concern \(\nu\), not that local rooted quenched spectral measure.

## 2. Exact normalized-field factorization

We recall the direct finite-graph potential law. Given deterministic nonnegative edge weights \(W\) on a finite graph of \(V\) vertices, set \(H=2\operatorname{diag}\beta-W\). For zero external pinning the conditional density of \(\beta\) is
\[
  (2/\pi)^{V/2}{\bf1}_{H>0}(\det H)^{-1/2}
      \exp(-\textstyle\sum_i\beta_i+\sum_{e}W_e)
      \prod_i d\beta_i .
 \tag{6}
\]
This is [3, Eqs. (7),(8)], originally the Sabot–Tarrès–Zeng random potential law, with the external pinning variant as usual. We consider the odd finite square tori used in the joint-limit construction [2], all with degree four once their sides are large enough. Multiply (6) by the iid Gamma\((a,1)\) weight densities. The factor \(e^{\sum_e W_e}\) cancels exactly against their exponentials. With
\[
  W_{ij}=2 T_{ij}\sqrt{\beta_i\beta_j},\qquad
  H=2\operatorname{diag}(\sqrt\beta)\,(I-T)\,
                   \operatorname{diag}(\sqrt\beta),
\]
we have \(\det H=2^V(\prod_i\beta_i)\det(I-T)\), and at fixed \(\beta\) the Jacobian of the edge weight changes is \(\prod_{\{i,j\}}2\sqrt{\beta_i\beta_j}\). Therefore the joint density of the normalized edge variables \(T_e>0\) and \(\beta_i>0\) factorizes, up to a normalizing constant, as
\[
 \left(\prod_i \beta_i^{\,2a-1/2}e^{-\beta_i}\,d\beta_i\right)
 \left({\bf1}_{I-T>0}\frac{\prod_e T_e^{a-1}}{\sqrt{\det(I-T)}}
                  \prod_e dT_e\right).
 \tag{7}
\]
Indeed each edge yields a factor \((\beta_i\beta_j)^{a/2}\); at a degree-four vertex this is \(\beta_i^{2a}\), and the determinant divides by \(\beta_i^{1/2}\). Positive definiteness after congruence is independent of \(\beta\). Since the full measure is normalized and the first factor has finite strictly positive total mass, this proves that the vertex variables are iid \(\operatorname{Gamma}(q,1)\) with \(q=2a+1/2\), independent of the entire normalized edge field.

The factorization is a known finite-graph antecedent, not a novelty assertion: Ding [5, Lemmas 4.4.6–4.4.8 and their ensuing normalized-moment formulas] proves it in the dissertation notation, including arbitrary initial edge weights. We have given the direct degree-four derivation to specify exactly the factors of two in (2).

The joint \((W,U,\beta)\) weak limit of the tori in [2] is on positive-coordinate spaces. For any finite set of normalized edge variables and any finite set of potential vertices, the normalized variables are continuous functions of finitely many positive coordinates. The finite-torus factorized laws consequently remain factorized in the marginal limits. In particular the infinite potential array is iid \(\operatorname{Gamma}(q,1)\) and independent of the entire normalized edge field (finite-cylinder factorization extends to the countable arrays by the monotone class theorem). The original edge weights remain iid \(\operatorname{Gamma}(a,1)\) by the same joint construction. The finite normalized edge laws are not claimed to be independent across arbitrary edges.

For any nonnegative integer edge counts \(k_e\) of finite support, the product identity \(W_e=2T_e\sqrt{\beta_x\beta_y}\) and the independent fields give the exact moment equality
\[
 \mathbb E\prod_e T_e^{k_e}
 =\frac{\prod_e(a)_{k_e}}
        {2^{\sum_e k_e}
           \prod_x(q)_{\frac12\sum_{e\ni x}k_e}} ,
 \tag{8}
\]
where the rising factorial for any real \(s\geq0\) is \((q)_s=\Gamma(q+s)/\Gamma(q)\). To see this directly, the expectation of \(\prod W_e^{k_e}\) factorizes by iid Gamma weights into \(\prod(a)_{k_e}\), while after the normalized-edge substitution independence of the potential yields the denominator. All these positive moments are finite; alternatively \(0<T_e<1\) from the positivity of two-site minors. Division by the strictly positive finite beta moments is valid. Formula (8), analogous to the finite normalized moment formula in [5], is used below only on finitely many edges of closed walks.

## 3. Exact closed-walk identity

For a fixed closed nearest-neighbor path \(\gamma=(x_0=o,x_1,\ldots,x_{2n}=o)\), write \(k_e(\gamma)\) for the count of traversals of the undirected edge \(e\) in its \(2n\) steps; let
\[
       N_x(\gamma)=\#\{j:0\le j<2n,\ x_j=x\}.
\]
This counts departures, not arrivals including the terminal point. Each visit departure uses one path edge incident to the site. Since the path is closed, every vertex also has the same number of arrivals as departures. Thus
\(\sum_{e\ni x}k_e(\gamma)=2N_x(\gamma)\). Equation (8) gives the expected product of its successive normalized edge entries:
\[
 \mathbb E\prod_{j=0}^{2n-1} T(x_j,x_{j+1})
     =\frac{\prod_e(a)_{k_e(\gamma)}}{2^{2n}\prod_x(q)_{N_x(\gamma)}}.
 \tag{9}
\]

For the LERRW started at \(o\), this very path has probability found by multiplying the successive reinforced transition rules. The numerator is \(\prod_e(a)_{k_e(\gamma)}\), since each time an edge is traversed its weight increases by one. At the root, the total incident weight before its \((j+1)\)-th departure equals \(4a+2j\): the first departure has no previous arrival, and thereafter each completed departure/arrival pair contributed two before the next departure. At any other vertex the total incident weight before its \((j+1)\)-th departure equals \(4a+2j+1\), including its first arrival. This count uses only the traversals incident to that vertex, so traversals at unrelated locations do not alter the denominator. Thus the reinforced path probability is exactly
\[
 \Pr_{\mathrm{LERRW},o}(\gamma)=
 \frac{\prod_e(a)_{k_e(\gamma)}}
      {2^{2n}(\alpha)_{N_o(\gamma)}
                 \prod_{x\ne o}(q)_{N_x(\gamma)}} ,
 \qquad \alpha=2a,\ q=\alpha+\tfrac12 .
 \tag{10}
\]
Dividing (9) by (10) yields the single root-visit factor
\[
                  f(N_o)=\frac{(\alpha)_{N_o}}{(q)_{N_o}} .
\]
There are finitely many length-\(2n\) paths from the root, so summing (9) over the closed ones gives the exact identity
\[
    m_n=\mathbb E_{\mathrm{LERRW},o}
      \left[{\bf1}_{\{X_{2n}=o\}}
           f\!\left(\sum_{j=0}^{2n-1}{\bf1}_{\{X_j=o\}}\right)\right] .
 \tag{11}
\]
At \(n=0\) both sides equal one with \(f(0)=1\). Odd path powers have zero root diagonal by bipartiteness. The identity (11) compares the averaged *stationary normalized* spectral moment to the reinforced path distribution in its original starting convention; it does not identify the rooted Markov spectral measure with that of \(T\).

## 4. From closed paths to the exact singularity of a generating function

Condition on a mixing environment \(\omega\) in (1) with positive recurrence. Let \(\tau=T_o^+/2\), where \(T_o^+=\inf\{j\ge1:X_j=o\}\) for its discrete Markov chain started at \(o\). The lattice is bipartite, so \(\tau\) is a positive integer. Let
\[
       F_\omega(z)=\mathbb E_o^\omega z^\tau,\qquad 0\le z<1 .
\]
Every nearest-neighbor transition is positive, so the return epochs are finite almost surely, and their successive half-lengths \(\tau_1,\tau_2,\ldots\) are iid by the strong Markov property. By Kac's formula
\(\mathbb E_o^\omega\tau=1/(2\mu_o)\).
The identity \(1-z^j=(1-z)\sum_{\ell=0}^{j-1}z^\ell\) and monotone convergence give
\[
       \frac{1-F_\omega(z)}{1-z}\longrightarrow \frac{1}{2\mu_o}
       \qquad(z\uparrow1),
       \qquad F_\omega(z)\le z,
 \tag{12}
\]
the latter because \(\tau\ge1\).

On the event \(X_{2n}=o\), the number of departures from the root during the steps \(0,\ldots,2n-1\) equals the number \(k\) of completed return cycles by time \(2n\). More explicitly this event with that count is
\(\{\tau_1+\cdots+\tau_k=n\}\) with \(k\ge1\), disjoint for different \(k\); for \(n=0\) the empty sum \(k=0\) applies. The count could be zero at other times only when \(n=0\), irrelevant to the closed-return event. Consequently the generating function of (11), using nonnegative Tonelli and the exact mixture law, is
\[
 M(z):=\sum_{n\ge0}m_n z^n
   =\mathbb E_\omega\sum_{k\ge0} f(k) F_\omega(z)^k .
 \tag{13}
\]
Every term is nonnegative and \(F_\omega(z)\le z<1\).

By the beta moment formula, if \(B\sim\operatorname{Beta}(\alpha,1/2)\) then
\(\mathbb E B^k=(\alpha)_k/(q)_k=f(k)\). Define
\[
       G(x)=\mathbb E_B\frac1{1-xB},\quad 0\le x<1 .
\]
As \(x\uparrow1\),
\[
 G(x)\sim C_\alpha(1-x)^{-1/2},
 \qquad C_\alpha=\frac{\sqrt\pi\,\Gamma(\alpha+1/2)}{\Gamma(\alpha)} .
 \tag{14}
\]
Here is a direct check for every \(\alpha>0\), including \(\alpha<1\). Let \(\delta=1-x\). The part of the beta integral with \(B\le1/2\) is bounded by two and negligible after multiplying by \(\sqrt\delta\). On \(1/2<B<1\), write \(y=1-B\) and then \(y=\delta t\). The scaled integral is
\[
 \frac1{\operatorname{B}(\alpha,1/2)}
 \int_0^{1/(2\delta)}
   \frac{(1-\delta t)^{\alpha-1}t^{-1/2}}{1+(1-\delta)t}\,dt .
\]
For small \(\delta\) the factor \((1-\delta t)^{\alpha-1}\) is bounded since \(1-\delta t\ge1/2\), and the remaining integrand is dominated by \(C t^{-1/2}/(1+t)\), integrable on \((0,\infty)\). Dominated convergence gives \(\int_0^\infty t^{-1/2}/(1+t)\,dt=\pi\), which proves the coefficient in (14).

Equations (12)–(14) imply, in each such environment,
\[
  \sqrt{1-z}\,G(F_\omega(z))\longrightarrow
              C_\alpha\sqrt{2\mu_o}.
\]
The random variable on the left is bounded from above by the *deterministic* \(\sqrt{1-z}\,G(z)\) since \(F_\omega(z)\le z\) and \(G\) is increasing. Formula (14) bounds this for \(z\) near one. Thus dominated convergence in the mixing environment yields the exact singularity
\[
     M(z)\sim C_\alpha\mathbb E\sqrt{2\mu_o}\,(1-z)^{-1/2}.
 \tag{15}
\]
In particular no negative moment of \(\mu_o\) or uniform quenched return-time estimate is used. The singularity comes from the factor for departures at the root and the finite mean of its return cycles, which is why its exponent is universal in \(a\) once positive recurrence holds.

## 5. The bounded operator and its nonrandom integrated density of states

We justify the operator assertions used to turn (15) into spectral asymptotics. The conditioning law (3) of the trap companion [6], equivalently [3, Eqs. (7),(8)] restricted to any finite \(D\), yields \(H_D=2\operatorname{diag}\beta_D-W_D>0\) almost surely for every finite set \(D\). After the positive diagonal congruence in Section 2, this gives \(I-T_D>0\) for every finite principal submatrix \(T_D\) of (2). Simultaneously, bipartite sign conjugation by \((-1)^{|x|_1}\) maps \(T_D\) to \(-T_D\). Hence \(I+T_D>0\) as well, and \(\|T_D\|\le1\). Taking the countable intersection over finite boxes suffices. The matrix \(T\) initially defines a symmetric operator on finitely supported vectors since degrees are bounded; the two-site inequality gives each entry at most one. For a finitely supported vector, take a finite box containing its support and all immediate neighbors. Its image under \(T\) is exactly that under \(T_D\) when both are extended by zero. Thus \(\|Tf\|_2\le\|f\|_2\). The unique bounded extension is real symmetric and self-adjoint with norm at most one. The bipartite conjugation identity extends globally, so its local spectral measures are symmetric (the unitary fixes each point vector up to sign). In particular (3) defines a probability on \([-1,1]\), and \(m_n=\int\lambda^{2n}\nu(d\lambda)\) is nonnegative and nonincreasing.

The infinite joint local law of \((W,\beta)\) is stationary: each fixed finite joint marginal comes from the finite-torus laws or the conditional density (3), which depend on the relative geometry and iid weights, without reference to the root of the \(U\) field. As shown following (3) in [6], vertex sets separated so that they are disjoint and nonadjacent have independent joint arrays of their incident weights and potentials. In particular the stationary normalized field has finite-range independence for observations supported on disjoint sufficiently separated bounded neighborhoods. This proves ergodicity, and also permits the following elementary direct spectral-law convergence.

For centered boxes \(B_R(o)\), let \(T_R\) be the principal submatrix, and let \(\nu_R\) be its empirical eigenvalue law, each eigenvalue of the finite matrix counted with multiplicity and total mass normalized by \(|B_R(o)|\). They are all supported on \([-1,1]\). For each fixed integer \(j\ge0\), \(\langle \delta_x,T^j\delta_x\rangle\) depends only on a finite neighborhood of radius \(j+1\) around \(x\) and has absolute value at most one. Its covariance with the analogous variable at \(y\) is zero if their dependency neighborhoods are sufficiently far apart, by the independence just proved. Thus the variance of their empirical average over the box is at most \(C_j/|B_R(o)|=O_j(R^{-2})\), summable over integral \(R\ge1\). Chebyshev and Borel–Cantelli imply almost-sure convergence of these averages to their stationary expected value \(m_{j/2}\) for even \(j\) and zero for odd \(j\). For all vertices whose distance to the exterior exceeds \(j\), the diagonal of the restricted \(T_R^j\) equals that of \(T^j\). The exceptional boundary layer has \(O_j(R)\) vertices, and both diagonal values are bounded by one. Therefore the average diagonal of \(T_R^j\) has the same limit. This average is \(\int\lambda^j\nu_R(d\lambda)\). Taking the countable intersection over \(j\), and using uniform polynomial approximation of continuous functions on \([-1,1]\), proves almost-sure weak convergence \(\nu_R\to\nu\). This is the asserted nonrandom integrated density of states. The same argument works for square boxes or diamond boxes; no boundary choice affecting a vanishing site fraction changes this proof.

Finally compare to the symmetrized transition operator \(S\) of (1) on ordinary \(\ell^2(\mathbb Z^2)\); its entries are \(c_{xy}/\sqrt{\pi_x\pi_y}\). As in [6, Eq. (4)], the off-root field relation \(\sum_{y}W_{xy}U_y=2\beta_xU_x\) holds exactly at all \(x\ne o\), passing from the finite tori by continuity of this finite-coordinate equality. Thus for edges with neither endpoint at the pin, \(S(x,y)=T(x,y)\). At the pin they may differ. Hence \(S-T\) is supported on the row and column of the root and has finite rank at most two, uniformly after restriction to any box. Their empirical eigenvalue counting functions on a box differ by at most \(2/|B_R(o)|\), by the standard rank inequality for Hermitian matrices (interlacing via the min-max principle), and therefore share the same limiting spectral law. The root stationary vector \((\sqrt{\mu_x})\) is an actual unit eigenvector of \(S\) at 1, with squared root amplitude \(\mu_o>0\). This emphasizes that integrated density of states is not the rooted local spectral measure of \(S\): isolated finite-rank effects do not survive empirical normalization. The bipartite eigenvector at \(-1\) is analogous. Nothing in (5) is asserted for the local quenched spectral measure of \(S\) at the pin.

## 6. Two Tauberian steps and the constants

We now convert the generating singularity into the pointwise moment law and then the spectral edge law.

We record the elementary Laplace scaling fact used in both steps, or equivalently the standard Karamata Tauberian theorem. Suppose \(\lambda_n\) are locally finite nonnegative measures on \([0,\infty)\), with
\(\int e^{-s x}\lambda_n(dx)\to c s^{-\rho}\) for every \(s>0\), \(c,\rho>0\). Then \(\lambda_n\) converges on compact intervals whose boundaries have zero limit mass to the measure with density \(c x^{\rho-1}/\Gamma(\rho)\). One proof is as follows. The Laplace bounds at \(s=1\) give uniform boundedness of the masses on each compact interval, hence subsequential weak convergence locally after extracting on successive compacts. For any \(s>0\), the tail beyond \(R\) of the \(e^{-sx}\)-weighted integrals is at most \(e^{-sR/2}\int e^{-(s/2)x}\lambda_n(dx)\), uniformly negligible as \(R\to\infty\). Thus each limit measure has Laplace transform \(c s^{-\rho}\). The density stated has exactly that transform by the gamma integral. It is the unique such locally finite measure: multiplying by \(e^{-x}\) produces finite measures whose Laplace transforms agree at all nonnegative \(s\); uniqueness follows, for example, by identifying the moments of the variable \(e^{-x}\in(0,1]\) and using polynomial density on \([0,1]\). The finite measures have no hidden mass at \(x=\infty\), and equality of their pushforwards implies equality of the original measures. Hence all subsequential limits agree; their atomless density gives convergence of compact interval masses at every finite positive endpoint. We will use the same argument for a continuously indexed family by applying it to arbitrary sequences tending to the stated limit.

First set \(C=C_\alpha\mathbb E\sqrt{2\mu_o}\) from (15). For integer \(n\) consider
\[
             \lambda_n=n^{-1/2}\sum_{k\ge0} m_k\delta_{k/n}.
\]
Its Laplace transform at \(s>0\) is \(n^{-1/2}M(e^{-s/n})\), which converges by (15) to \(C s^{-1/2}\). The fact just proved gives
\[
    \sum_{k=0}^{n}m_k\sim \frac{C}{\Gamma(3/2)}\sqrt n .
 \tag{16}
\]
Since \(m_n\) is nonincreasing, for any fixed \(0<h<1\) we have
\[
 \frac{\sum_{k=0}^{\lfloor(1+h)n\rfloor}m_k-\sum_{k=0}^{n}m_k}
      {\lfloor(1+h)n\rfloor-n}
 \ \le m_n\ \le\
 \frac{\sum_{k=0}^{n}m_k-\sum_{k=0}^{\lfloor(1-h)n\rfloor}m_k}
      {n-\lfloor(1-h)n\rfloor}.
\]
After multiplication by \(\sqrt n\) and taking limits using (16), the lower and upper coefficients are \(C/\Gamma(3/2)\) times \(((1+h)^{1/2}-1)/h\) and \((1-(1-h)^{1/2})/h\), respectively. Let \(h\downarrow0\); both approach \(C/(2\Gamma(3/2))=C/\sqrt\pi\). Using (14) proves (4).

For the spectral edge, push the symmetric probability \(\nu\) forward by \(\lambda\mapsto \lambda^2\), obtaining a probability \(\rho\) on \([0,1]\). Push its restriction to \((0,1]\) forward under \(u\mapsto y=-\log u\), obtaining a finite measure \(\eta\) on \([0,\infty)\). Any mass of \(\rho\) at zero is simply excluded and contributes nothing to positive moments. For integers \(n\ge1\),
\(\int e^{-ny}\eta(dy)=m_n\). Formula (4) and monotonicity in the Laplace parameter give for all real \(t\to\infty\),
\[
     \int e^{-t y}\eta(dy)\sim \mathcal D_a\, t^{-1/2}
\]
by squeezing between its values at adjacent integers. The rescaled measures \(\lambda_t(A)=\sqrt t\,\eta(A/t)\) on \([0,\infty)\) therefore have Laplace transforms tending to \(\mathcal D_a s^{-1/2}\). Apply the same elementary scaling fact at interval \([0,1]\) to obtain
\[
           \eta([0,h])\sim \frac{\mathcal D_a}{\Gamma(3/2)}
                              \sqrt h\qquad(h\downarrow0).
 \tag{17}
\]
There is no atom at \(y=0\), also immediate from \(m_n\to0\). Equivalently, since \(-\log(1-u)\sim u\) as \(u\downarrow0\),
\(\rho([1-u,1])\sim\mathcal D_a\sqrt u/\Gamma(3/2)\).

By the symmetry of \(\nu\), for \(0<\varepsilon<1\),
\[
 \nu([1-\varepsilon,1])
     =\tfrac12\rho([(1-\varepsilon)^2,1])
     \sim \frac{\mathcal D_a}{2\Gamma(3/2)}\sqrt{2\varepsilon}
     =\frac{2\Gamma(q)}{\sqrt\pi\,\Gamma(\alpha)}
           \mathbb E\sqrt{\mu_o}\sqrt{\varepsilon}.
\]
The same holds at the negative edge. This is (5), completing the proof.

## 7. Interpretation and scope

The density law (5) is an integrated spectral statement following from the exact closed-walk weight and the positive recurrence of the reinforced mixing chain. It is distinct from the single-edge trap deficit in [6], whose law has exponent \(3a+1/2\). Those local pair events therefore have a strictly smaller probability order at a small spectral scale for every fixed \(a>0\) than the full integrated edge mass. We do not make an assertion that a particular class of extended approximate eigenvectors accounts for all of the remaining edge mass. The identity (11) and the renewal generating function explain the exact exponent without an eigenfunction classification.

The finite normalized-field/Gamma factorization and its normalized moments are direct antecedents from Ding [5]. The random-potential and mixing representations are classical [3,4], and the positive recurrent all-weight planar normalization is [1,2]. Kac's recurrence formula, regeneration, elementary power-series Tauberian arguments and bipartite spectral symmetry are classical. The distinct conclusion is their exact integrated spectral-edge consequence in the all-weight localized planar model, with coefficient (5). Disertori–Rapenne–Rojas-Molina–Zeng [8] study precisely the related unnormalized random Schrödinger IDS and its strong-disorder square-root bounds up to a logarithmic factor. In particular normalization by the potential in (2) is essential; this is not a spectral-edge assertion for the unnormalized random Schrödinger matrix \(2\operatorname{diag}\beta-W\). It is also not an annealed return probability estimate: (11) inserts a root-visit factor that is not present in the ordinary LERRW return probability. No claim of absolutely continuous spectral type, analytic density in the interior, optimal quenched time decay, or new stochastic mixing representation is made.

## References

[1] B. Stone, *Planar linearly edge-reinforced random walk: all weights, finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027. https://github.com/blakestone-x/math/blob/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.md .

[2] B. Stone, *Logarithmic growth of the entire planar edge-reinforced random walk range at every initial weight*, January 1, 2027, Section 2 (joint potential limit). https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/ExactLogarithmicRange-AroundOriginBallSandwich/paper.md .

[3] J. Wang and X. Zeng, *Exponential decay of fractional moments in the \(\mathbb H^{2|2}\) model on \(\mathbb Z^2\)*, arXiv:2610.10982v2, https://arxiv.org/pdf/2610.10982v2 . Section 3, printed p.7, Eqs. (7),(8) give the potential density and Laplace transform.

[4] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, arXiv:1507.07944. https://arxiv.org/abs/1507.07944 ; C. Sabot and P. Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, J. Eur. Math. Soc. 17 (2015), 2353–2378, arXiv:1111.3991, https://arxiv.org/abs/1111.3991 .

[5] Q. (Devon) Ding, *Aspects of Local Time Processes with Applications*, PhD dissertation, University of California Berkeley, UCB/EECS-2026-169, May 15, 2026. https://www2.eecs.berkeley.edu/Pubs/TechRpts/2026/EECS-2026-169.pdf . Chapter 4, Lemmas 4.4.6–4.4.8, printed pp.94–95, and the following normalized-edge moment formula. These are exact finite normalized-field antecedents.

[6] B. Stone, *Exact two-site trap law and full quenched essential spectrum for all-weight planar edge-reinforced random walk*, January 1, 2027. Immutable companion, Sections 1–4, joint marginal, local trap law, pin distinction and full essential spectrum: https://github.com/blakestone-x/math/blob/3300ed3b27db86fe41189a60603cab9821a966e1/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/ExactTwoSiteTrapLaw-QuenchedEssentialSpectrum-StretchedExponentialReturns/paper.md .

[7] R. Basu, A. Dhar, G. Kozma and P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1. https://arxiv.org/abs/2612.47168v1 . Earlier all-weight localization question and annealed return-tail context.

[8] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531. https://ems.press/journals/jst/articles/14298632 ; arXiv:2211.10268v4, Eq. (21) and the following discussion. The operator there is the random Schrödinger matrix (with their constant-weight scaling), not the normalized adjacency (2).

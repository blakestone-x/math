# Nonuniqueness of intersection Minkowski measures at large powers, and an exact concavity–uniqueness equivalence

Blake Stone — 31 December 2026

## 1. Scope and statements

Meng, Xi, Yang and Zhang, *Intersection Measures and Their Minkowski Problems*, arXiv:2612.03201v1 (2 Dec 2026), https://arxiv.org/html/2612.03201v1, §7.2 asks if equality of their intersection measures forces translation, for every \(q>0\) and \(1\le k<n\). Their §7.2 observes that uniqueness together with existence would imply a Brunn–Minkowski-type inequality. Li, Wan and Zhang, *Brunn-Minkowski inequalities for chord integrals*, arXiv:2611.34385v2 (Nov 2026), https://arxiv.org/html/2611.34385v2, §10 raises the higher-section Brunn–Minkowski range (Problem 10.3) and chord-measure uniqueness range (Problem 10.4). Theorem 1.6 in the latter paper gives a precise supercritical failure of chord Brunn–Minkowski, while §10 emphasizes that failure alone does not give nonuniqueness. Here we supply the missing general variational mechanism, using attainment of the associated support budget and the two-sided first variation.

Theorem A (equivalence). For fixed \(n\ge2, 1\le k<n,q>0\), the following are equivalent on the class of all full-dimensional compact convex bodies:

(i) The measure \(F_{k,q}(K,\cdot)\) of Meng–Xi–Yang–Zhang determines \(K\) up to translation.

(ii) The homogeneous-root function \(J(K)=W_{k,q}(K)^{1/d}\), \(d=n-k+kq\), is concave under Minkowski interpolation, with equality at any interior interpolation time only for homothetic bodies.

The equivalence also holds on the subclass of origin-symmetric convex bodies, with “up to translation” replaced by exact equality. The symmetry-restricted proof maximizes only over symmetric bodies and uses even perturbations.

In particular any strict failure of the concavity produces two nonhomothetic bodies with exactly the same measure, and an equality case among nonhomothetic bodies under concavity does so as well. For failures exhibited by smooth strictly positively curved symmetric bodies and \(q>1\), the two resulting bodies can be taken origin-symmetric, \(C^{2,\alpha}_+\) for every \(0<\alpha<1\), with a common positive Lipschitz density.

Theorem B (all higher-section large-power nonuniqueness). For every pair \(n\ge2,\ 1\le k<n\) there exists a finite threshold \(Q(n,k)>1\) such that for every \(q>Q(n,k)\) the intersection Brunn–Minkowski inequality fails even for ellipsoids and fails already in its weaker geometric-mean form. In this whole range there are two distinct nonhomothetic origin-symmetric bodies of class \(C^{2,\alpha}_+\) for every \(0<\alpha<1\) with identical \(F_{k,q}\), having positive Lipschitz density.

For chords \(k=1\) the sharper explicit sufficient range \(q>n+1+\beta_*\), \(\beta_*\approx2.881467\) the exact constant defined in Li–Wan–Zhang Eq. (5.5), follows from Theorem A and their Theorem 1.6. This answers the large-q portion of their Problem 10.4. Their Brunn–Minkowski counterexample and its threshold are credited in full. We do not claim these nonuniqueness thresholds are optimal, nor solve the intermediate power ranges.

## 2. Exact objects and first variation

For Haar probability on the Grassmannian \(G(n,k)\) and Lebesgue measure \(dx\) on the orthogonal complement \(\xi^\perp\), use exactly Meng–Xi–Yang–Zhang (3.1):

\[
 W_{k,q}(K)=\int_{G(n,k)}\int_{\xi^\perp}
       \operatorname{vol}_k(K\cap(x+\xi))^q\, dx\,d\nu_k(\xi).
\]

It is positive for every full-dimensional body, invariant under translations and orthogonal maps, and homogeneous of degree \(d=n-k+kq>1\), all by change of variables. Write \(F_K=F_{k,q}(K,\cdot)\). For a body \(K\) and its support function \(h_K\), source Corollary 4.8 Eq. (4.16) gives \(\int h_K\,dF_K=d W_{k,q}(K)\). By their Theorem 5.1, for any continuous real perturbation \(f\), at \(K\) containing the origin internally and \(K_t=[h_K+tf]\) the Wulff body (small positive and negative t), one has

\[
 \left.\frac{d}{dt}\right|_{0}W_{k,q}(K_t)=\int f\,dF_K.       \tag{1}
\]

Their Lemma 6.1 states that \(F_K\) is a nonzero finite Borel measure not concentrated in any closed hemisphere and with vector first moment zero. From their defining formula (3.5), \(F_{\lambda K}=\lambda^{d-1}F_K\) for \(\lambda>0\), \(F_{K+a}=F_K\), and \(F_{RK}=R_\# F_K\) for orthogonal R.

These are the exact classical antecedents. In the following we recompute the scalar rescaling directly, since the displayed derivative and scaling in source v1 Lemma 6.2 use a minus sign and an exponent inconsistent with (4.16) and (3.5). In particular the correct measure degree is \(d-1\), not \(d\), and the Wulff derivative of \(W^{1/d}\) has \(d=n-k+kq\) in its denominator. The argument of Lemma 6.2 with these constants is sufficient.

We use also simple Hausdorff continuity of \(W\) for full-dimensional convex bodies, and upper semicontinuity including degenerates. Here is a direct justification. If compact convex \(K_j\to K\) in Hausdorff distance with a common bounding ball, for each fixed affine plane \(P=x+\xi\) the sections' upper limit is contained in \(K\cap P\); compactness in P shows \(\limsup \operatorname{vol}_k(K_j\cap P)\le \operatorname{vol}_k(K\cap P)\), including when the right side is zero. This is ordinary upper semicontinuity of volume of compact sets under outer Hausdorff neighborhoods. The integrands are bounded by a common constant over a finite-measure set of offset parameters, so reverse Fatou gives upper semicontinuity of \(W\). If \(K\) has no interior, its support lies in an affine subspace of dimension at most n−1. For almost every \(\xi\), its intersection with the directional linear subspace of \(K\) has dimension less than k (exceptional planes lying inside that proper subspace have Haar measure zero). Every section then has zero k-volume, so \(W(K)=0\). If \(K\) has interior, take an interior ball centered at \(z\) of radius r. Uniform support convergence with error ε implies \((1-\varepsilon/r)K+(\varepsilon/r) z\subseteq K_j\) for \(\varepsilon<r\). Monotonicity and homogeneity of \(W\) imply the lower limit at least \(W(K)\). Thus full-body continuity holds.

## 3. Variational attainment and derivative lemma

Let \(\mu\) be a finite nonnegative, nonzero Borel measure on the sphere with first moment zero and not concentrated on any closed hemisphere. Set \(B_\mu(K)=\int h_K\,d\mu\). Translation invariance follows from zero first moment, and scaling degree is one. For every full-dimensional K, \(B_\mu(K)>0\) by translating an interior point to zero. Use the ratio \(\Phi_\mu(K)=J(K)/B_\mu(K)\).

Exactly as in the proof of source Theorem 6.3, the supremum of \(\Phi_\mu\) is attained. For completeness, normalize \(B_\mu(K)=1\), translate K to contain the origin, and choose \(y\in K\) with maximal norm \(R\). The support function is at least \(R(u\cdot v)_+\), \(u=y/R\). The positive-part integral \(c(u)=\int (u\cdot v)_+d\mu(v)\) is strictly positive for each u by the hemisphere condition and continuous by dominated convergence. Its positive minimum bounds R by \(1/\min c\). Blaschke selection and uniform convergence of support functions now give a compact convex maximizer with \(B_\mu=1\). The upper semicontinuity just proved gives attainment, and the maximizer cannot be degenerate because \(J=0\) for degenerates and a ball has strictly positive objective. Translate it to contain the origin internally. If μ is even and the admissible class is restricted to origin-symmetric bodies, exactly the same argument works without translations; Hausdorff limits preserve symmetry and a symmetric full-dimensional body contains zero internally.

At *every* maximizer C, take any continuous perturbation f (even f in the symmetry-restricted class). For \(|t|\) small let \(C_t=[h_C+tf]\), with support function at most \(h_C+tf\), and hence \(B_\mu(C_t)\le B_\mu(C)+t\int f\,d\mu\). Both denominators are positive for small t. The function

\[
  \psi(t)=\frac{W_{k,q}(C_t)^{1/d}}
                  {B_\mu(C)+t\int f\,d\mu}
\]

is at most \(\Phi_\mu(C_t)\), which is at most \(\Phi_\mu(C)=\psi(0)\). It is differentiable at zero by (1). Thus differentiation gives

\[
   F_C=\frac{d W_{k,q}(C)}{B_\mu(C)}\,\mu.                   \tag{2}
\]

Indeed this follows from integrating f and comparing arbitrary tests. In the even case all even functions suffice since both sides of (2) are even. Directly choose

\[
  \lambda=\left(\frac{B_\mu(C)}{d W_{k,q}(C)}\right)^{1/(d-1)}
\]

to get \(F_{\lambda C}=\mu\). This proof is the exact variational existence mechanism, with the correct homogeneity, and does not assume uniqueness.

## 4. Proof of Theorem A

For arbitrary full-dimensional A and B, translations can place their origins internally without changing F, W, or any of the support budgets. Along each Minkowski segment \(A_t=(1-t)K+tL\), (1) applies at all interior t to \(f=h_L-h_K\) because \(h_{A_{t+s}}=h_{A_t}+sf\) is genuinely a support function for small positive and negative s. For \(\mu=F_{A_t}\), \(g(t)=J(A_t)\), we have the two-sided derivative and Euler identity:

\[
 g'(t)=\frac1d W(A_t)^{1/d-1}\int(h_L-h_K)\,d\mu,\qquad
 g(t)=\frac1d W(A_t)^{1/d-1}\int h_{A_t}\,d\mu.              \tag{3}
\]

(Suppress the subscripts of W for convenience.)

Suppose concavity fails for some K,L,t∈(0,1). Thus \(g(t)<(1-t)g(0)+t g(1)\). The weighted average of the two tangent-line values \(g(t)-t g'(t)\) and \(g(t)+(1-t)g'(t)\) equals \(g(t)\), so at least one endpoint has actual value strictly greater than its tangent value. Put \(A=A_t\), \(B\) this endpoint, and \(\mu=F_A\). By (3) this yields

\[
 J(B)>\frac1d W(A)^{1/d-1} B_\mu(B),\quad
 J(A)=\frac1d W(A)^{1/d-1} B_\mu(A).
\]

All budgets positive, so \(\Phi_\mu(B)>\Phi_\mu(A)\). By Section 3 a maximizer C has this strictly better ratio and satisfies \(F_{\lambda C}=\mu=F_A\). The maximizer C is not homothetic to A, because \(\Phi_\mu\) is invariant under translations and dilations. Thus neither is \(\lambda C\). If K,L are symmetric, A,B symmetric and use the symmetric restricted maximization throughout; all conclusions remain true. This step converts strict Brunn–Minkowski failure into actual equal-measure counterexamples, not just failure of a sufficient uniqueness argument.

Now suppose concavity holds, but has a nonhomothetic equality between K,L at an interior t. By concavity, the restriction g is then affine on the whole segment (subtract its chord, a nonnegative concave function vanishing at an interior point must vanish everywhere). Let A=A_t and μ=F_A. For every admissible body D, concavity of J along the segment A→D and the one-sided derivative at zero from (1) imply the support inequality

\[
 J(D)\le J(A)+\frac1d W(A)^{1/d-1}\int(h_D-h_A)\,d\mu
       =\frac1d W(A)^{1/d-1}B_\mu(D).                        \tag{4}
\]

Therefore A is a global ratio maximizer. Since g is affine, equality in (4) holds also for K and L by (3). Both are global ratio maximizers and hence satisfy (2), so both can be rescaled to the exact measure μ. Since they were not homothetic they remain nonhomothetic after rescaling. This proves the necessity of strictness.

Conversely assume concavity with equality only for homotheties. If \(F_A=F_B=\mu\), (4) with A as base gives \(J(B)\le J(A)^{1-d}W(B)\), using \(B_\mu(B)=dW(B)\), and the reversed inequality with B as base gives \(J(A)\le J(B)^{1-d}W(A)\). With \(W=J^d\), positivity and d>1, these inequalities force \(J(A)=J(B)\). Then equality holds at both endpoints of the tangent bound (4); along the Minkowski segment concavity puts J at least the chord, while the tangent bound puts J at most the same chord, so equality holds throughout. Thus A,B are homothetic. Homogeneity \(F_{\lambda A}=\lambda^{d-1}F_A\) and \(d>1,F_A\ne0\) force the dilation factor to be 1, proving translation uniqueness. For origin-symmetric bodies the translation is zero (a full-dimensional compact body has a unique symmetry center). The same proof on that restricted class gives the other equivalence.

In the smooth-data variant, assume a violation has been exhibited with \(K,L\in C^\infty_+\) and \(q>1\). Then \(A_t\) is \(C^\infty_+\) because the radius matrix of its support function is a positive linear combination of those of K,L. In this case (3.9) in Meng–Xi–Yang–Zhang gives the positive density

\[
 f_\mu(u)=q M(Z(u))\det(\nabla_S^2h_A(u)+h_A(u)I),\quad
 M(z)=\int_{G(n,k)}\operatorname{vol}_k(A\cap(z+\xi))^{q-1}d\nu_k.
\]

The companion theorem *Exact Hölder regularity for superunit intersection Minkowski data* proves that M has a positive lower bound on A and is Lipschitz on the positively curved boundary. Thus this density is positive Lipschitz. Its Section 5 then shows every realization of μ, in particular the rescaled maximizer, is \(C^{2,\alpha}_+\) for each \(0<\alpha<1\). We use only this proven companion regularity, not any unproven C∞ bootstrap.

## 5. A new high-power violation in every section dimension

Define
\[
 m_k(K)=\sup_{P\ {\rm affine}\ k\text{-plane}}\operatorname{vol}_k(K\cap P).
\]
For compact convex K this supremum is a maximum, and upper semicontinuity holds under Hausdorff convergence of compact convex sets, even when their dimension drops. Indeed the directions and closest-point offsets of relevant nonempty planes form a compact family when the bodies lie in a common closed ball. Along a convergent sequence of planes \(P_j=x_j+\xi_j\to x+\xi=P\), choose orthogonal maps \(R_j\to I\) taking \(\xi\) to \(\xi_j\) (e.g. orthonormal frames in local Grassmann charts). Identify each section isometrically with \(R_j^{-1}((K_j\cap P_j)-x_j)\subset\xi\). Every subsequential limit point lies in \((K\cap P)-x\), hence all the identified sections eventually belong to any fixed small neighborhood of that compact set inside ξ. Their limsup k-volumes are at most the volume of \((K\cap P)-x\), by continuity from above of Lebesgue measure of these neighborhoods. If this set is empty, eventually no sections occur by compactness. Apply this to a maximizing sequence of planes and also to a sequence of maximizing planes for \(K_j\). This proves both assertions.

Choose distinct k-dimensional subspaces E,F of R^n with \(\dim(E\cap F)=k-1\), for instance span the first k coordinate directions for E and replace e_k by e_{k+1} for F. They are exchanged by the involutive orthogonal transformation T swapping those two coordinates. Let \(K_0=B^n\cap E,\ L_0=B^n\cap F\), where B^n is the closed unit ball. Each is a unit k-ball so \(m_k(K_0)=m_k(L_0)=\omega_k\). Their midpoint \(A_0=(K_0+L_0)/2\) lies in B^n, and

\[
       A_0\cap S^{n-1}= (K_0\cap L_0)\cap S^{n-1}.           \tag{5}
\]

Indeed the midpoint of two vectors of norm ≤1 can have norm 1 only if they are identical unit vectors, by the strict convexity of the Euclidean ball. Conversely every common unit vector occurs as its own midpoint.

We claim \(m_k(A_0)<\omega_k\). If a section attained \(\omega_k\), its containing ball section \(B^n\cap P\) has k-volume at most \(\omega_k\), with equality only at a central plane P. The two sections would then have equal volume and \(A_0\cap P\subseteq B^n\cap P\), forcing equality as closed convex sets: a proper closed convex subset of a k-ball cannot have full volume since some interior neighborhood would be missing (the interior is dense). In particular the entire unit sphere in the k-plane P would lie in \(A_0\cap S^{n-1}\), hence in \(E\cap F\) by (5), impossible since its span has dimension k while \(\dim(E\cap F)=k-1\). This contradiction and attainment prove the strict gap. It holds for k=1 too, where the common unit-vector set is empty.

For \(\varepsilon>0\) let the smooth ellipsoid
\[
 K_\varepsilon=\{x:|P_E x|^2+\varepsilon^{-2}|P_{E^\perp}x|^2\le1\},\qquad
 L_\varepsilon=T K_\varepsilon,\qquad A_\varepsilon=(K_\varepsilon+L_\varepsilon)/2.
\]
The endpoints converge to \(K_0,L_0\), so the midpoint converges to \(A_0\) in Hausdorff distance. By the upper semicontinuity just proved, choose some fixed small \(\varepsilon>0\) for which \(m_k(A_\varepsilon)<\omega_k\). The endpoint contains its full central k-ball \(K_0\), so \(m_k(K_\varepsilon)\ge\omega_k\); in fact equality follows from containment in B^n for \(\varepsilon\le1\). All three bodies are origin-symmetric \(C^\infty_+\) (the midpoint support function is a sum of smooth support functions with strictly positive radius matrices).

For every full-dimensional convex K the \(L^q\)-norm of its section volume tends to \(m_k(K)\) as \(q\to\infty\):

\[
             W_{k,q}(K)^{1/q}\longrightarrow m_k(K).         \tag{6}
\]
Only the essential supremum issue requires proof. All section volumes are measurable, bounded and supported on a finite-measure set of affine offsets. The essential supremum is at most the maximum. Conversely take a maximizing section S in P and an interior ball center z of K. For \(0<a<1\), the shrunken slice \(S_a=(1-a)S+az\) lies in the parallel affine plane \(P_a\), and the distance from every point of S_a to the complement of K is at least a times the interior ball radius, by convexity. For every affine k-plane sufficiently close to \(P_a\), an isometric image of S_a lies in K, obtained by a small rotation and translation. The open family of such planes has positive measure for Haar direction and Lebesgue offsets (the local bundle coordinates have full support), so the essential supremum is at least \((1-a)^k m_k(K)\). Send a→0 to obtain equality. The standard finite-measure \(L^q\) limit then proves (6).

Fix the chosen ε. Since the right side in (6) is strictly smaller for \(A_\varepsilon\) than for \(K_\varepsilon\), there is a finite \(Q(n,k)>1\) beyond which
\[
   W_{k,q}(A_\varepsilon)<W_{k,q}(K_\varepsilon)=W_{k,q}(L_\varepsilon).
\]
The equality uses orthogonal invariance. This is failure of both the homogeneous-root concavity and the geometric-mean inequality at the midpoint, with equal endpoints in value. Apply Theorem A in the symmetric class and its smooth-data assertion. This proves Theorem B. No quantitative minimal threshold is claimed for k>1.

## 6. Explicit chord threshold and primary scope

Li–Wan–Zhang arXiv:2611.34385v2 Theorem 1.6 states ordinary chord Brunn–Minkowski fails for every \(q>n+1+\beta_*\) with \(\beta_*\in(2,3)\) defined in Eq. (5.5). Their v2 Theorem 1.6 and §5 give smooth strictly convex unconditional examples (if needed convolve support functions by a smooth rotational approximate identity and add a small ball, preserving symmetry and positive radius matrix; the strict inequality is stable by Hausdorff continuity). Their chord integral is the k=1 case, up to convention of an overall constant which does not affect concavity or uniqueness. Hence our abstract Theorem A upgrades their exact failure range to genuine nonuniqueness, with symmetric \(C^{2,\alpha}_+\) realizations of positive Lipschitz density, answering that range of their Problem 10.4. We explicitly do not claim their Brunn–Minkowski counterexamples or their threshold as new. The later adjacent *Brunn–Minkowski inequalities for chord integrals and fractional perimeters*, arXiv:2611.36482, proves uniqueness in other ranges including subunit powers and an interval slightly above n+3; we make no claim in those ranges. 

Classical antecedents: the same general variational strategy appears for dual curvature measures (e.g. arXiv:2608.01912, *The uniqueness and non-uniqueness of solutions to the even dual Minkowski problem*) in a different multiplicative-support setting. Here the exact additive-support ratio equivalence uses Meng–Xi–Yang–Zhang's measures and variation. Existing chord and intersection existence and variation are credited in full. The independent companion regularity on superunit intersection data is used solely to strengthen regularity of counterexample realizations. Current and historical exact scope checks found no matching additive-support equivalence or full large-power equal-intersection-measure result; the established chord counterexample ranges and dual-curvature antecedents are expressly credited.

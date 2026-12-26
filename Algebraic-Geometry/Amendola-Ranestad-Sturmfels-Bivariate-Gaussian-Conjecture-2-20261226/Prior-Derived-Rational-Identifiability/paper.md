# Prior-derived rational identifiability below the last parameter-admissible ranks in two and three variables

Mathematical manuscript, 26 December 2026. Internal cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: dc1fbdf511d241390d8b4f9f23df064b3bb988fc8257f025baada511957a1ecd.

26 December 2026. One short companion consequence of the all-degree bivariate and trivariate Gaussian moment secant dimension theorems. Explicitly based on the published identifiability criterion of Massarenti–Mella, not a new general identifiability theorem or separate named-conjecture count. No priority guarantee or statistical recovery claim.

## Exact result

Write \(G_{n,d}\subset\mathbb P^{B-1}\), \(B=\binom{n+d}{d}\), for the Gaussian moment variety of all moments of total order ≤d including zeroth moment. Put \(m=\binom{n+2}{2}\), number of affine cone parameters per Gaussian (weight, means, symmetric covariance), so dim \(G_{n,d}=m-1\) for d≥2.

For n=2, d≥3, every integer k≥1 with \((k+1)6\le\binom{d+2}{2}\) is generically rationally identifiable (unique Gaussian components and weights up to permutation over C). For n=3, d≥4, every k≥1 with \((k+1)10\le\binom{d+3}{3}\) has the same property. Equivalently the guaranteed range is \(1\le k<\lfloor B/m\rfloor\); the single-component model is trivially identifiable from degree2 regardless of these ranges. In perfect counts B/m integer this covers all strictly subgeneric ranks. If B/m noninteger, the last parameter-admissible rank \(\lfloor B/m\rfloor\) is **not** covered by this conclusion. Nor is the generic filling rank, any special parameter fiber, or any real numerical stability statement.

More generally, for every n and d≥3, if the (k+1)-secant is nondefective and \((k+1)m\le B\), this exact source criterion proves k-identifiability. Its application here uses the all-degree bivariate classification and the all-degree trivariate d≥4 classification from the two parent manuscripts; those are the new dimension inputs.

## 1. Exact Gauss-map nondegeneracy

Use the truncated polynomial ring
\[
 R_d=\mathbb C[t_1,\dots,t_n]/(\text{all monomials of total degree}>d),
 \qquad P_{\le2}\subset R_d
\]
for the vector space of polynomials of degree at most two. The linear invertible coordinate rescaling taking moments \(m_\alpha\) to exponential-generating coefficients \(m_\alpha/\alpha!\) identifies the ambient affine cone vector space with \(R_d\). The normalized moment vector of a Gaussian is the polynomial
\[
 E_{\mu,\Sigma}=\exp(\mu\cdot t+\tfrac12 t^\top\Sigma t)\pmod{\deg>d}
\]
with constant coefficient 1. It is a unit in the truncated ring. On the chart m_0=1 the Gaussian moment variety is exactly the graph of polynomial higher moments in its first and second moments: mean is recovered by first moments, covariance by second raw moment minus product of means. Thus this entire chart is smooth isomorphic to affine space of dimension m−1; polynomial graph closed in that affine chart and dense in projective closure.

The affine cone tangent vector space at \(E_{\mu,\Sigma}\) (vector lift of projective embedded tangent) is
\[
 T_{\mu,\Sigma} = E_{\mu,\Sigma}P_{\le2}.
\]
Indeed tangent directions to varying mean and independent diagonal/offdiagonal covariances multiply by the linear and quadratic monomials with nonzero scalars, and weight supplies the constant. Multiplication by a unit is invertible in \(R_d\), so dimension is exactly m and projective tangent dimension m−1.

Suppose two normalized affine-chart Gaussians have equal projective tangent spaces, hence equal affine cone tangent vector subspaces. Multiplying by \(E_{\mu,\Sigma}^{-1}\) gives
\[
 H P_{\le2}=P_{\le2},\qquad
 H=\exp((\mu'-\mu)\cdot t+\tfrac12 t^\top(\Sigma'-\Sigma)t)
   \pmod{\deg>d}.
\]
Because \(1\in P_{\le2}\), H itself belongs to \(P_{\le2}\), and its constant term is 1. Write H=1+L+Q with homogeneous degrees1,2. Since d≥3, the degree3 component of \(H t_1^2\in P_{\le2}\) is \(L t_1^2\), which must vanish as ordinary polynomial (there is no truncation at degree3). The ordinary polynomial ring is a domain, so L=0. Next the degree3 component of \(H t_1\in P_{\le2}\) is \(Q t_1\), forcing Q=0. Thus H=1, and comparison of its linear/quadratic coefficients yields \(\mu'=\mu,\Sigma'=\Sigma\). This argument works even at d=3; one does not need degree4 to detect covariance because the linear tangent multiplier suffices.

Hence the Gauss map is injective on the dense smooth affine chart. In particular its generic fibers are zero-dimensional: no positive-dimensional irreducible component of a fiber through an affine-chart point can avoid that open chart, and there is only one point in the chart with its tangent space. Equivalently the variety has nondegenerate Gauss map, i.e. is not 1-tangentially weakly defective in the precise sense of the cited papers. We make no assertion that it is not weakly defective in the stronger ordinary hyperplane-contact sense, and no claim the whole projective closure smooth. The variety is irreducible and reduced (taken as reduced closure of polynomial image), and nondegenerate because its zero-covariance points contain the degree-d Veronese of the affine mean chart, whose span is entire P^{B−1} by polynomial linear independence.

## 2. Exact published criterion and parameter conventions

Direct primary Massarenti–Mella, *Bronowski's conjecture and the identifiability of projective varieties*, arXiv:2210.13524 https://arxiv.org/pdf/2210.13524 , Theorem1.5 p3 (lines131–137), works over algebraically closed characteristic zero and states: for irreducible nondegenerate projective X of dimension n_X, if \((h+1)n_X+h\le N\), X has nondegenerate Gauss map, and X is not (h+1)-defective, then X is h-identifiable. The ambient bound is explicitly necessary, not interchangeable with full-ambient nondefectivity. Their own Theorem4.11 p19 applies precisely this criterion to univariate Gaussian moments, giving h<floor((d+1)/3), a prior result not claimed here.

The earlier Casarotti–Mella, *From non-defectivity to identifiability*, JEMS25 (2023), DOI10.4171/JEMS/1198, definitive PDF https://ems.press/content/serial-article-files/32818?nt=1 , Corollary22 p924, directly inspected, requires irreducible reduced nondegenerate, not1-twd, and generically finite kth abstract secant; it proves non-(k−1)-twd if k>2dim X (or non-dominant and k≥2dim X), then identifiability by Prop14 p918. The later Massarenti–Mella Theorem1.5 is stronger and removes the large-component threshold; it is the one used here. Neither theorem requires global smoothness if the nondegenerate Gauss condition is independently established.

Apply the later theorem with n_X=m−1, N=B−1, h=k. Its ambient bound becomes
\[
 (k+1)(m-1)+k\le B-1
 \iff (k+1)m\le B.
\]
By the parent exact dimension theorems, for n=2 every (k+1)-secant is nondefective, and for n=3,d≥4 every one is also nondefective. Thus all three hypotheses hold in the displayed ranges, giving the unique general k-secant projective plane. To identify the component points even under a convention of identifiability as unique plane, use the generalized trisecant lemma of Chiantini–Ciliberto, *Weakly defective varieties*, Trans. Amer. Math. Soc. 354 (2002), 151–178, Proposition 2.6, in the exact form stated by Ranestad et al., *A real generalized trisecant trichotomy*, J. Algebra 694 (2026), 703–729, Theorem 1.1, direct primary https://seigal.github.io/ranestad2026real.pdf p704. For a reduced irreducible nondegenerate projective variety \(X\subset\mathbb P^{B-1}_{\mathbb C}\) of dimension \(m-1\), the span of k general points meets X in exactly those k points if \(k+(m-1)<B\). Here \((k+1)m\le B\) implies the strict inequality since \((k+1)m-(k+m-1)=k(m-1)+1>0\). Hence the unique plane indeed yields exactly the k generic Gaussian projective points, not just their span. The ambient inequality ensures these secants are below or at the parameter budget; no false inference from a filled ambient secant with positive-dimensional source fibers.

The generic component points lie in m0=1 (dense affine chart) and are linearly independent: their cone linear-combination map is generically finite in this parameter-admissible range by the parent dimension theorem, so a linear dependency would give a positive-dimensional weight fiber; alternatively general k points are independent whenever the irreducible variety spans the ambient and k≤B. Once points fixed, weights unique up to common scalar, then exactly unique after sum weights=1. Means and covariance recover each uniquely from first and second moments. Therefore the geometric h-identifiability result is precisely generic finite-to-one **degree one up to permutation** for normalized component-parameter tuples, not merely uniquely determined span; in characteristic zero this gives rational identifiability on the permutation quotient. Special configurations, zero weights, covariance positivity, or noise robustness are not claimed to obey generic conclusions. For single component this reconstruction is elementary already at d2.

## 3. Scope and prior

This is an explicit application of the established Massarenti–Mella criterion to newly determined secant dimensions; their univariate application and general theorem are fully credited. It does not claim a new proof of the general criterion, a separate named open-problem resolution, identifiability at the excluded highest rank, or an extension to arbitrary n without additional nondefectivity hypotheses. Direct primary theorem/definition and ambient rank conventions checked. The parent bivariate and trivariate dimension manuscripts remain exactly preserved; their earlier “no rational identifiability claim” was appropriate to their dimension-only proofs. The present separate consequence gives only the ranges stated, checked in two independent cold audits and exact final fidelity audit. No external acceptance or first-priority assertion.

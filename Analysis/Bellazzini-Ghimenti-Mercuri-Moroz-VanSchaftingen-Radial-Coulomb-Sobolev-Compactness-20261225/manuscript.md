# Compactness at the logarithmic radial Coulomb–Sobolev endpoint

**Private mathematical proof candidate, 25 December 2026; independent audit and provisional priority review required.**

## 1. Source question and exact answer

J. Bellazzini, M. Ghimenti, C. Mercuri, V. Moroz, and J. Van Schaftingen, *Sharp Gagliardo–Nirenberg inequalities in fractional Coulomb–Sobolev spaces*, Transactions of the American Mathematical Society 370 (2018), 8285–8310, DOI 10.1090/tran/7426, arXiv:1612.00243, explicitly ask in Section 1.5.2 (arXiv PDF p. 7, https://arxiv.org/pdf/1612.00243) about compactness at the borderline radial embedding of Coulomb order α=1 and Lebesgue exponent 2(2qs+1)/(2s+1). Their example is d=2,s=1/2,q=2, relevant to the graphene model. The following gives a full answer, including the dilation-degenerate line if that line is not implicitly excluded by their surrounding hypotheses.

For d≥2, s>0, 1≤q<∞, put
\[
 {\cal D}(u)=\|u\|_{\dot H^s(\mathbb R^d)}^2,\qquad
 {\cal E}(u)=\iint_{\mathbb R^d\times\mathbb R^d}
   \frac{|u(x)|^q|u(y)|^q}{|x-y|^{d-1}}\,dx\,dy.
\]
The Coulomb–Sobolev space here is the space of functions with both quantities finite, as in that paper, with norm equivalent to \({\cal D}^{1/2}+{\cal E}^{1/(2q)}\). Its radial subspace is denoted \(E^{s,1,q}_{\mathrm{rad}}\). Let
\[
 p=\frac{2(2qs+1)}{2s+1},\qquad \vartheta=\frac{1}{2s+1}.
\]
In particular \(p\ge2\).

**Theorem.** The continuous embedding
\[
 E^{s,1,q}_{\mathrm{rad}}(\mathbb R^d)\longrightarrow L^p(\mathbb R^d)
\]
is compact if and only if
\[
 q(d-2s)\ne d+1.
\]
For every s≥d/2 compactness therefore holds for all finite q≥1. In particular it holds in the specified graphene example \(E^{1/2,1,2}_{\mathrm{rad}}(\mathbb R^2)\hookrightarrow L^3(\mathbb R^2)\).

The proof below gives a quantitative approximation estimate: subdividing each dyadic radial shell into L equal radial intervals and taking a fixed-degree moment-matching polynomial on each yields
\[
 \|u-\Pi_L u\|_{L^p}^p\le
 C(\log L)^{-(1-\vartheta)}{\cal D}(u)^\vartheta
 {\cal E}(u)^{1-\vartheta}\quad (L\ge L_0(d,s,q)).
 \tag{1}
\]
Each \(\Pi_L\) maps bounded sets into relatively compact sets in \(L^p\) away from the dilation-degenerate line. The logarithmic angular interaction is essential; it is not merely a repetition of the source's non-endpoint compactness proof.

### Prior and scope

The 2018 source establishes the continuous nonradial endpoint inequality (Theorem 3.1), subcritical/local compactness (Lemma 6.1), and radial compactness away from the relevant endpoints (Theorem 1.5). Its Appendix A, especially (A.1) and the α=1 calculation, explicitly identifies the logarithmic upper Coulomb estimate for a single thin shell. We credit these facts and do not claim the endpoint continuous inequality or thin-shell logarithmic behavior as discoveries. Instead the proof uses a logarithmic *lower* bound on every radial subinterval, sums a coefficient-matched local approximation inequality, and controls both ends of the radial domain. This yields compactness at precisely the unresolved endpoint.

A. Mallick and H.-M. Nguyen, arXiv:2406.06926 (2024; published Math. Z.), *Gagliardo-Nirenberg inequalities in fractional Coulomb-Sobolev spaces for radial functions*, continue the interpolation problem for 0<s≤1 and more general Sobolev integrability. Their Theorem 1.5 establishes optimality of a necessary interpolation constraint when 0<α≤1, and thin-shell estimate (3.5) contains the same logarithmic upper interaction at α=1. This is related prior, but that paper's result concerns continuous inequalities (theorem under a strict failure condition), not the compactness assertion here. We make no claim of improving the allowed Lebesgue range.

The direct WRS catalogue search for 1612.00243 had zero matches, and broad Coulomb Sobolev returned two unrelated density-inversion records. Actual Hexagon site radial Coulomb Sobolev returned zero; author Bellazzini returned one unrelated gravity-amplitude paper. Evidence Press direct releases index had no matches for Coulomb-Sobolev, Bellazzini, or radial compactness. Our internal mathematics repository exact source ID, full author group, and radial Coulomb Sobolev compactness had zero matches. Conventional primary searches found the exact source and the above Mallick–Nguyen refinement, not a later proof of this particular compactness. As usual this screen is provisional, not a guarantee of priority.

We use the source's Theorem 3.1 (continuity) and Lemma 6.1 (local L¹ compactness), and classical fractional Sobolev and Hardy inequalities. For the latter, the standard fractional Hardy inequality in dimension d, valid for 0<σ<d/2, is
\[
 \int |F(x)|^2|x|^{-2\sigma}\,dx\le C_{d,\sigma}
     \|F\|_{\dot H^\sigma}^2;
\]
see, e.g., R. L. Frank, E. H. Lieb and R. Seiringer, *Hardy–Lieb–Thirring inequalities for fractional Schrödinger operators*, JAMS 21 (2008), 925–950, or the classical Fourier-transform proof. The use here requires only σ<1, d≥2. No physical, numerical, or model-validation claim is made.

## 2. A scale-invariant one-dimensional local approximation lemma

For an interval I of length \(\ell>0\), define the intrinsic homogeneous energy \(h_s(f;I)\) as follows. If s=m is an integer \(m\ge1\), let
\[
 h_s(f;I)=\int_I |f^{(m)}|^2.
\]
If s=m+σ, integer m≥0 and 0<σ<1, let
\[
 h_s(f;I)=\iint_{I^2}
   \frac{|f^{(m)}(r)-f^{(m)}(t)|^2}{|r-t|^{1+2\sigma}}\,dr\,dt .
\]
Let Q_I be the projection onto the polynomials of degree at most m−1 in the integer case, or m in the noninteger case, matching moments on I against that polynomial space. It is defined as the \(L^2\)-orthogonal polynomial projection for \(L^2\) functions, and by the same finite nonsingular moment system for \(L^1\). Its kernel is the nullspace of those moments. Uniformly over all intervals, after affine rescaling, this fixed-dimensional projection satisfies
\[
 \|Q_I f\|_{L^\infty(I)}\le C_s\ell^{-1}\int_I |f|,\qquad
 \|Q_I f\|_{L^q(I)}\le C_s\|f\|_{L^q(I)}.
 \tag{2}
\]
Indeed the moment Gram matrix on the unit interval is positive definite and the polynomial basis functions are bounded; the second assertion follows from the first by Hölder.

For s,q,p,ϑ as above,
\[
 \int_I |f-Q_I f|^p
 \le C_{s,q}h_s(f;I)^\vartheta
       \left(\int_I |f|^q\right)^{2(1-\vartheta)}.
 \tag{3}
\]
The constant is independent of ℓ. Here and below energies are squared Sobolev seminorms, so exponents in (3) are not norm exponents.

To prove (3) on the unit interval, put \(g=f-Q_I f\). The homogeneous seminorm of g equals that of f. Ordinary bounded-interval Poincaré with the prescribed moments gives \(\|g\|_{H^s(I)}^2\le C h_s(f;I)\). One proof is by contradiction on the normalized \(H^s\) unit sphere with the moments zero. Rellich compactness into \(H^{s'}\), choosing s'<s and s'≥m in the noninteger case (and s'=m−1 in the integer case), yields a strongly convergent sequence in the lower derivatives. If the top seminorm tends to zero its limit is a polynomial of the indicated degree; the moments force that polynomial to be zero. The lower-order terms and top seminorm then both tend to zero, contradiction. The limit polynomial assertion follows from distributional derivatives or from a vanishing fractional difference of the m-th derivative.

Use a bounded extension from \(H^s(I)\) to \(H^s(\mathbb R)\) that is also bounded on \(L^q\) on this interval. For completeness such an extension can be obtained by finitely many reflected/dilated copies at each endpoint and a smooth cutoff. Choose coefficients \(c_j\), \(1\le j\le m+1\), so \(\sum_j c_j(-j)^k=1\) for \(0\le k\le m\), using the invertible Vandermonde system; this matches every derivative through order m across a boundary. Near zero put \(\widetilde g(-t)=\sum_j c_j g(jt)\), for small positive t, using the analogous right endpoint at 1. Cut off inside the two reflected regions, away from the gluing points. For integer s this preserves weak derivatives through order m without jumps. For fractional s it bounds the m-th derivative Gagliardo seminorm: cross-boundary differences are sums of terms \(g^{(m)}(x)-g^{(m)}(jt)\) because the derivative coefficients sum to one. The cross denominator \((x+t)^{1+2σ}\) controls \(|x-jt|^{-(1+2σ)}\) up to a constant in the needed inequality \( (x+t)^{-1-2σ}\le C_j |x-jt|^{-1-2σ}\), by \(|x-jt|\le j(x+t)\). Change variables jt at each term. Derivative terms from smooth cutoff are bounded by the existing inhomogeneous H^s norm; the two distant boundary pieces have denominators bounded away from zero. This proves the claimed \(H^s\) bound. The finite-copy extension and cutoff also bound every \(L^q\) norm by change of variables. Let \(\widetilde g\) be this extension.

The homogeneous one-dimensional Gagliardo–Nirenberg inequality at the required exponents is
\[
 \|\widetilde g\|_{L^p(\mathbb R)}^p
 \le C\|\widetilde g\|_{\dot H^s(\mathbb R)}^{2\vartheta}
       \|\widetilde g\|_{L^q(\mathbb R)}^{2q(1-\vartheta)}.
 \tag{4}
\]
For clarity its exponent range can be checked directly. If p>q, then \(s>1/2-1/p\), so a low/high frequency split at dyadic frequency N bounds the norm by
\[
 C N^{1/q-1/p}\|\widetilde g\|_q+
 C N^{1/2-1/p-s}\|\widetilde g\|_{\dot H^s}.
\]
The first term uses a smooth convolution low-pass kernel and Young's inequality; the second is the convergent geometric sum of the high-pass band Bernstein estimates from L² to \(L^p\), valid since \(p\ge2\) and the displayed exponent is negative. Optimization gives (4), since
\(1/p=\frac{2\vartheta}{p}(1/2-s)+
       \frac{2q(1-\vartheta)}{pq}\).
If p<q, necessarily s<1/2 and \(2/(1-2s)<p<q\): interpolate the one-dimensional homogeneous Sobolev bound at \(2/(1-2s)\) with \(L^q\), giving the same exponents. If p=q, necessarily s<1/2 and q is the same homogeneous Sobolev exponent. In that case the Sobolev bound gives \(\|\widetilde g\|_p^{2\vartheta}\le C\|\widetilde g\|_{\dot H^s}^{2\vartheta}\); multiply by the remaining \(L^p\) power. These cases cover all q≥1, including q=1. The identity \(2\vartheta+2q(1-\vartheta)=p\) was used. Thus no strict inequality assumed at the one-dimensional critical exponent.

Apply (4) to the extension and use (2) and the just-established Poincaré estimate. This gives (3) on the unit interval. Under affine dilation to length ℓ, \(h_s\) scales as \(\ell^{1-2s}\), the q integral as ℓ, and
\[
 \vartheta(1-2s)+2(1-\vartheta)=1.
\]
Hence the constants in (3) do not depend on ℓ.

## 3. Shell partition and logarithmic lower interaction

Take an integer L≥100 (larger fixed lower bound harmless). Partition the positive radial axis into dyadic shells \([R,2R)\), \(R=2^j\), \(j\in\mathbb Z\), and each shell into L disjoint half-open intervals I of length \(\ell=R/L\). For I in this shell let \(A_I=\{x:|x|\in I\}\) and for radial \(u(x)=v(|x|)\) set
\[
 e_I(u)=\iint_{A_I^2}
       \frac{|u(x)|^q|u(y)|^q}{|x-y|^{d-1}}\,dx\,dy.
\]
Then
\[
 \sum_I e_I(u)\le {\cal E}(u),\qquad
 e_I(u)\ge c_d R^{d-1}\log L\left(\int_I |v|^q\right)^2.
 \tag{5}
\]
The sum bound is the disjointness of \(A_I^2\) and nonnegativity of the kernel. For the second bound fix \(r,t\in I\) and a unit direction ω. Integrate over unit directions ω' with angle \(\phi=\angle(\omega,\omega')\) between \(2/L\) and a fixed small positive constant (e.g. 1/4). Since \(|r-t|\le R/L\), on that region \(|r\omega-t\omega'|\le C R\phi\). Spherical surface measure in this angular variable is a constant times \(\sin^{d-2}\phi\,d\phi\), comparable to \(\phi^{d-2}d\phi\) there, including d=2. Consequently the angular kernel integral is bounded below by \(c R^{-(d-1)}\int_{2/L}^{1/4}d\phi/\phi\ge c'R^{-(d-1)}\log L\) for sufficiently large L. Including radial Jacobians \(r^{d-1}t^{d-1}\) and integrating both radii proves (5). This proof uses only the angular region away from zero and therefore needs no treatment of singular coincident radii.

## 4. Intrinsic radial Sobolev decomposition at arbitrary order

We establish the uniform bound
\[
 \sum_I R_I^{d-1}h_s(v;I)\le C_{d,s}{\cal D}(u),
 \tag{6}
\]
where R_I is the lower radius of its dyadic parent shell. We first work with smooth radial u with finite energies and finite \(L^p\) norms of derivatives whenever used; smooth mollifications suffice as explained below.

If s=m≥1 integer, the repeated radial directional derivative satisfies
\(v^{(m)}(r)=(\omega\cdot\nabla)^m u(r\omega)\).
Thus \(|v^{(m)}(r)|\le |D^m u(r\omega)|\) for the ordinary full ordered derivative tensor. Integrating over every direction and over disjoint I, where \(r^{d-1}\asymp R_I^{d-1}\), proves (6) by Plancherel.

Now let \(s=m+\sigma\), m≥0 integer, 0<σ<1. Write \(G=D^m u\) as an ordered derivative tensor (scalar G=u for m=0). For \(r,t\in I\), \(\delta=|r-t|>0\) and directions satisfying
\(\delta/R\le\angle(\omega,\omega')\le2\delta/R\),
we have
\[
 |v^{(m)}(r)-v^{(m)}(t)|^2\le
 C_m\Big(|G(r\omega)-G(t\omega')|^2
             +(\delta/R)^2|G(t\omega')|^2\Big).
 \tag{7}
\]
Indeed contract the first derivative tensor against \(\omega^{\otimes m}\), the second against \((\omega')^{\otimes m}\); subtract and use that the change in those unit contractions is \(O_m(|\omega-\omega'|)\). For m=0 the error term is absent. The norm \(|G(t\omega')|\) depends only on t by rotational covariance of derivatives of a radial function.

On this direction band \(|r\omega-t\omega'|\asymp\delta\) and angular measure per ω is comparable to \((\delta/R)^{d-1}\). Multiply (7) by the kernel \(|r\omega-t\omega'|^{-d-2\sigma}\), include radial Jacobians, and integrate over both directions. The left coefficient of the squared derivative difference is comparable to
\(R^{d-1}\delta^{-1-2\sigma}\).
Integrate r,t in I. We obtain
\[
 R^{d-1}h_s(v;I)
 \le C\iint_{A_I^2}
       \frac{|G(x)-G(y)|^2}{|x-y|^{d+2\sigma}}\,dx\,dy
     + C R^{d-3}\ell^{2-2\sigma}\int_I |G(t)|^2\,dt .
 \tag{8}
\]
For the error term simply integrate \(\delta^{1-2\sigma}\) in r over length ℓ, giving \(C_\sigma\ell^{2-2\sigma}\). Summing the first terms is bounded by \(C\|G\|_{\dot H^\sigma}^2=C{\cal D}(u)\) by the standard fractional difference identity and Plancherel. Since \(\ell\le R\), the second terms are bounded after summing by
\[
 C \int_{\mathbb R^d}|G(x)|^2 |x|^{-2\sigma}\,dx
 \le C\|G\|_{\dot H^\sigma}^2=C{\cal D}(u)
\]
using the fractional Hardy inequality stated in Section 1. Notice that 0<σ<d/2 in all dimensions under consideration, even if s≥d/2; no Hardy inequality at order s was assumed. This proves (6), uniformly in L, for every s>0.

### Regularization justification

The source's continuous embedding implies u∈\(L^p\), p≥2 finite. Mollify with a radial smooth compactly supported nonnegative approximate identity \(\eta_\epsilon\) of total mass one. Then \(u_\epsilon=\eta_\epsilon*u\) is smooth radial, tends to u in \(L^p\), and all \(D^m u_\epsilon\) belong to \(L^p\) by Young's inequality. Its homogeneous Sobolev norm does not increase since the multiplier \(|\widehat\eta_\epsilon|\le1\). For its Coulomb energy, Jensen gives \(|u_\epsilon|^q\le\eta_\epsilon*|u|^q\); the nonnegative Riesz potential of order 1/2 preserves domination, and the energy equals a fixed positive constant times the squared \(L^2\) norm of that potential (source Eq. (3.2)). Young therefore gives \({\cal E}(u_\epsilon)\le{\cal E}(u)\). All Fourier-to-Gagliardo and Hardy applications for \(G=D^m u_\epsilon\) are valid: if necessary approximate it by smooth Fourier band-pass truncations deleting frequencies below ε and above \(1/\epsilon\), with uniformly bounded cutoffs. They converge in \(\dot H^\sigma\) by dominated convergence and in \(L^p\), \(1<p<\infty\), by the standard approximate-identity and vanishing low-pass limits. Fatou gives the same difference and Hardy bounds for G. In particular no polynomial ambiguity of homogeneous norms arises from these \(L^p\) functions. Integer orders are direct Plancherel. The estimates needed below pass from smooth radial functions to general u because u_\epsilon→u in \(L^p\), hence on each fixed \(A_I\) in \(L^1\), and the polynomial coefficients depend continuously on those radial local \(L^1\) integrals; apply Fatou to the global sum of residuals. This suffices without asserting additional density in any stronger norm.

## 5. Global logarithmic piecewise-polynomial approximation

Define \(\Pi_L u(x)=Q_Iv(|x|)\) for \(|x|\in I\). Values on radial boundaries and the origin are immaterial. Apply (3) to each I, multiply by \(R^{d-1}\), and use (5):
\[
 \int_{A_I}|u-\Pi_Lu|^p
 \le C\left(R^{d-1}h_s(v;I)\right)^\vartheta
            \left(e_I(u)/\log L\right)^{1-\vartheta}.
\]
Here the factors \(R^{d-1}\) cancel exactly, since the two exponents sum to one. Summing by Hölder with conjugate exponents \(1/\vartheta\), \(1/(1-\vartheta)\), and then using (6) and (5), gives precisely (1), with a constant independent of L. The proof just given initially for smooth u extends by the regularization paragraph. This is the key uniform approximation by a fixed-dimensional radial profile on each interval.

The exponent \(1-\vartheta>0\) because s>0. Hence the residual \(L^p\) norm tends to zero uniformly over every bounded Coulomb–Sobolev set as \(L\to\infty\). The operators \(\Pi_L\) are well-defined linear operations on the local radial \(L^1\) profiles. In particular (1), combined with the source continuous endpoint embedding, ensures \(\Pi_Lu\in L^p\).

## 6. Compactness of each polynomial approximation away from the critical line

Define
\[
 b=d-2s-(d+1)/q.
\]
Assume b≠0. Fix L for this entire section. From (2) and Hölder,
\[
 \int_{A_I}|\Pi_Lu|^p\le
 C R^{d-1}\ell^{1-p/q}
       \left(\int_I |v|^q\right)^{p/q}
 \le C_L R^{d-(d+1)p/(2q)} {\cal E}(u)^{p/(2q)}
 = C_L R^{b/(2s+1)}{\cal E}(u)^{p/(2q)} .
 \tag{9}
\]
The Coulomb lower bound (5) was applied with the global energy as an upper bound for \(e_I\). Constants may depend on fixed L, and the final exponent equality follows by substituting \(p\). Each shell has exactly L intervals. Thus (9) sums over the dyadic extreme where its R-power decays: near infinity if b<0, and near zero if b>0. It proves uniform \(L^p\) tail mass small for the polynomial approximants on that side.

When s<d/2, put \(P_*=2d/(d-2s)\). The classical homogeneous Sobolev inequality gives \(\|u\|_{P_*}\le C{\cal D}(u)^{1/2}\); the representative is unambiguous because u has finite \(L^p\). For general u it also follows by the same band-pass approximation and Fatou used above. Applying (2) and Hölder now with exponent \(P_*\) gives
\[
 \int_{A_I}|\Pi_Lu|^p
 \le C(R^{d-1}\ell)^{1-p/P_*}\|u\|_{P_*}^{p}
 \le C_L R^{d(1-p/P_*)}{\cal D}(u)^{p/2}.
 \tag{10}
\]
The sign of \(1-p/P_*\) is opposite that of b, since \(p<P_*\) is equivalent to \(q(d-2s)<d+1\). Therefore (10) sums geometrically at the other radial extreme: near zero if b<0, and near infinity if b>0. This is why neither radial direction has uncontrolled polynomial tails off the critical line.

If s≥d/2, b<0 automatically, so (9) still controls the infinity direction. The other direction is handled by a finite higher Lebesgue exponent \(P'>p\) for which
\(\|u\|_{P'}\le C(\|u\|_p+\|u\|_{\dot H^s})\).
This standard inhomogeneous estimate follows immediately by splitting frequencies at one: low frequencies via smooth convolution and Young from \(L^p\) to \(L^{P'}\), high frequencies by summing \(L^2\)-to-\(L^{P'}\) Bernstein factors \(2^{j(d/2-d/P'-s)}\), whose exponent is strictly negative even when s=d/2. Alternatively use the source's known continuous range for s≥d/2. The same polynomial estimate as (10), now with P' and the bounded higher norm, produces the positive power \(R^{d(1-p/P')}\) controlling the origin tail. Thus no critical-order Sobolev embedding into \(L^\infty\) has been used.

On finitely many remaining shells, \(\Pi_L\) is a finite-dimensional moment operator. By the source Lemma 6.1, from any bounded sequence \(u_n\) one may extract a subsequence converging in \(L^1\) on every finite ball (a diagonal argument). For each fixed annulus away from zero, this yields convergence of all radial moment integrals in (2), so the polynomial approximants converge there in \(L^p\). Bounds (9) and (10), or its P' version, give uniformly small omitted tails after choosing sufficiently many shells, with constants fixed for this L. Hence the same subsequence \(\Pi_Lu_n\) is Cauchy in global \(L^p\). This proves relative compactness of the approximants.

Finally, for a bounded sequence choose a single subsequence locally \(L^1\)-convergent as above, independent of L. For any tolerance first choose fixed large L by (1) so the residual norm is uniformly smaller than that tolerance, then take two far-out elements of that subsequence, whose projected approximants are Cauchy by the preceding argument. The full sequence along the subsequence is Cauchy in \(L^p\) by the triangle inequality, hence converges. The order of choices is important: there is no requirement that the constants in the polynomial tail estimates be independent of L. This proves compactness whenever b≠0.

## 7. Dilation line and exact scope

If \(q(d-2s)=d+1\), then s<d/2 and \(p=P_*\). Choose a nonzero smooth compactly supported radial u. For \(\lambda\to\infty\) put
\[
 u_\lambda(x)=\lambda^{(d-2s)/2}u(\lambda x).
\]
The homogeneous Sobolev norm and \(L^{P_*}\) norm are unchanged. The Coulomb energy scales by
\(\lambda^{q(d-2s)-(d+1)}=1\), so the sequence is bounded in the source space. It tends to zero almost everywhere off the origin while its \(L^p\) norm remains positive. No subsequence can converge in \(L^p\), establishing noncompactness in this degenerate scaling case. Thus the condition of the theorem is exact. If the source already intended to exclude the scaling line, the answer to its question is affirmative throughout its intended nondegenerate range.

The proof establishes compactness at \(\alpha=1\), not an extension of the known continuous exponent range, and does not address the distinct \(\alpha>1\) boundary or radial symmetry-breaking questions. The exact theorem includes arbitrary integer and noninteger s because only a fractional remainder order \(\sigma<1\) enters the Hardy estimate in (8).

**End of proof candidate.**

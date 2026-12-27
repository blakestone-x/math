# Fixed-dimensional face counts in high-dimensional Poisson–Delaunay/Voronoi tessellations: exact mean equivalent from Kabluchko's complex integral
AI-assisted companion dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional.

## Source and priority
Edelsbrunner–Nikitenko–Reitzner, *Expected sizes of Poisson–Delaunay mosaics and their discrete Morse functions*, AAP49 (2017) 745–767, arXiv1607.05915, §6 Question1 explicitly asks high-dimensional asymptotics of C^d_{l,k} and D^d_k. The concurrent companion Edelsbrunner-Nikitenko-Reitzner-PoissonDelaunay-Morse-Question1-AllFixed-IntervalIndices-Sharp-HighDimension-Asymptotic-Binomial-Ratio-SignedSimplex-BP-Laplace-Companion-20261227.md gives every fixed pair of interval indices, including exact diagonal asymptotic. The current companion handles the other half of the question, total count at each fixed face dimension k while all upper interval indices up to d remain present. It does not infer this by an invalid fixed-index interval sum.

Crucially, exact expected f-vectors at every finite d are already prior: Z. Kabluchko, *Angles of random simplices and face numbers of random polytopes*, Adv. Math.380 (2021) 107612, arXiv1909.13335 (https://arxiv.org/pdf/1909.13335), Theorem2.1 physical p8 gives a complex integral for all α>0 and k, and Theorem2.8 pp12–13 gives residues for typical Poisson–Voronoi cell when dk even; Remark2.10 gives all-face intensity by cell-face incidence. We use Theorem2.1 with α=d, not the parity-limited residue. These exact finite formulas and prior face-count existence are fully credited. The sole new candidate is their uniform asymptotic evaluation for fixed codimension, with exact prefactor and no parity restriction.

Other important prior: Hörrmann–Hug–Reitzner–Thäle, *Poisson polyhedra in high dimensions*, Adv.Math.281 (2015), 1–39, and Kabluchko–Thäle–Zaporozhets, arXiv1805.01338v3 Theorem1.25, give asymptotics for fixed low-dimensional faces of high-dimensional typical Poisson–Voronoi cell, not fixed codimension here. M. Irlbeck and T. Müller, *On the shape of the typical Poisson-Voronoi cell in high dimensions*, arXiv2506.02607 https://arxiv.org/pdf/2506.02607, Theorem6 physical p4 establishes the d-th-root exponential limit for the random fixed-codimension count in probability, with identical base L_k below; Proposition7 concentrates defining simplices near regular shape. Direct p4 following Theorem6 explicitly defers finer asymptotics to forthcoming work, and §4 p25 reiterates open refinements. We do not claim their probability theorem or the regular-simplex exponential base as new; here we prove exact expected counts with polynomial prefactor, not concentration. Conventional current exact-title and fixed-codimension mean/prefactor queries located no follow-up with the proposed equivalent. The current author pages list source and 2026 thesis, which may contain further material not verified. Current live repo exact IDs 1909.13335 and 1607.05915 returned no exact hit at research time, excluding the concurrent parent. Specialty priority provisional, not first-priority assertion.

## Statement
Let V_d be the Palm-typical cell of a stationary Poisson–Voronoi tessellation in R^d, with any positive intensity. Let f_{d−k}(V_d) count its faces of codimension k. Write D_k^d for the ENR intensity of all k-dimensional Poisson–Delaunay simplices at unit Poisson intensity (not only critical or maximal interval faces). Fix any integer k≥1 and let d→∞ over *all* integers. Then
\[
 L_k=\sqrt{k+1}\left(\frac{k+1}{k}\right)^{k/2},\qquad 
 \boxed{\mathbb E f_{d-k}(V_d)\sim
 \frac{e^{-k}(2\pi)^{k/2}}{\sqrt\pi\,k!\sqrt{k}(k+1)^{k/2}}
 \; d^{(3k-1)/2}L_k^d.}
\tag{1}
\]
Exactly D_k^d=\mathbb E f_{d-k}(V_d)/(k+1) by Voronoi–Delaunay duality and (k+1)-fold cell incidence (Kabluchko Remark2.10). In conjunction with concurrent exact interval asymptotic
\[
 C^d_{k,k}\sim \frac{\Gamma(k)}{(k+1)!}\frac{\sqrt{2k}(2\pi)^{(k-1)/2}}{(k+1)^{k/2}}
 d^{(k-1)/2}L_k^d,
\]
we obtain particularly simple relative asymptotic
\[
 \boxed{D_k^d\sim \frac{d^k}{e^k k!}\,C^d_{k,k}.}
\tag{2}
\]
Thus the fraction of k-simplices critical, in the sense of the ratio of their intensities, is asymptotic to e^k k!/d^k. With arbitrary Poisson intensity λ, both simplex intensities multiply by λ, mean cell counts independent of λ. k=0 is trivial D_0^d=1 and each cell has one full-dimensional face, separately. No growing-k statement or probability concentration beyond prior.

## 1. Exact all-parity complex integral
Put
\[
 c_d=\frac{\Gamma((d+1)/2)}{\sqrt\pi\Gamma(d/2)},\qquad
 I_d(x)=\int_0^x(\sin y)^{d-1}\,dy.
\]
For integer d≥2, I_d is entire (path independent). Kabluchko Theorem2.1 with α=d and his polar identity E f_{d−k}(V_d)=E f_{k−1}(conv Π_{d,d}) gives
\[
 \mathbb E f_{d-k}(V_d)
 =\binom dk(d/c_d)^d\frac1\pi
 \int_\mathbb R(\cosh u)^{-(d^2+1)}
 \left[\frac12+i c_d\int_0^u(\cosh v)^{d-1}\,dv\right]^{d-k}du.
\]
By beta integral c_d I_d(π/2)=1/2. Thus the bracket equals c_d I_d(π/2+iu) and the denominator sin(π/2+iu)=cosh u. For fixed k let r=arctan√k∈(0,π/2). By contour deformation to the vertical line Re x=r,
\[
 \mathbb E f_{d-k}(V_d)=
 \binom dk \frac{d^d c_d^{-k}}\pi
 \int_{\mathbb R}\frac{I_d(r+it)^{d-k}}{\sin(r+it)^{d^2+1}}\,dt.
\tag{3}
\]
The integrand is analytic in the strip r≤Re x≤π/2, no zeros of sin there. For fixed d≥k and d≥2, |I_d(x)|=O_d(e^{(d−1)|Im x|}) uniformly in the strip (integrate first along real then vertical); |sin x| grows like e^{|Im x|}. Thus horizontal closing segments vanish at infinity (exponent of decay d²+1−(d−k)(d−1)=d(k+1)−k+1>0). Orientation dx=i dt cancels identically on both vertical integrals. This deformation directly handles odd dk where the residue approach would fail.

Define g_d(x)=d I_d(x)/sin(x)^d. Equation (3) becomes
\[
 \mathbb E f_{d-k}(V_d)=\binom dk \frac{d^k c_d^{-k}}\pi
 \int_\mathbb R g_d(r+it)^{d-k}\sin(r+it)^{-dk-1}\,dt.
\tag{4}
\]

## 2. Uniform complex endpoint expansion
For every fixed T<∞, on x=r+it, |t|≤T, one has
\[
 g_d(x)=\sec x\left(1-\frac{\tan^2 x}{d}+O_{r,T}(d^{-2})\right),
\tag{5}
\]
uniformly. Integration by parts must retain the first correction because the power d−k grows linearly.

Differentiate sin^d x/cos x to get d sin^{d−1}x+sin^{d+1}x/cos²x. Therefore
\[
 I_d(x)=\frac{\sin^d x}{d\cos x}-\frac{J_1(x)}d,\quad
 J_1(x)=\frac{\sin^{d+2} x}{(d+2)\cos^3 x}-\frac{3J_2(x)}{d+2},
\]
where J_1=∫ sin^{d+1}y/cos²y dy, J_2=∫ sin^{d+3}y/cos⁴y dy. A third integration by parts yields
\[
 J_2(x)=\frac{\sin^{d+4}x}{(d+4)\cos^5 x}
 -\frac5{d+4}\int_0^x\frac{\sin^{d+5}y}{\cos^6 y}\,dy.
\]
Integrate on the path 0→r→r+it. All cos denominators have modulus≥cos r>0. On the path |sin y|≤|sin x| because sin increases on [0,r] and |sin(r+is)|²=sin²r+sinh²s increases with |s|. Path length≤r+T, final |sin x| bounded above by constant_T and below by sin r>0. Thus J_2/sin^d x=O_{r,T}(1/d). Substituting through the first two identities gives
g_d=sec x−sin²x/[(d+2)cos³x]+O_{r,T}(d^-2), exactly (5). Since cos bounded and bounded away from0, dividing by sec x is uniform. This argument avoids delicate endpoint stationary phase in complex integration.

## 3. Global tails and the real saddle
Fix k, choose T≥2 sufficiently large (constant in d). On |t|≥2 the same real-plus-vertical path gives a uniform tail bound
\[
 |g_d(r+it)|\le B_r/|\sin(r+it)|,\qquad d\ge2.
\tag{6}
\]
Indeed on vertical segment s≥1 derivative of log|sin(r+is)| equals sinh s cosh s/(sin²r+sinh²s), bounded below by positive c_r (e.g. minimum over [1,∞)); compare |sin(r+is)|≤|sin(r+it)|e^{−c_r(t−s)}. Integrate the (d−1)-st power over 1≤s≤t to get ≤|sin x|^{d−1}/[c_r(d−1)]. Earlier fixed path through r+i has |sin|≤|sin x|e^{−c_r(t−1)} and bounded length, also contributes ≤C_r|sin x|^{d−1}/d for t≥2. Multiply by d and divide by |sin x|^d. Negative t follows conjugation. Since |sin(r+it)|≥b e^{|t|} for |t|≥2, (6) bounds the integrand in (4) by B_r^{d-k}|\sin x|^{-d(k+1)+k−1}. For T sufficiently large depending only on k,r this yields tail integral O(q^d L_k^d/d) for some q<1, by directly integrating exponential in |t|. This is exponentially negligible relative to the main L_k^d/√d; no cancellation is needed in the tails.

On the compact interval |t|≤T, (5) implies uniform relative expansion of the integrand in (4):
\[
 g_d(x)^{d-k}\sin(x)^{-dk-1}
 =(\cos x)^{-d}(\sin x)^{-kd}
 \frac{\cos^k x}{\sin x}e^{-\tan^2 x}(1+O_{r,T}(d^{-1})).
\tag{7}
\]
Raising the small relative correction to d−k is justified by the convergent logarithm near1, uniform on compact segment; cos and sin have no zero there. The exponential first factor has modulus strictly maximized at t=0, since both |sin(r+it)| and |cos(r+it)| grow strictly with |t| (the latter squared is cos²r+sinh²t). On any compact subinterval away from0 its modulus is smaller than at0 by a fixed exponential ratio^d. The amplitude is bounded on the compact segment. Hence only small t matters.

Locally use analytic branches \(F(x)=-\log\cos x-k\log\sin x\), real at r. Then
\[
 F'(r)=\tan r-k\cot r=0,\quad F''(r)=\sec^2r+k\csc^2r=2(k+1),
\quad e^{F(r)}= (k+1)^{(k+1)/2}/k^{k/2}=L_k.
\]
Along vertical x=r+it, Taylor F=F(r)−(k+1)t²+O(t³), with real part≤F(r)−c t² in a fixed small neighborhood. Scale t=s/√d. Equation (7), bounded amplitude, uniform error and Gaussian domination imply by DCT
\[
 \int_\mathbb R g_d(r+it)^{d-k}\sin(r+it)^{-dk-1}dt
 \sim L_k^d d^{-1/2}\sqrt{\frac{\pi}{k+1}}\,
 \frac{\cos^k r}{\sin r}e^{-k}.
\tag{8}
\]
The complex integral has a strictly positive real leading factor; symmetry under conjugation and local limit guarantee no hidden sign/cancellation. Tail and compact-away contributions already negligible in absolute value. Note \(\cos r=(k+1)^{-1/2}\), \(\sin r=\sqrt{k/(k+1)}\).

Finally c_d∼√(d/(2π)), binom(d,k)∼d^k/k!. Multiplying the prefactor in (4) by (8) gives
\[
 \frac{d^{3k/2}}{\pi}\frac{(2\pi)^{k/2}}{k!}
 d^{-1/2}\sqrt{\frac{\pi}{k+1}}
 \frac{(k+1)^{(1-k)/2}}{\sqrt{k}}e^{-k} L_k^d,
\]
exactly (1). Every d integer parity permitted. Dividing by k+1 and comparing concurrent diagonal equivalent gives (2) by elementary cancellation.

## 4. Consequences and limitations
For example k=1, average number of facets of typical cell is asymptotic to d 2^d/e, and all Delaunay edge intensity to d2^{d−1}/e. Critical-edge intensity is exactly 2^{d−1} (classical midpoint empty-ball argument), so critical fraction∼e/d. For general fixed k, (2) gives polynomial suppression by d^{-k} with exact coefficient; this does not mean typical counts of critical and all faces concentrate at their expectations.

Combined with the separate all fixed l,k interval proof, this resolves both C^d_{l,k} and D^d_k asymptotics for fixed indices in original ENR Question1. The larger question with index sequences growing with d is not addressed; no claim that fixed-index result controls all interval types uniformly. The exact finite-dimensional typical-cell f-vector is Kabluchko prior. The exponential base was already known for typical random face counts in probability by Irlbeck–Müller. The contribution here is the exact first prefactor for the mean, especially the nontrivial e^{-k} arising from the first endpoint correction in the complex-integral saddle. No publication or external edits.

**Prior clarification (27 December 2026):** the fixed k=1 face-count mean asymptotic m_d∼d·2^d/e is already stated on [Matthias Irlbeck's research site](https://www.matthiasirlbeck.com/) in his Poisson–Voronoi high-dimensional percolation project with Kabluchko and Müller, and in his 2026 thesis chapter 3. We credit that k=1 prior explicitly; the general fixed k≥2 prefactor evaluation is the distinct claim, provisional. 

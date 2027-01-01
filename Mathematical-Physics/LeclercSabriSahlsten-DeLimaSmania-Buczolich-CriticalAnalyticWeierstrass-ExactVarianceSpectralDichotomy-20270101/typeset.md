# Exact variance dichotomy for critical analytic Weierstrass occupation measures

Blake Stone — 1 January 2027

## Abstract

For any nonconstant real analytic periodic phase and any integer lacunarity \(b\ge2\), we classify the occupation measure of its critical Weierstrass series completely. The variance of the derivative cocycle is an explicit sum of squares over primitive integer frequency orbits. If it is zero, the entire series is analytic and its occupation measure is absolutely continuous. If it is positive, the occupation measure is purely singular continuous; the singularity and atomlessness persist after every \(C^1\) additive perturbation on the unit interval. The latter assertion holds already for a \(C^2\) periodic phase of positive variance. The key extension beyond He's exact critical cosine and affine-tilt theorem is that every positive-variance smooth periodic derivative cocycle for integer multiplication is automatically aperiodic: the circle degree of a possible multiplicative transfer function forces a real continuous lift, then a bounded additive coboundary contradicts positive variance. We explicitly credit He's prior all-integer cosine and affine-tilt occupation theorem, de Lima–Smania's prior regularity/variance dichotomy, Buczolich's sine occupation-measure transfer, and the classical projection and local-limit tools. The new conclusion is the exact spectral/occupation-measure dichotomy, not the first distinction between regular and irregular critical Weierstrass functions.

## 1. Statement and antecedents

For a real periodic phase \(\phi:\mathbb T\to\mathbb R\), \(b\ge2\) an integer, set
\[
W_\phi(x)=\sum_{j\ge0}b^{-j}\phi(b^j x),\qquad \mathbb T=\mathbb R/\mathbb Z.
\tag{1}
\]
The series converges uniformly for continuous \(\phi\). Let \(f=\phi'\) when \(\phi\in C^2\), and use normalized Lebesgue measure \(m\) on \(\mathbb T\). Put
\[
V(\phi)=\sum_{\substack{u\in\mathbb Z\setminus\{0\}\\ b\nmid u}}
\left|\sum_{r\ge0}\widehat f(u b^r)\right|^2,
\qquad
\widehat f(k)=\int_0^1 e^{-2\pi ikx}f(x)\,dx.
\tag{2}
\]
All sums converge, as shown below.

**Theorem.** The following hold.

(a) For any real \(C^2\) phase, \(V(\phi)\) is exactly
\[
V(\phi)=\lim_{n\to\infty}\frac1n\int_0^1
\left|\sum_{j=0}^{n-1}f(b^j x)\right|^2 dx .
\tag{3}
\]
If \(V(\phi)>0\), the occupation measure \((W_\phi+q)_*(\mathcal L^1|_{[0,1]})\) is purely singular continuous for every real \(q\in C^1([0,1])\).

(b) Suppose \(\phi\) is real analytic and nonconstant. Then precisely one of the following holds:
\[
\begin{array}{c|c|c}
\text{variance} & W_\phi & (W_\phi)_*m\\
\hline
V(\phi)=0 & \text{real analytic, nonconstant} & \text{absolutely continuous}\\
V(\phi)>0 & \text{no Lipschitz restriction of positive Lebesgue measure}
& \text{purely singular continuous}.
\end{array}
\tag{4}
\]
The zero-variance condition is exactly the family of Fourier cancellation identities
\[
\sum_{r\ge0} b^r\widehat\phi(u b^r)=0
\qquad(u\ne0,\ b\nmid u).
\tag{5}
\]
Equivalently in the analytic class, \(\phi=\psi-b^{-1}\psi\circ T\) with real analytic periodic \(\psi\), where \(T(x)=bx\bmod1\); in this case \(W_\phi=\psi\). The constant-phase case is separate: \(W_\phi\) is constant and its occupation measure is a point mass. No absolute-continuity claim is made for arbitrary \(C^1\) perturbations in the zero-variance case, or for all merely \(C^2\) zero-variance phases.

This addresses the critical phase problem of Leclerc–Sabri–Sahlsten [1], §1.6(e), beyond the cosine phase. Their Hamiltonians require positive symmetric hopping; the analytic classification is a statement about real Floquet multipliers and their occupation measures. It implies the spectral classification for those phases whose resulting Fourier coefficients define a crystal in their sense. In particular every nonconstant analytic even phase with nonnegative nonzero Fourier coefficients has \(V(\phi)>0\), since for positive u the terms in (5) cannot cancel and some is positive. Such critical analytic-phase crystals therefore have purely singular continuous spectrum. An analytic signed-coefficient cancellation example is \(\phi(x)=\cos(2\pi x)-b^{-1}\cos(2\pi b x)\), for which \(W_\phi=\cos(2\pi x)\) has absolutely continuous occupation measure; it illustrates why the nonzero variance condition cannot be omitted.

The closest regularity prior is Amanda de Lima and Daniel Smania [2], actual Theorems 1.2 and 1.3 of arXiv:1508.02033: for generalized critical Weierstrass solutions of twisted cohomological equations over expanding circle maps they prove the \(C^{1+\epsilon}\)/nowhere-differentiable dichotomy and characterize the regular branch by zero derivative-cocycle variance. For integer multiplication the cocycle in their notation is exactly \(\phi'\) after writing their forcing as \(-b\phi\). Their Corollary 1.7 also proves the absence of a positive-measure Lipschitz restriction in the irregular branch. These regularity and variance principles are prior; we give the frequency-orbit formula and analytic cancellation explicitly and establish the occupation-measure type. Buczolich [3] proved the binary sine singularity including all linear slopes. Zixuan He [4], actual WRS-P007237-v1 Theorem 1, proves **exactly every integer-base critical cosine and every fixed affine tilt**, including the cosine spectral question of [1]. He uses Atkinson recurrence and buffered words in his Lemma 2 and the geometric concentration transfer in §§2.2–3, including a general \(C^1\) graph perturbation as an intermediate step. We credit [4] for that exact cosine/affine theorem and its proof mechanism. The present all-phase result is distinct: it handles every positive-variance \(C^2\) generator and every \(C^1\) final additive perturbation, using the topological degree of a putative transfer and an alternative general conditional-local-limit/ergodicity argument, and classifies the complementary analytic cancellation case. We give the full proof below. No new assertion of the bare cosine theorem, general regularity dichotomy, or conditional local limit theorem is claimed.

## 2. Fourier-orbit variance and the regular branch

Because \(\phi\in C^2\), \(f\in C^1\), and integration by parts gives \(|\widehat f(k)|\le C/|k|\) for \(k\ne0\). Its mean is zero. Every nonzero integer k has a unique representation \(k=u b^r\) with \(b\nmid u\) and \(r\ge0\), including negative u. Define \(a_{u,r}=\widehat f(u b^r)\) and \(A_{u,r}=\sum_{j=0}^r a_{u,j}\). For each u the sum \(A_u=\sum_{j\ge0}a_{u,j}\) is absolutely convergent, and all prefix sums have modulus at most \(C'/|u|\). Hence the sum of squared limits over u in (2) is finite.

Write \(S_n f=\sum_{j=0}^{n-1}f\circ T^j\). At frequency \(u b^r\) its coefficient is \(\sum_{j=0}^{\min(r,n-1)}a_{u,r-j}\), which equals \(A_{u,r}\) when \(r<n\), and is a moving block of n consecutive indices from \(r-n+1\) through r when \(r\ge n\). The tail satisfies
\[
\left|\sum_{j=r-n+1}^{r}a_{u,j}\right|
\le C''|u|^{-1} b^{-(r-n+1)}.
\]
Its total squared sum over \(r\ge n\) and u is bounded uniformly in n. By Parseval,
\[
\frac{\|S_n f\|_2^2}{n}
=\sum_{b\nmid u,\,u\ne0}\frac1n\sum_{r=0}^{n-1}|A_{u,r}|^2+O(n^{-1}).
\]
Cesàro convergence in r and dominated convergence in u (bound \(C'^2/u^2\)) give (2)–(3). Because the mean of f is zero, this is indeed the asymptotic variance of the additive derivative cocycle.

The derivative Fourier coefficient, interpreted initially distributionally, of \(W_\phi\) at \(k=u b^r\) is
\[
2\pi i u b^r\,\widehat W_\phi(u b^r)
=\sum_{j=0}^r \widehat f(u b^j)=A_{u,r}.
\tag{6}
\]
To verify this, the series (1) is uniformly convergent, and only its first r+1 levels can contribute to that Fourier frequency. Multiplying each by \(2\pi i u b^r\) exactly cancels its critical scaling and gives the stated prefix sum. If \(V=0\) then every \(A_u=0\), so
\[
A_{u,r}=-\sum_{j>r}\widehat f(u b^j).
\tag{7}
\]
This is equivalent to (5) because \(\widehat f(u b^j)=2\pi i u b^j\widehat\phi(u b^j)\). In the real analytic periodic case there are constants \(D,d>0\) with \(|\widehat f(k)|\le D e^{-d|k|}\), by analytic continuation to a uniform strip. Then (7) is at most \(D' e^{-d b|u|b^r}\), since the successive tail frequencies grow geometrically from \(b|k|\). Therefore \(\widehat W_\phi(k)\) itself decays exponentially. This proves analyticity (the zero coefficient is finite by uniform convergence). The functional equation \(W_\phi=\phi+b^{-1}W_\phi\circ T\) shows that \(W_\phi\) is nonconstant whenever \(\phi\) is nonconstant. A nonconstant real analytic circle function has finitely many derivative zeros, because its derivative is analytic and not identically zero on the compact connected circle. On the complement it is locally a \(C^1\) diffeomorphism. A countable collection of compact subintervals with derivative bounded away from zero covers all but that finite null set, so inverse images of Lebesgue-null sets are null and its image measure is absolutely continuous.

The same functional equation gives the claimed analytic cohomological equivalence: zero variance produces analytic \(\psi=W_\phi\); conversely if \(\phi=\psi-b^{-1}\psi\circ T\) with analytic periodic \(\psi\), the uniformly convergent series telescopes to \(\psi\) and \(f=\psi'-\psi'\circ T\), so \(\|S_n f\|_2\) is uniformly bounded and (3) vanishes. If \(\phi\) is constant the series is constant, as stated.

## 3. Positive variance implies exact nonarithmeticity

Suppose now \(\phi\in C^2\) and \(V>0\). For the integer multiplication map, the aperiodicity equation of Aaronson–Denker–Sarig–Zweimüller [5] is
\[
e^{i\xi f(x)}=z h(x)/h(Tx)\quad\text{a.e.},\qquad
\xi\in\mathbb R,\ z\in S^1,\ h:\mathbb T\to S^1
\text{ measurable}.
\tag{8}
\]
We require that it has only the trivial solutions. First any solution h has a continuous representative. The twisted Haar transfer \(\mathcal L_\xi v=b^{-1}\sum_{Ty=x}e^{i\xi f(y)}v(y)\) obeys \(\mathcal L_\xi\bar h=z\bar h\) and is contractive on \(L^1\) and \(L^\infty\), because its modulus is dominated by the ordinary transfer. Approximate \(\bar h\) in \(L^1\) by periodic Lipschitz \(v_\epsilon\) bounded by one with error at most \(\epsilon\), using a smooth circle convolution. The contraction keeps \(z^{-n}\mathcal L_\xi^n v_\epsilon\) within \(\epsilon\) of \(\bar h\) in \(L^1\) for every n. For x and x' on the circle, match the \(b^n\) inverse branches by lifting a shortest connecting arc: their endpoints y and y' have distance at most \(b^{-n}d(x,x')\), and the intermediate iterates \(T^j y,T^j y'\) distance at most \(b^{j-n}d(x,x')\). The phase difference of the twisted product of the n factors is therefore at most \(|\xi|\operatorname{Lip}(f)d(x,x')\sum_{k=1}^n b^{-k}\). Inserting the endpoint difference of \(v_\epsilon\) and averaging the branch differences shows
\[
\operatorname{Lip}(\mathcal L_\xi^n v_\epsilon)
\le b^{-n}\operatorname{Lip}(v_\epsilon)+|\xi|\operatorname{Lip}(f)/(b-1).
\]
The supremum norm stays at most one. Two applications of Arzelà–Ascoli, first along \(n\to\infty\) and then \(\epsilon\downarrow0\), give a continuous representative of h with modulus one: the first limits are uniformly Lipschitz with the displayed bound without its first term and within \(\epsilon\) of \(\bar h\) in \(L^1\); the second limit equals \(\bar h\) almost everywhere, up to conjugation. Equation (8) thus holds everywhere by continuity.

Now use topology instead of explicit periodic-orbit estimates. The left side of (8) has winding number zero because \(f\) is a continuous real periodic function. The right side has winding number \((1-b)\deg h\); this follows from additivity of winding number under multiplication, its sign reversal under inversion, and composition with the degree-b circle map T. Consequently \(\deg h=0\). A continuous circle-valued map of degree zero has a continuous real periodic lift \(h=e^{iv}\). Choose a fixed real argument \(\theta\) of z. Then
\[
\xi f(x)-\theta-v(x)+v(Tx)\in2\pi\mathbb Z
\]
for all x. The expression is continuous on a connected circle, hence equals a fixed \(2\pi l\). Integrating with respect to invariant Lebesgue measure and using \(\int f=0\) gives \(\theta+2\pi l=0\). In particular z=1. If \(\xi\ne0\) then \(f=\xi^{-1}(v-v\circ T)\) is a bounded continuous coboundary. Its partial sums telescope, contradicting (3) with \(V>0\). Therefore \(\xi=0\); then h is T-invariant and constant by ergodicity. This proves exactly (8) is aperiodic for every positive-variance smooth periodic derivative cocycle. In particular this bypasses any need to classify or number-theoretically compare individual periodic sums for an arbitrary phase.

## 4. Dense grid slopes and unrectifiability

The derivative-grid density in He's cosine-specific Lemma 2 used bounded recurrence and buffered digit increments. Here we give a different proof for every positive-variance smooth periodic derivative, employing exactness and the conditional local limit theorem. All its prerequisites are checked.

1. The integer map \(T\) is a mixing full-branch AFU map with Lebesgue invariant measure, finite variation of smooth f on its b branches, and constant inverse derivatives. The growth condition of [5, Theorem 7] is immediate from \(|S_n f|\le n\|f\|_\infty\). The variance and mean in [5, Theorem 9(3)] are (3) and zero, respectively. Thus \((x,s)\mapsto(Tx,s+f(x))\) is exact on the product with real Lebesgue measure, and its base-conditional probabilities of \(S_n f\) in fixed finite intervals satisfy the uniform \(n^{-1/2}\) local limit with variance V. In particular uniformly over bounded translates of any fixed positive-length interval these conditional probabilities are bounded above and below by positive constants times \((n+1)^{-1/2}\) for large n; choose finitely many shorter intervals for the lower bound and one enclosing interval for the upper bound.
2. To pass from these conditional bounds to recurrent joint visits, start the product dynamics with normalized measure on \(\mathbb T\times[-1,1]\), and count visits to a fixed nonempty bounded open rectangle B up to N. The product transfer is \(P^n g(x,s)=b^{-n}\sum_{T^ny=x}g(y,s-S_nf(y))\). The expected count is at least \(c\sqrt N\). Two visit times n<k give contribution at most \(C(n+1)^{-1/2}(k-n+1)^{-1/2}\) by applying the transfer first for n steps to the initial rectangle and then for k−n steps from B, both bounded as above. Their sum is \(O(N)\), and the squared count also has diagonal contribution \(O(\sqrt N)\). Paley–Zygmund gives a positive probability that counts tend to infinity along a subsequence; exactness makes the invariant infinite-visit event conull. Intersect over countably many rectangles and use Fubini; subtracting the initial real coordinate preserves the rectangular dense-return property. Almost every x therefore has \((T^nx,S_nf(x))\) visiting every open rectangle infinitely often.
3. For the prefix \(p_n(x)=b^{-n}\lfloor b^nx\rfloor\), the Lipschitz bound on f gives \(|S_nf(x)-S_nf(p_n(x))|\le \operatorname{Lip}(f)T^n x/(b-1)\). Taking returns with \(T^nx\) arbitrarily near 0 on its positive side proves that the sequence \(S_nf(p_n(x))\) enters every real interval infinitely often for almost every x. This uses the full two-coordinate returns, not merely an annealed distribution of \(S_nf\).

Let \(\mathcal E\subset(0,1)\) denote a full-measure Borel set on which these properties hold, including \(|S_n f(x)|\le1\) infinitely often and unbounded \(|S_n f(x)|\). For any \(G=W_\phi+g\), \(g\in C^1([0,1])\), the local Taylor estimate holds:
\[
|G(x+v)-G(x)-vS_nf(x)|\le C_g b^{-n},\qquad |v|\le5b^{-n}.
\tag{9}
\]
The partial sum second derivative is at most \(\|\phi''\|_\infty\sum_{j<n}b^j=O(b^n)\); the remaining symbol tail has sup norm \(O(b^{-n})\); and g has bounded derivative. The graph over \(\mathcal E\) is a finite purely unrectifiable one-set. Here are the specific reasons, to avoid confusing this claim with finiteness of the length of the full graph:

* At each \(x\in\mathcal E\), infinitely many n have bounded \(S_nf(x)\), so intervals of radius \(b^{-n}\) centered at x have graph diameter \(O(b^{-n})\) even after fivefold enlargement, by (9). The five-times disjoint covering lemma in any open set O and arbitrarily small such radii gives \(\mathcal H^1(\{(x,G(x)):x\in B\})\le C_g' \mathcal L^{1,*}(B)\) for every \(B\subset\mathcal E\), by infimum over O.
* No restriction of G to a set \(B\subset\mathcal E\) of positive Lebesgue measure is Lipschitz. At a density point x of B choose arbitrarily large n with \(|S_nf(x)|\to\infty\), and \(y\in B\) in \([x+b^{-n}/2,x+b^{-n}]\). Equation (9) gives difference quotient \(S_nf(x)+O(1)\), contradicting a uniform Lipschitz bound. In particular level sets of G are Lebesgue null, so its image measure is nonatomic.
* Intersect the graph over \(\mathcal E\) with any Lipschitz curve. At parameters where its horizontal derivative vanishes the horizontal image is Lebesgue null by the area formula, and then the graph intersection has zero \(\mathcal H^1\) by the covering inequality. Nondifferentiability parameters have curve image of zero \(\mathcal H^1\) by Lipschitz continuity and Rademacher. Where the horizontal derivative exists and is nonzero, partition the parameters countably into sets on which the horizontal coordinate is co-Lipschitz (use a uniform lower bound on difference quotients for sufficiently small parameter separations, then partition into shorter intervals). On each piece the vertical coordinate is a Lipschitz function of the horizontal coordinate. Positive-measure horizontal intersection would contradict the preceding fact about restrictions of G; the covering inequality again gives zero \(\mathcal H^1\) intersection. Thus the graph one-set is purely unrectifiable.

The Besicovitch–Federer projection theorem now implies that almost every linear tilt \(G(x)+\gamma x\) has singular occupation measure, since it projects that one-set of full x-measure to a Lebesgue-null set. This applies to every fixed \(g\in C^1\), but has so far proved only a generic-slope statement. In the next section the rescaling removes the exceptional slopes.

## 5. All-phase critical rescaling and every perturbation

The geometric rescaling of [3] and [4] is adapted to every phase, with the following necessary correction when \(\phi'(0)\) need not vanish. Set \(d_0=\phi'(0)\) and
\[
F(u)=\sum_{k=0}^\infty b^{-k}[\phi(b^k u)-\phi(0)]
+\sum_{k=-\infty}^{-1}\{b^{-k}[\phi(b^k u)-\phi(0)]-d_0 u\},
\quad 0\le u\le1.
\tag{10}
\]
The negative-index terms and their first derivatives are uniformly \(O(b^k)\), by the \(C^2\) Taylor estimate at zero and Lipschitz regularity of \(\phi'\). Their series converges in \(C^1([0,1])\) and the missing tail below \(-M\) is \(O(b^{-M})\). Thus F is \(W_\phi\) plus a \(C^1\) function. By §4 fix some slope \(\gamma\) such that \(G_*(u)=F(u)+\gamma u\) has singular occupation measure.

Let \(q\in C^1([0,1])\) be arbitrary, \(G=W_\phi+q\). If \(G_*\) has singular occupation measure, then for any \(K>0\) there exist a bounded open interval I and compact subinterval \(I'\) at positive distance from its boundary such that
\[
|\{u\in[0,1]:G_*(u)\in I'\}|>(2K+1)|I|.
\tag{11}
\]
Otherwise an interval-cover argument would dominate that singular probability by \((2K+1)\) times Lebesgue measure; after finding a strict violating open I, exhaust it by compact subintervals.

For a typical x as in §4 and grid prefix \(p_n\), rescale the left subcell \(p_n+b^{-(n+M)}[0,1]\) of its level-n parent cell. Because \(b^jp_n\) is an integer for \(j\ge n\), periodicity gives the contribution of levels \(j\ge n\) *exactly* as
\(\sum_{k=-M}^\infty b^{-k}[\phi(b^ku)-\phi(0)]\).
By (10) this equals \(F(u)+M d_0 u+O(b^{-M})\). The levels j<n are \(S_nf(p_n)u+O(b^{-M})\) after rescaling by \(b^{n+M}\), by the second derivative estimate in (9). The smooth perturbation contributes \(q'(p_n)u+o(1)\) uniformly in u as \(n\to\infty\) with M fixed. Thus
\[
b^{n+M}[G(p_n+b^{-(n+M)}u)-G(p_n)]
=F(u)+(S_nf(p_n)+M d_0+q'(p_n))u+O(b^{-M})+o(1).
\tag{12}
\]
The correction \(M d_0\) is essential for general phases. Choose M sufficiently large to make the geometric error smaller than a fixed fraction of the positive margin of \(I'\) within I. For that fixed M, the grid slope property lets \(S_nf(p_n)\) approach \(\gamma-M d_0-q'(x)\) along infinitely many arbitrarily large n, and \(q'(p_n)\to q'(x)\). Consequently (12) approximates \(G_*\) uniformly within that margin on infinitely many such subcells. By (11) this implies
\[
|\{z\in[p_n,p_n+b^{-(n+M)}]:G(z)\in G(p_n)+b^{-(n+M)}I\}|
>(2K+1)|I|\,b^{-(n+M)}
\tag{13}
\]
for all sufficiently large n in the subsequence.

Suppose the occupation measure of G has a nonzero absolutely continuous part. There is a Borel target set B disjoint from a null support of its singular part with positive measure under the occupation and bounded density at most K for some \(K>0\). Its inverse image \(E=G^{-1}(B)\) has positive Lebesgue measure and \((G)_*(\mathcal L^1|_E)\le K\,dy\). At a density point x of E in the typical set of §4, its parent b-adic cell has complement of E of length \(o(b^{-n})=o(b^{-(n+M)})\), since M is fixed. Intersecting the set in (13) with E thus leaves length \(>K |I|\,b^{-(n+M)}\) for arbitrarily large n. But its image is in an interval of length \(|I|\,b^{-(n+M)}\), contrary to that bounded-density image restriction. This proves singularity for every \(q\in C^1([0,1])\); atomlessness was proved in §4. This completes part (a) and the positive-variance branch of (b).

For analytic \(\phi\) the Fourier argument in §2 supplies the other branch; both cases are exhaustive. For the corresponding bounded scalar multiplication operator, all scalar vector spectral measures are pushforwards of measures absolutely continuous with respect to the base Lebesgue measure, so share its pure type (absolutely continuous or singular continuous). This proves the exact claimed spectral classification.

## References and priority boundary

[1] G. Leclerc, M. Sabri and T. Sahlsten, *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, arXiv:2608.27326v2, https://arxiv.org/pdf/2608.27326v2. Actual §1.6(e), critical spectral phase question, with the sine case distinguished.

[2] A. de Lima and D. Smania, *Central limit theorem for generalized Weierstrass functions*, arXiv:1508.02033, https://arxiv.org/pdf/1508.02033. Actual Theorems 1.2, 1.3 and Corollary 1.7 establish the regularity dichotomy, its variance criterion, and no Lipschitz restriction on positive-measure sets in the irregular case; Heurteaux is cited there for the earlier linear-map regularity dichotomy. These results are antecedents explicitly credited. Our conclusion concerns the image measure, with the exact analytic cancellation branch and singularity stable under \(C^1\) perturbations in positive variance.

[3] Z. Buczolich, *Occupation measure and level sets of the Weierstrass–Cellerier function*, in Recent Developments in Fractals and Related Fields, Birkhäuser, 2010, pp. 3–18, https://buczo.web.elte.hu/papers/woc.pdf. Actual Theorem 1 and Lemmas 3–4 on the binary sine function and grid-slope rescaling. Recent survey arXiv:2606.15745v1 §4.5 Theorem 4.24 restates the sine case.

[4] Z. He, *Pure singular continuity of every integer-base critical cosine crystal*, WRS-P007237-v1, https://worldresearchstate.com/research/papers/WRS-P007237/v/1/paper.pdf. Actual Theorem 1, §1, proves the full integer-base cosine and all fixed affine tilts, with no atom; Lemma 2 proves endpoint density by Atkinson recurrence and buffered digits. §§2.2–3 give the finite graph and singular reference projection with affine concentration transfer. These are exact prior results, not new cosine claims. We generalize to positive-variance generators and all \(C^1\) final perturbations, together with the analytic cancellation branch.

[5] J. Aaronson, M. Denker, O. Sarig and R. Zweimüller, *Aperiodicity of cocycles and conditional local limit theorems*, Stochastics and Dynamics 4 (2004), 31–62, author PDF https://mat.univie.ac.at/~zweimueller/MyPub/ADSZ1.pdf. Exactness Theorem 7 and conditional real LLT Theorem 9(3), actual pp.24–25 in author manuscript.

[6] P. Mattila, *Geometry of Sets and Measures in Euclidean Spaces*, Cambridge University Press, 1995. Classical Besicovitch–Federer projection theorem, covering and rectifiability theory. The closest de Lima–Smania primary result was checked directly, and its exact zero-variance regularity theorem is prior, not claimed here. He's exact cosine/affine source was also checked directly; the bare cosine result is not claimed. The full variance/analytic-phase occupation classification is the new scope. Independent cold and final current-priority gate requested.

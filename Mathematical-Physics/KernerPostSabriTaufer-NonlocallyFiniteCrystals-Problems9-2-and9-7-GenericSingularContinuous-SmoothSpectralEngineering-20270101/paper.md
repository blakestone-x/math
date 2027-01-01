# Generic singular-continuous crystals and smooth spectral engineering: answers to Kerner–Post–Sabri–Täufer Problems 9.2 and 9.7

Blake Stone — 1 January 2027

## Abstract

The spectral types of crystals with summable nonnegative long-range hopping need not resemble those of finite-range periodic operators. For the one-vertex-cell class singled out in Kerner–Post–Sabri–Täufer Problem 9.2, we determine the Baire-generic spectral type in every dimension in its natural Wiener-algebra topology: **purely singular continuous**, carried by a set of Hausdorff dimension zero, with full interval topological support. Pure-point and purely absolutely continuous crystals are nevertheless both dense. In the same generic class quantum evolution is strongly recurrent along an unbounded sequence of times, but its time-averaged point return tends to zero; generically the position second moment of a point initial state is infinite at every nonzero time. Our method is an exact compact-support correction that converts any real even Wiener function into one with nonnegative Fourier coefficients while leaving its values outside a prescribed neighborhood unchanged. The correction also gives an affirmative smooth answer to Problem 9.7: a one-dimensional connected crystal with strictly positive, faster-than-every-power decaying hoppings and a \(C^\infty\) Floquet symbol can have no point spectrum and singular-continuous spectral mass arbitrarily near one, together with a nonzero absolutely continuous component. Entirely pure singular-continuous spectral type is impossible for a nonconstant scalar \(C^1\) symbol. We also realize infinitely many distinct eigenvalues with a \(C^\infty\) symbol, a regularity strengthening of earlier Wiener-class examples. No first bare infinitely-many-eigenvalues or subballistic-obstruction claim is made.

## 1. Source, scope and the statements

Kerner, Post, Sabri and Täufer [1], *The curious spectra and dynamics of non-locally finite crystals*, arXiv:2411.14965 and Commun. Math. Phys. (2025), actual §9, p.34–35 of the arXiv PDF, ask:

* Problem 9.2: determine the generic spectral type; the authors explicitly propose the scalar Wiener class with nonnegative symmetric Fourier coefficients.
* Problem 9.7: can a smooth or Lipschitz Floquet symbol give rise to singular-continuous spectrum?
* Problem 9.1: existence of infinitely many distinct eigenvalues.

Their Theorem 6.1 already constructs a purely singular-continuous scalar crystal with a rough symbol, Theorem 6.3 provides a regularity/derivative criterion for absolute continuity, and Theorem 4.1 gives partly flat bands. Their discussion of Problem 9.8 cites Bernard–Muraz [2], who showed density of locally constant almost everywhere functions in the Wiener algebra.

There is important subsequent work. Zixuan He [3], actual WRS-P005338-v1 Theorems 1–2, proves the position-domain obstruction to universal subballistic crystal motion and constructs a nonconstant scalar Wiener function, locally constant almost everywhere, with all nonzero Fourier coefficients strictly positive and a controlled polynomial tail. In particular [3] already implies the bare affirmative answer to Problem 9.1 (the pure-point measure has interval support, hence infinitely many atoms). That is **not** a novelty claim here. The construction here instead gives positive-hopping *density* of pure-point symbols in the whole scalar cone, the residual pure-singular-continuous conclusion, and infinite-eigenvalue examples of arbitrarily high smoothness. Leclerc–Sabri–Sahlsten [4], actual arXiv:2608.27326v2, establishes arbitrarily fast polynomial dispersion and the scalar Sobolev local-inverse criterion for blow-up of position moments in its Weierstrass models. We credit both [3] and [4] for the domain-rigidity/moment mechanism and do not claim the source's Problems 9.8 or 9.9 as new.

Throughout \(\mathbb T^d=\mathbb R^d/\mathbb Z^d\) has normalized Haar measure \(m\). Write \(A(\mathbb T^d)\) for the Wiener algebra of absolutely summable Fourier coefficients with norm \(\|h\|_A=\sum_k|\widehat h(k)|\). Define the real closed cone (constant coefficient unrestricted)
$$
\mathscr P_d=\{h\in A(\mathbb T^d):\ 
\widehat h(k)\in\mathbb R,\quad
\widehat h(-k)=\widehat h(k)\ge0 \text{ for }k\ne0,\quad
\widehat h(0)\in\mathbb R\}.
\tag{1}
$$
It is a complete metric space in the Wiener norm. One can fix \(\widehat h(0)=0\) throughout by subtracting the constant; we use (1) to avoid unnecessary shifts during local constructions. The resulting operator on \(\ell^2(\mathbb Z^d)\),
$$
(H_h\psi)(n)=\sum_{k\in\mathbb Z^d}\widehat h(k)\psi(n-k),
\tag{2}
$$
is exactly a scalar weighted periodic Schrödinger operator with constant potential \(\widehat h(0)\), nonnegative symmetric summable hopping. It is connected when the nonzero hopping vectors generate \(\mathbb Z^d\), in particular when every nonzero coefficient is positive. The subset with every such coefficient positive is itself dense residual in the cone. The connected subspace is open: any generating set of nonzero hopping vectors contains a finite generating subset, whose positive weights persist in an open neighborhood. Thus the generic conclusions below also hold relative to the connected class. For the free Laplacian rather than adjacency, change sign and add the weighted degree constant; all stated spectral types and return properties are unchanged.

Fourier transform maps (2) to multiplication by \(h\). The spectral measure of \(\delta_0\) is
$$
\nu_h=h_*m.
\tag{3}
$$
For every other vector its spectral measure is absolutely continuous relative to \(\nu_h\), since it is the same pushforward weighted by the squared modulus of its Fourier transform. Thus pure spectral type of (3) gives pure spectral type of the operator. The support of (3) is precisely \(h(\mathbb T^d)\), since every nonempty open subset of the torus has positive Haar measure. This is an interval by connectedness of the torus.

**Theorem A (Problem 9.2, precise scalar answer).** In \(\mathscr P_d\) for each fixed \(d\ge1\), both of the following classes are dense:

1. nonconstant symbols with pure point spectral type and all nonzero hopping weights strictly positive;
2. nonconstant symbols with purely absolutely continuous spectral type (in fact this class can also be chosen with all nonzero hopping weights strictly positive).

There is a dense \(G_\delta\) subset of \(\mathscr P_d\) on which, simultaneously:

(a) all nonzero hopping weights are positive; (b) spectral type is purely singular continuous and the spectral measure of \(\delta_0\) is carried by a set of Hausdorff dimension zero; (c) its topological support is a nondegenerate interval; (d) there exist \(t_j\to+\infty\) with \(e^{-it_jH_h}\to I\) strongly on \(\ell^2\), so in particular \(\limsup_{t\to\infty}|\langle\delta_0,e^{-itH_h}\delta_0\rangle|=1\), whereas the Cesàro average of its squared absolute value tends to zero; (e) \(\|X e^{-itH_h}\delta_0\|_2=\infty\) for every \(t\ne0\), where \(\|Xu\|_2^2=\sum_n|n|^2|u(n)|^2\).

These are Baire-category statements in the full Wiener cone, not a statement about every probability law on hopping weights or the product topology on binary \(k^{-2}\) profiles.

**Theorem B (Problem 9.7, smooth answer and obstruction).** For every \(\varepsilon>0\) there exists \(h\in\mathscr P_1\cap C^\infty(\mathbb T)\) with all nonzero coefficients strictly positive, such that \(\nu_h\) is atomless, has singular-continuous mass greater than \(1-\varepsilon\), and has a nonzero absolutely continuous component. Its hopping coefficients decay faster than any inverse power. Conversely, for every nonconstant real \(C^1\) scalar symbol on any \(\mathbb T^d\), the absolutely continuous component of \(h_*m\) is nonzero. The same obstruction holds for nonconstant Lipschitz scalar symbols. Thus regular symbols can have singular-continuous spectrum, but a nonconstant Lipschitz scalar symbol cannot have *purely* singular-continuous type.

**Theorem C (smooth infinite eigenvalues).** There is \(h\in\mathscr P_1\cap C^\infty(\mathbb T)\), all its nonzero hopping weights strictly positive, with infinitely many distinct eigenvalues. This is a \(C^\infty\), rapid-decay improvement on the bare existence already implied by [3], not a first answer to Problem 9.1.

All claims concern scalar one-vertex fundamental cells. In particular no generic theorem for arbitrary matrix-valued Bloch symbols is claimed.

## 2. A compact-support positivity correction

Let \(U\subset\mathbb T^d\) be a symmetric open neighborhood of zero. We first produce a fixed real even \(b\in C^\infty\) supported compactly in \(U\) with \(\widehat b(k)>0\) for every \(k\), including zero.

Take a nonzero nonnegative real even smooth bump \(u\) supported in a small Euclidean ball about zero such that its doubled support is compactly in \(U\). Its autocorrelation \(b_0=u*\widetilde u\) on the torus has nonnegative Fourier coefficients \(|\widehat u(k)|^2\), positive at zero. Dilate \(u\) into smaller Euclidean balls by \(u_j(x)=u(2^j x)\) in a local coordinate chart, extending periodically with zero outside the scaled support. Each \(u_j*\widetilde u_j\) has the same positivity and supported compactly in \(U\). For every fixed \(k\), its coefficient is positive for all sufficiently large \(j\), because the Fourier transform of the compactly supported chart function \(u\) is continuous and positive at zero, and \(\widehat u_j(k)=2^{-jd}\widehat u_{\mathbb R^d}(2^{-j}k)\). A sum of these autocorrelations with positive coefficients decreasing sufficiently rapidly, e.g. \(2^{-j^2}\), converges in every \(C^r\) norm: derivatives of \(u_j\) increase at most geometrically in \(j\) at each fixed order. The sum \(b\) has the required support, regularity and strictly positive Fourier coefficients. All torus convolutions and supports can be taken strictly inside a sufficiently small coordinate chart.

For a real even \(f\in A(\mathbb T^d)\) define
$$
a_k=\frac{(-\widehat f(k))_+}{\widehat b(0)}\quad(k\ne0),
\quad a_0=0,\qquad a(x)=\sum_k a_ke^{2\pi i k\cdot x}.
$$
Then the correction \(R(f)=ba\), a product of two Wiener functions, is real even, supported in \(U\), with nonnegative Fourier coefficients. For every \(k\ne0\),
$$
\widehat {f+R(f)}(k)
=\widehat f(k)+\sum_l\widehat b(k-l)a_l
\ge \widehat f(k)+\widehat b(0)a_k\ge0.
\tag{4}
$$
For any \(h\in\mathscr P_d\), it satisfies the exact norm bound
$$
\|R(f)\|_A
\le \frac{\|b\|_A}{\widehat b(0)}
  \sum_{k\ne0}(-\widehat f(k))_+
\le \frac{\|b\|_A}{\widehat b(0)}\|f-h\|_A.
\tag{5}
$$
If \(f\in C^\infty\), its Fourier coefficients decay faster than every power, as do the \(a_k\), hence \(R(f)\in C^\infty\). Adding any sufficiently small positive multiple of \(b\) after correction gives strictly positive nonzero coefficients and still changes nothing outside \(U\). Thus the positivity constraint can always be repaired locally, with quantitative smallness when near the original cone. This assertion is elementary but crucial: positivity of coefficients does not require alteration throughout the torus.

## 3. Locally constant Wiener approximants

For completeness we give a constructive proof of the one-dimensional density input, credited to Bernard–Muraz [2] and explicitly cited by [1] in Problem 9.8. The construction also immediately extends it to real even functions in any finite dimension.

Let \(C:[0,1]\to[0,1]\) be the standard middle-thirds Cantor staircase. It is continuous, is locally constant outside the Cantor set (a null set), satisfies \(C(1-x)=1-C(x)\), and is Hölder with exponent \(\alpha=\log2/\log3>1/2\). These properties follow from its ternary construction: at scale \(3^{-n}\) the change across at most two adjacent retained intervals is at most \(2^{1-n}\), which gives the Hölder bound, and the deleted open intervals are exactly its constant plateaux.

The periodic function \(e(x)=C(x)-x\), extended from \([0,1]\), is Hölder-\(\alpha\), is odd on the circle, and belongs to \(A(\mathbb T)\). Indeed, for \(N\ge1\) take a translation \(s=1/(4N)\); on the Fourier block \(N\le|k|\le2N\), \(|e^{2\pi i ks}-1|\) is uniformly bounded below. Parseval and the Hölder bound show the sum of \(|\widehat e(k)|^2\) over this block is \(O(N^{-2\alpha})\). Consequently Cauchy–Schwarz gives block \(\ell^1\) sum \(O(N^{1/2-\alpha})\); dyadic summation establishes the claim.

For integer \(M\ge1\), let \(\chi_M(x)=x+M^{-1}e(Mx)\) modulo one. On each \(M\)-adic ordinary subinterval this map is an affine rescaling of the Cantor staircase and is locally constant almost everywhere. It respects reflection, \(\chi_M(-x)=-\chi_M(x)\) modulo one. The Wiener norm of \(e(M\cdot)/M\) is exactly \(\|e\|_A/M\), since dilation by an integer just inserts zero coefficients. For every integer \(k\),
$$
\|e^{2\pi i k\chi_M(x)}-e^{2\pi i kx}\|_A
\le e^{2\pi |k|\|e\|_A/M}-1\longrightarrow0,
\tag{6}
$$
using the exponential series in the Banach algebra. In dimension \(d\) use \(\chi_M\) in each coordinate: the same estimate with \(\sum_i|k_i|\) follows by the product form. Thus each trigonometric polynomial is approximated in Wiener norm by its composition with this coordinatewise map, a continuous locally constant almost everywhere function. Fourier truncations are dense in \(A\), and real even Fourier truncations and approximants preserve real evenness.

We also use compact-support cutoffs of this class. Given concentric coordinate cubes \(U'\Subset U''\) about zero in a local chart, choose a one-dimensional real even function equal one on the inner coordinate interval, equal zero outside a slightly smaller than outer interval, and on the two transitions use a translated/reflected rescaled \(1-C\). It is Hölder-\(\alpha\), hence in Wiener by the same dyadic proof; it is locally constant almost everywhere, supported inside the larger interval and identically one on the smaller closed interval. Its product over coordinates gives the required real even Wiener cutoff \(\eta=1\) on \(\overline U'\), supported compactly in \(U''\), locally constant almost everywhere.

## 4. Pure-point density with all edge weights positive

Let \(h\in\mathscr P_d\) and let an approximation tolerance \(\eta_0>0\) be given. Fix nested symmetric open coordinate cubes \(U_n\) around zero, closures nested strictly, radii tending to zero; take \(U_0=\mathbb T^d\). We construct \(h_n\in\mathscr P_d\) with all nonzero Fourier coefficients positive, locally constant almost everywhere outside \(U_n\), and summable errors in Wiener norm.

At the first step approximate \(h\) by a real even locally constant almost everywhere \(f_1\) using Section 3. Apply the compact correction (4) with a bump supported in \(U_1\) and add an arbitrarily small positive multiple of that bump. By (5), \(\|h_1-h\|_A\) is as small as desired, all nonzero coefficients are positive, and local constancy outside \(U_1\) follows.

At step \(n\ge2\), take a real even cutoff \(\eta_n\) from Section 3 that is identically one on \(\overline U_{n-1}\) and supported compactly in \(U_{n-2}\). For \(n=2\) the constant cutoff one suffices. Approximate \(h_{n-1}\) in Wiener norm by a globally locally constant almost everywhere real even \(g_n\) and define
$$
f_n=h_{n-1}+\eta_n(g_n-h_{n-1}).
$$
It is globally locally constant almost everywhere: in \(U_{n-1}\) it equals \(g_n\), while outside \(\overline U_{n-1}\) the three constituent functions are locally constant almost everywhere by induction. Cube boundaries are null. It agrees with \(h_{n-1}\) outside \(U_{n-2}\), and \(\|f_n-h_{n-1}\|_A\le\|\eta_n\|_A\|g_n-h_{n-1}\|_A\) can be arbitrarily small. Correct \(f_n\) by (4) using the smaller support \(U_n\), and add an arbitrarily small strictly positive bump there. The resulting \(h_n\) has the same properties as the first step and
$$
h_n=h_{n-1}\quad\text{outside }U_{n-2}.
\tag{7}
$$
Again its Wiener error may be prescribed arbitrarily small.

Choose the successive approximation budgets summably, with their sum less than \(\eta_0\), and also guarantee preservation of strict positivity in the limit. For example enumerate all nonzero Fourier indices and after step \(n\) let \(d_n>0\) be the minimum among the first \(n\) coefficients of \(h_n\). Choose the next budget \(\beta_{n+1}<\min\{\beta_n/2,d_n/4\}\) and all errors bounded by their budgets. Then total future error is less than \(d_n/2\), so each of the first \(n\) coefficients remains positive at the limit. The initial budget can be chosen \(<\eta_0/2\). The complete cone admits the Wiener limit \(h_\infty\) with every nonzero coefficient positive and \(\|h_\infty-h\|_A<\eta_0\).

Crucially, (7) preserves local behavior, not just values on most of the space. For any fixed \(N\), on the open complement of \(\overline U_N\) all functions \(h_n\) with \(n\ge N+2\) equal \(h_{N+1}\). The latter is locally constant almost everywhere there, by its smaller exceptional support \(U_{N+1}\). Taking the countable union of these open complements covers the torus except zero. Thus \(h_\infty\) is locally constant almost everywhere globally. A second-countable space has at most countably many disjoint nonempty open level sets; more directly each distinct value on a locally constant neighborhood can be assigned a different basis element. Hence \(h_\infty\) takes at most countably many values on a full-measure set and (3) is purely atomic. The symbol is nonconstant because its nonzero coefficients are strictly positive. This proves dense pure-point connected hopping, strengthening the single explicit positive-symbol example in [3]. In particular each such nonconstant continuous symbol has infinitely many distinct atoms (its support is a nondegenerate interval).

For comparison pure AC symbols are dense: approximate \(h\) by finite nonnegative symmetric Fourier truncations, add a tiny finite generating set of positive hoppings and, if desired, add a tiny real even analytic function with all nonzero coefficients positive (e.g. coefficients proportional to \(e^{-|k|^2}\)). The resulting nonconstant real-analytic symbol has gradient nonzero almost everywhere. At least one partial derivative is a nontrivial real analytic function, whose zero set is null. The coarea formula, or local coordinate inversion at every regular point, implies that the pushforward of Haar measure is absolutely continuous. This gives the second dense class of Theorem A, including fully positive edge weights.

## 5. The residual singular-continuous class

The map \(h\mapsto\nu_h\) from Wiener cone to probability measures on \(\mathbb R\) is weakly continuous: Wiener convergence implies uniform convergence, and bounded continuous tests can be integrated by dominated convergence. We use dense pure-point and dense atomless classes with different Baire conditions.

First, atomlessness is a \(G_\delta\) condition for probability measures in weak topology. One elementary description uses the diagonal in \(\mathbb R^2\): the function \(\mu\mapsto(\mu\otimes\mu)(\{(x,x)\})=\sum_x\mu(\{x\})^2\) is upper semicontinuous by weak convergence of products and the closed-set Portmanteau inequality. Thus its zero set is a countable intersection of open sets. The dense pure AC class makes its preimage dense.

For the singular part we obtain a stronger result. For each positive integer \(n\), let \(\mathcal O_n\) be the union over finite families of open rational intervals \(I_1,\ldots,I_l\) with diameters \(<2^{-n}\) and
$$
\sum_j |I_j|^{1/n}<2^{-n}
$$
of the condition \(\nu_h(\bigcup_j I_j)>1-2^{-n}\). This is open by Portmanteau on the open union. It is dense by Section 4: an atomic probability measure admits finitely many atoms of total mass \(>1-2^{-n}\), and one can enclose them in rational intervals of arbitrarily small total specified power. Thus the intersection of the \(\mathcal O_n\) is dense residual. For each \(h\) in the intersection choose the finite covers and their unions \(V_n\). Since \(\sum_n\nu_h(V_n^c)<\infty\), their liminf and hence limsup carry full \(\nu_h\)-mass by Borel–Cantelli. For every \(s>0\) and sufficiently large \(n\), the \(V_n\) intervals have diameter \(<1\) and \(s>1/n\), hence sum of \(s\)th powers \(<2^{-n}\). The tail unions cover the limsup with arbitrarily small diameters and total \(s\)-cost tending to zero. Therefore the limsup has Hausdorff dimension zero. Intersecting with the atomless residual proves the claimed pure singular-continuous type. Intersect also with each open dense condition \(\widehat h(k)>0\) for \(k\ne0\), ensuring connectivity and nonconstant interval support.

We next prove recurrence and moment assertions. For every integer \(n\ge1\) the set
$$
\mathcal R_n=\bigcup_{\substack{t\in\mathbb Q\\t>n}}
\left\{h:\operatorname{Re}\int_{\mathbb T^d}e^{-ith(x)}dm(x)>1-2^{-n}\right\}
$$
is open. It is dense by Section 4 and simultaneous recurrence of finitely many phases: on a pure-point symbol choose finitely many spectral atoms of mass arbitrarily close to one, then find arbitrarily large integer times for which their exponentials are simultaneously arbitrarily close to one. For completeness, the sequence of powers of a fixed vector in a finite-dimensional torus has accumulation points. Differences of integer powers arbitrarily far apart in any chosen ball about an accumulation point approach the identity by choosing a smaller ball; if there are only finitely many different powers the sequence is periodic and the assertion is immediate. This proves the needed phase approximation. Boundedness of the remaining spectral mass proves the density of \(\mathcal R_n\).

For \(h\) in all these open sets choose \(t_n>n\) with the specified inequality. Then
$$
\|e^{-it_nh}-1\|_{L^2(m)}^2
=2\Bigl(1-\operatorname{Re}\int e^{-it_nh}dm\Bigr)\to0.
$$
Since the phase factors are uniformly bounded, multiplication by them tends strongly to the identity on all \(L^2(m)\): approximate an arbitrary \(L^2\) function by bounded ones. Fourier inversion gives the strong operator recurrence in Theorem A. On the atomless class, the Cesàro squared point return tends to zero: directly,
$$
\frac1T\int_0^T\left|\int e^{-itE}d\nu_h(E)\right|^2dt
=\iint \left[\frac1T\int_0^T e^{-it(E-E')}dt\right]d\nu_h(E)d\nu_h(E')
\longrightarrow (\nu_h\otimes\nu_h)(E=E')=0
$$
by dominated convergence, equivalently Wiener's theorem. Thus recurrence along a sparse sequence and decay in mean coexist.

Finally, the condition \(h\notin H^1(\mathbb T^d)\) is residual in \(\mathscr P_d\). For each finite \(M\), the set \(\sum_k |k|^2|\widehat h(k)|^2>M\) is open by finite partial sums; it is dense since an arbitrarily small symmetric positive coefficient inserted at sufficiently high frequency contributes arbitrarily large \(|k|^2w_k^2\). Intersect over all \(M\). For any continuous real \(h\), \(e^{-ith}\in H^1\) with \(t\ne0\) is equivalent to \(h\in H^1\): the forward chain is standard; conversely cover the compact torus by finitely many coordinate neighborhoods on which the continuous \(h\) varies by less than \(\pi/|t|\). On each neighborhood the exponential has a smooth inverse branch on an open arc containing the range, extend it smoothly with bounded derivative across a small ambient neighborhood, then use the Sobolev chain rule locally. A partition of unity shows global \(H^1\) membership. This is the scalar local-inverse mechanism already noted in [4] and contained in the domain rigidity of [3]. Parseval identifies the position second moment of the evolved point mass with \(\sum |k|^2|\widehat {e^{-ith}}(k)|^2\), hence proves its claimed infinity on the residual non-\(H^1\) set. All the residual conditions above are countably many dense open intersections, so their simultaneous intersection is dense by completeness. Subtracting the common constant if desired leaves pure spectral type and moment assertions unchanged. For fixed-zero-constant recurrence, the same phase-density argument works directly in the fixed-zero subcone (pure-point approximants simply subtract their constant). This completes Theorem A.

## 6. A smooth symbol with almost all spectral mass singular continuous

It suffices to treat \(0<\varepsilon<1\). Use the interval \([-1/2,1/2]\) for \(\mathbb T\), and choose a small central neighborhood \((-r,r)\) with \(0<r<\varepsilon/8\). Choose a compact nowhere dense fat Cantor set \(E\subset(r,1/2)\) with \(2|E|>1-\varepsilon\). This exists by removing a countable dense collection of open intervals of arbitrarily small total length from a suitably long closed subinterval. There is a nonnegative \(C^\infty\) function \(G\) on \([0,1/2]\) strictly positive outside \(E\cup\{0,1/2\}\), vanishing with all derivatives on this closed set: on each complementary open interval put a positive smooth bump flat at its endpoints, multiplied by a sufficiently small positive amplitude to make the sum converge in every \(C^m\) norm. Explicitly, enumerate the intervals and choose the \(j\)th amplitude so that all seminorms through order \(j\) are \(\le 2^{-j}\). This ensures every sum derivative vanishes on the closed set, by termwise convergence.

Define on \([0,1/2]\) the function \(f(x)=\int_0^x G(s)ds\), extended evenly and periodically to the circle. Endpoint flatness gives a smooth extension. It is strictly increasing on the half-circle: every nonempty interval contains a complementary open subinterval where \(G>0\). Its image of \(E\) has Lebesgue measure zero, by the one-dimensional area formula for a \(C^1\) increasing function (\(\int_E |f'|=0\)). Yet its pushforward of the restriction to \(E\) is nonatomic (strict increase) of mass \(|E|\). The reflected copy gives total mass \(2|E|\), carried by the same null set.

Apply the compact correction (4) to \(f\), supported in the central interval \((-r,r)\), and add a tiny positive bump there to ensure all nonzero Fourier coefficients positive. Call the resulting smooth positive-coefficient symbol \(h_0\). Outside the central interval it is exactly \(f\). To remove any possible atoms created inside, use a further nonnegative-coefficient smooth bump \(b_1\) on the central interval. Choose \(b_1=u*\widetilde u\) with \(u\) even nonnegative smooth, positive and strictly decreasing in \(|x|\) inside \((-r/2,r/2)\), zero outside. Then \(b_1\) is strictly decreasing on \(0<x<r\) and positive there, zero for \(x\ge r\) on the positive half-circle. To justify strict decrease, represent \(u\) by layer-cake integrals of indicators of centered intervals. Each pair's convolution is the length of overlap of the two intervals separated by \(x\), nonincreasing in \(x\ge0\). For any \(0\le x_1<x_2<r\), choose an open set of pairs of almost equal radii \(R<r/2\) with \(2R>x_2\) and radius difference \(<x_2\); their overlap length is strictly smaller at \(x_2\) than at \(x_1\). Strict monotonicity and continuity of \(u\) ensure such pairs of levels have positive measure. Integrating gives the assertion; the boundary case \(x_2=r\) follows from positivity inside and vanishing at \(r\).

For \(\lambda>0\), put \(h_\lambda=h_0+\lambda b_1\). For two distinct coordinates \(x,y\in(0,1/2)\), if both are outside the central interval then \(h_\lambda(x)\ne h_\lambda(y)\) by strict increase of \(f\). Otherwise \(b_1(x)\ne b_1(y)\); equality \(h_\lambda(x)=h_\lambda(y)\) can occur for at most one \(\lambda\). Thus Fubini over the two coordinates and \(\lambda\in(0,1)\) shows that for almost every positive \(\lambda\) the pair-equality set has two-dimensional measure zero. Reflection extends this conclusion to the whole circle (the diagonal/reflection pairs have measure zero). This is equivalent to \(\sum_e\nu_{h_\lambda}(\{e\})^2=0\), hence no atoms. Choose one such \(\lambda\), and subtract the constant coefficient if desired. All hoppings remain strictly positive and rapid-decaying. Outside \((-r,r)\) the symbol is \(f\); its pushforward mass restricted to \(E\cup(-E)\) is supported on a null set and has mass \(2|E|>1-\varepsilon\). As the full measure has no atoms, this is singular-continuous mass. Some complementary open subinterval outside the central interval has strictly positive derivative, giving an AC component of positive mass. This proves the existence assertion of Theorem B.

For the converse let \(h\) be real and nonconstant \(C^1\) on a torus. Its continuous gradient is nonzero on some open set, so pushforward of that open set's volume is absolutely continuous (local coordinate inversion). The same conclusion for Lipschitz \(h\) follows from the fact that its weak gradient is not zero almost everywhere, as a vanishing weak gradient on the connected torus implies a constant function. The set \(\{|\nabla h|>0\}\) therefore has positive measure; by the Lipschitz coarea formula, for every Lebesgue-null \(B\subset\mathbb R\),
$$
\int_{h^{-1}(B)}|\nabla h|\,dm=0.
$$
The restriction of volume to \(\{|\nabla h|>0\}\) consequently pushes forward to an absolutely continuous measure of positive total mass. This gives the asserted exact obstruction to pure singular-continuous type for nonconstant Lipschitz scalar symbols.

## 7. Infinitely many distinct eigenvalues with rapid hopping decay

Choose mutually disjoint intervals \(I_j\) in \((r,1/2)\), accumulating only at an interior point, and compact nonempty subintervals \(J_j\subset I_j\). Take nonnegative smooth functions \(\psi_j\) compactly supported in \(I_j\) with \(\psi_j=1\) on \(J_j\). Choose distinct positive amplitudes \(a_j\downarrow0\) so small that \(a_j\|\psi_j\|_{C^m}\le2^{-j}\) whenever \(0\le m\le j\). Then
$$
f(x)=\sum_{j\ge1}a_j(\psi_j(x)+\psi_j(-x))
$$
is a real even \(C^\infty\) periodic function, agrees with \(a_j\) on \(J_j\), and all \(a_j\) distinct. Apply Section 2 with support \((-r,r)\) and strict positivity. The symbol remains equal to \(a_j\) on \(J_j\) and \(-J_j\), except for an optional common constant shift. Hence \(\nu_h\) has atoms at infinitely many distinct values, each of mass at least \(2|J_j|>0\); their level sets also give infinite multiplicity multiplication eigenvectors. This is a nonlocally finite connected crystal with all hoppings positive and decaying faster than any polynomial. By Theorem B's elementary converse, its spectral measure also has a nonzero AC component, consistent with its smoothness. Theorem C follows.

## 8. Scope of novelty and consequences

The source's deliberately vague generic question now has a precise answer in the full scalar Wiener cone they named: dense AC and dense pure point coexist with generic purely singular-continuous, dimension-zero spectral measures. Strong recurrence is simultaneous with time-averaged escape and infinite point-state second moments, illustrating why these dynamical notions cannot be substituted for one another. In particular our result does not infer localization from singular spectra or assert pointwise decay from absence of atoms. The random/product-topology subclasses of Questions 9.3–9.6 require separate arguments, not consequences of Baire genericity in this norm. The smooth construction answers existence of singular-continuous **component** and proves why pure singular continuity cannot extend to a nonconstant Lipschitz scalar Floquet symbol. Theorem C is a smooth regularity strengthening only; [3]'s actual Theorem 2 already gives the bare 9.1 conclusion. Problems 9.8 and 9.9 are explicitly not new claims here.

## References

[1] Joachim Kerner, Olaf Post, Mostafa Sabri, Matthias Täufer, *The curious spectra and dynamics of non-locally finite crystals*, Comm. Math. Phys. (2025), DOI 10.1007/s00220-025-05346-x; https://arxiv.org/pdf/2411.14965 . Actual §9 Problems 9.1, 9.2, 9.7–9.9; Theorems 4.1, 6.1, 6.3.

[2] A. Bernard, G. Muraz, *Locally constant almost everywhere Fourier transform*, in Function Spaces, Contemporary Mathematics 232, AMS (1999), 65–68. The density assertion for \(A(\mathbb T)\) is explicitly credited by [1], Problem 9.8 and reference [10]. Section 3 above gives a self-contained Cantor-composition argument and its finite-dimensional real-even version.

[3] Zixuan He, *Position-domain rigidity and the obstruction to universal subballistic crystal motion*, WRS-P005338-v1, actual Theorems 1–2 and §4, https://worldresearchstate.com/research/papers/WRS-P005338/v/1/paper.pdf . Theorem 1 answers [1]'s Problem 9.8 in its connected finite-motif class; Theorem 2 constructs nonconstant positive-coefficient locally constant almost everywhere Wiener symbols with polynomial hopping tails. Bare Problem 9.1 follows. Theorem 2 does not establish the density of such symbols throughout (1) or the generic singular-continuous class.

[4] Gaétan Leclerc, Mostafa Sabri, Tuomas Sahlsten, *Arbitrarily fast quantum dispersion in long-range crystals*, arXiv:2608.27326v2 (15 October 2026), https://arxiv.org/pdf/2608.27326v2 . Actual Theorem 1.1 and discussion §1.5 of Weierstrass transport dichotomy (point-state moment iff Sobolev through local analytic inverse), antecedent for the domain criterion used in §5.


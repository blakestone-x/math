# Exact infinite-volume Fourier ratio of induced Cayley boxes: all dimensions, boundary terms, and weighted kernels

Private mathematical research candidate; no external acceptance or priority claim.

## 1. Source and mathematical problem

V. Gupta and A. Iosevich, *Fourier Ratios of Graph Kernels: Energy Bounds, Optimal Labelings, and Recovery*, arXiv:2606.15475v2, §11 Question 11.9 (PDF p.32), explicitly asks for a meaningful finite-volume Fourier ratio for Cayley graphs of Z^d on growing boxes, and for its relation to the convolution symbol. The source uses the entrywise ℓ¹/ℓ² ratio of the two-dimensional unitary Fourier transform of the adjacency kernel. Here we use exactly that definition, retaining the natural product-group coordinates on the box rather than optimizing over arbitrary relabelings. All locally finite lattice Cayley graphs with finite generating sets are covered, including anisotropic rectangular boxes; weighted infinite-range kernels under an explicit logarithmic moment are also covered.

The answer depends on boundary conditions. For periodic tori, the symbol alone gives the limiting normalized ratio, by classical convolution diagonalization. For induced nonperiodic boxes, the boundary contributes additional positive constants, one integral for each nonempty set of coordinate directions. In particular the two limits usually differ even though the boundary occupies a vanishing fraction of the volume and has vanishing normalized Frobenius energy. This precise boundary correction is the contribution, not the classical diagonalization theorem or any Szegő eigenvalue/singular-value asymptotic.

Direct indexed literature screening on December 25, 2026 found classical Toeplitz/circulant comparison and Fourier convolution references, but no matching entrywise Fourier-ratio boundary formula. Credit classical background to R. M. Gray, *Toeplitz and Circulant Matrices: A Review*, Foundations and Trends in Communications and Information Theory 2(3) (2006), 155–239, https://ee.stanford.edu/~gray/CIT006-journal.pdf. Direct World Research State screening on December 25, 2026 returned zero full-text matches for both 'Fourier ratio lattice boxes Cayley graphs boundary' and 'Gupta Iosevich infinite volume Fourier ratio'; the exact source identifier also had zero hits in the separate random Fourier-law screening. Priority is provisional.

## 2. Notation and theorem

Fix dimension d≥1. Choose side lengths \(m=(m_1,\ldots,m_d)\) of positive integers, with min_i m_i→∞ and no comparability assumption. Let \(B_m=\prod_i\{0,\ldots,m_i-1\}\), \(H_m=\prod_i\mathbb Z/m_i\mathbb Z\), and \(N=\prod_i m_i\). We identify box vertices with the natural elements of this finite coordinate group.

Write \(e(t)=\exp(2\pi i t)\) and use normalized Lebesgue measure on \(\mathbb T=\mathbb R/\mathbb Z\). Let \((a_s)_{s\in\mathbb Z^d}\) be fixed real symmetric weights \(a_{-s}=a_s\), \(a_0=0\), not all zero. First take finite support, and eventually allow the summability condition
\[
 \sum_{s\in\mathbb Z^d}|a_s|\prod_{i=1}^d
       (1+\log(1+|s_i|))<\infty. \tag{1}
\]
For a simple Cayley graph, choose a finite symmetric nonzero step set and take its indicator as \(a_s\).

The induced free-boundary adjacency kernel on B_m is
\[
 A_m(x,y)=a_{y-x}, \qquad x,y\in B_m,
\]
where y−x is an ordinary integer difference, not a modular difference. Its Fourier coefficients and ratio are
\[
 \widehat A_m(\alpha,\beta)=
 \frac1N\sum_{x,y\in B_m} A_m(x,y)
 e\!\left(\sum_i(\alpha_i x_i+\beta_i y_i)/m_i\right),
 \quad
 \mathrm{FR}(A_m)=\frac{\|\widehat A_m\|_1}{\|\widehat A_m\|_2},
 \quad \alpha,\beta\in H_m.
\]
The ℓ¹ and ℓ² norms are entrywise counting norms over H_m². The sign convention for both Fourier variables is immaterial. We call FR/\(\sqrt N\) the box-normalized ratio.

For an integer displacement a define the finite signed-side boundary polynomial
\[
 D_a(\theta)=
 \begin{cases}
  \displaystyle\sum_{r=-a}^{-1} e(r\theta),&a>0,\\
  \displaystyle\sum_{r=0}^{-a-1} e(r\theta),&a<0,\\
  0,&a=0 .
 \end{cases} \tag{2}
\]
For each subset \(T\subseteq[d]\), let
\[
 F_T(\phi,\theta_T)
   =\sum_{s\in\mathbb Z^d} a_s e(s\cdot\phi)
          \prod_{i\in T}D_{s_i}(\theta_i),
 \qquad
 C_T=\int_{\mathbb T^d\times\mathbb T^{|T|}}
            |F_T(\phi,\theta_T)|\,d\phi\,d\theta_T . \tag{3}
\]
The empty product is 1, so \(F_\emptyset(\phi)=f(\phi)=\sum_s a_s e(s\cdot\phi)\), the ordinary convolution symbol. For infinite weights satisfying (1) the series for F_T is interpreted in L¹, as justified below. Each C_T is finite.

**Theorem.** Under (1), for all such growing rectangles,
\[
 \lim_{\min_i m_i\to\infty}
 \frac{\mathrm{FR}(A_m)}{\sqrt N}
   =\frac{\displaystyle\sum_{T\subseteq[d]} C_T}
          {\displaystyle(\sum_s |a_s|^2)^{1/2}} . \tag{4}
\]
For finite support, the convergence error is \(O_a(\sum_i m_i^{-1})\) for fixed dimension. The analogous periodic convolution kernel \(P_m(x,y)=\sum_{s\equiv y-x\pmod m}a_s\) has limit
\[
 \lim \frac{\mathrm{FR}(P_m)}{\sqrt N}
   =\frac{C_\emptyset}{(\sum_s |a_s|^2)^{1/2}} . \tag{5}
\]
Since \(a_0=0\) and the kernel is nonzero, the right side of (4) is strictly larger than that of (5). Thus the symbol term is exactly the toroidal limit, while induced edges on free-boundary boxes have a strictly positive boundary contribution even in the infinite-volume normalized ratio.

## 3. Exact coefficient decomposition in the finite-range case

For now assume finite support and all m_i exceed every |s_i| in that support. Write \(\kappa=\alpha+\beta\) in H_m and \(T=\{i:\kappa_i\ne0\}\). Relabeling α,β by κ,β is a bijection. Each nonzero matrix term for displacement s has y=x+s with both x and y inside the box; hence the allowed x_i range is an interval of length \(m_i-|s_i|\). The excluded positions relative to the entire coordinate group are:

* if \(s_i>0\), the last s_i positions \(m_i-s_i,\ldots,m_i-1\), congruent to −s_i,...,−1;
* if \(s_i<0\), the first −s_i positions \(0,\ldots,-s_i-1\);
* none if \(s_i=0\).

Their Fourier sum at frequency κ_i is exactly \(D_{s_i}(\kappa_i/m_i)\) in (2), with no approximation. By character orthogonality the complete-coordinate normalized sum is \(1_{\kappa_i=0}\). The normalized sum over allowed positions is therefore
\[
  \begin{cases}
   1-|s_i|/m_i,&\kappa_i=0,\\
   -m_i^{-1}D_{s_i}(\kappa_i/m_i),&\kappa_i\ne0 .
  \end{cases} \tag{6}
\]
Since the allowed positions factor across coordinates, substitution gives the exact coefficient identity
\[
 \widehat A_m(\alpha,\beta)=
 (-1)^{|T|}\!\prod_{i\in T} m_i^{-1}
 \sum_s a_s e\!\left(\sum_i s_i\beta_i/m_i\right)
    \prod_{i\in T}D_{s_i}(\kappa_i/m_i)
    \prod_{i\notin T}(1-|s_i|/m_i). \tag{7}
\]
The sign is common across s and disappears in absolute value.

For this fixed support set T, summing absolute coefficients and dividing by N yields an average with weights \(N^{-1}\prod_{i\in T}m_i^{-1}\), over all β∈H_m and over each κ_i∈{1,...,m_i−1} for i∈T, with κ_i=0 otherwise. The argument of the absolute value in (7), omitting the prefactor, tends uniformly to the fixed trigonometric polynomial F_T evaluated at \(\phi_i=\beta_i/m_i\), \(\theta_i=\kappa_i/m_i\). This follows from the finite sum of products and \(\prod_{i\notin T}(1-|s_i|/m_i)=1+O_a(\sum_i1/m_i)\). The absolute values also converge uniformly. The grid Riemann sums tend to \(C_T\), since omission of zero in the θ-coordinate samples has total measure deficiency \(1-\prod_{i\in T}(1-1/m_i)\to0\) and the integrand is continuous and bounded. In fact F_T is Lipschitz as a finite trigonometric polynomial, so the Riemann error is \(O_a(\sum_i1/m_i)\) by comparison on each mesh rectangle; the omission error has the same order.

Summing over the fixed finite family of \(2^d\) support sets gives
\[
 \frac{\|\widehat A_m\|_1}{N}\longrightarrow \sum_T C_T. \tag{8}
\]
This accounts for the full leading ℓ¹ contribution of all frequencies, including the near-diagonal frequencies associated with boundary strips. For every T there are asymptotically \(N\prod_{i\in T}m_i\) frequencies in its class, each scaled by \(\prod_{i\in T}m_i^{-1}\), which explains why every boundary codimension can survive in (8).

The two-variable transform is unitary because each one-variable unitary DFT has normalization \(N^{-1/2}\). Parseval gives
\[
 \frac{\|\widehat A_m\|_2^2}{N}
  =\frac{\|A_m\|_F^2}{N}
  =\sum_s |a_s|^2 \prod_i(1-|s_i|/m_i)_+ . \tag{9}
\]
Here the number of ordered pairs \(x,y\in B_m\) with y−x=s is exactly \(\prod_i(m_i-|s_i|)_+\). Thus (9) tends to \(\sum_s|a_s|^2>0\) with the same error order for finite support. Formula (4) follows.

## 4. Infinite-range extension and uniform truncation

Condition (1) implies absolute summability of a_s, hence square summability. We show the normalized Fourier ℓ¹ contribution of a single displacement s is bounded by a constant depending only on d times \(\prod_i(1+\log(1+|s_i|))\), uniformly in box dimensions. If any |s_i|≥m_i, that displacement has no allowed pair and contributes zero. Otherwise its transform factors as in (6)–(7), so the normalized ℓ¹ norm is exactly the product over i of
\[
  1-|s_i|/m_i
   +\frac1{m_i}\sum_{k=1}^{m_i-1}|D_{s_i}(k/m_i)|. \tag{10}
\]
There is no cancellation issue in this identity for a single displacement: the phase from β is unimodular and the product factorizes under summation over κ.

For a finite geometric sum of length l≥1, its modulus at θ equals that of \(D_{\pm l}(\theta)\) and is bounded by \(\min(l,|\sin(\pi\theta)|^{-1})\), with the endpoint interpreted by continuity. For k between 1 and floor(m/2), sin(πk/m)≥2k/m. Splitting the discrete sum at k=floor(m/l) (with an empty tail if this exceeds m/2) gives a uniform bound \(C(1+\log(1+l))\) for (1/m)Σ_{k=1}^{m−1}|D_{\pm l}(k/m)|: the small-k portion is bounded by 2l·floor(m/l)/m≤2, and the remaining harmonic portion is bounded by \(1+\log(1+l)\), for example by the integral comparison and floor(m/l)≥m/(2l) for l<m. The integral \(\int_{\mathbb T}|D_{\pm l}(\theta)|d\theta\) obeys the same bound by the analogous split at θ=1/l using symmetry; l=0 gives zero. Thus each factor of (10) is bounded by \(C'(1+\log(1+|s_i|))\).

By triangle inequality and (1), the normalized transformed ℓ¹ norm of the difference between A_m and its finite-range truncation to \(\|s\|_\infty≤R\) is bounded independently of m by
\[
 (C')^d\sum_{\|s\|_\infty>R}|a_s|
                      \prod_i(1+\log(1+|s_i|))\longrightarrow0 . \tag{11}
\]
The same integral estimate proves absolute convergence of the series of summands in (3) in L¹ on \(\mathbb T^{d+|T|}\), and bounds its truncation error by the same weighted tail. Apply the finite-range limit (8) at fixed R, then use (11) and let R→∞. Equation (9) remains exact and dominated convergence gives the denominator limit. This proves (4) in full stated scope. The finite-range error rate need not hold for infinite-range tails.

## 5. Periodic torus and strict boundary contribution

For \(P_m\), orthogonality immediately gives
\[
 \widehat P_m(\alpha,\beta)=1_{\alpha+\beta=0}\, f(\beta_1/m_1,\ldots,\beta_d/m_d).
\]
The symbol is continuous by absolute convergence of a_s. Its entrywise Fourier ℓ¹ norm divided by N tends to \(\int|f|=C_\emptyset\) by the ordinary Riemann sum. Its squared ℓ² norm divided by N tends to \(\int|f|^2=\sum_s|a_s|^2\) by the same Riemann argument and Parseval on the torus. This proves (5), including the periodization of infinite weights. No group relation with distinct shifts needs to be considered separately, because f is sampled from the absolutely convergent original series and the convolution uses its complete periodization.

For strictness, pick any s with a_s≠0. Since a_0=0, some coordinate i has s_i≠0. The φ-Fourier coefficient at s of the L¹ function F_{\{i\}}(φ,θ) is \(a_sD_{s_i}(\theta)\) for almost every θ, by Fubini and the L¹ convergence (or exactly for finite support). This polynomial is not zero almost everywhere, as \(D_{s_i}(0)=|s_i|>0\). Thus \(F_{\{i\}}\) is not zero almost everywhere and \(C_{\{i\}}>0\). This gives strict boundary increase for every nonzero loopless kernel in (4).

For finite range, the difference of the induced and periodic adjacency matrices has Frobenius norm squared \(O_a(N\sum_i m_i^{-1})=o(N)\), as only O_a(NΣ1/m_i) ordered edge pairs wrap around the omitted boundary strips and coefficients are uniformly bounded. Despite this small normalized Frobenius error and unchanged denominator and symbol, the Fourier ℓ¹ terms differ to leading order N. Thus a symbol-only or Frobenius approximation argument does not compute the induced-box Fourier ratio.

## 6. Examples and exact constants

### Paths versus cycles

In dimension 1, choose unit steps ±1, \(a_{-1}=a_1=1\). The free graph is a path, the periodic graph a cycle. Then
\[
 F_\emptyset(\phi)=2\cos(2\pi\phi),\quad
 F_{\{1\}}(\phi,\theta)=e(\phi-\theta)+e(-\phi).
\]
Each has mean absolute value \(4/\pi\): for the second, fixing θ merely shifts the phase of \(2|\cos(2\pi\phi-\pi\theta)|\). The denominator is sqrt2. Therefore, in the displayed natural consecutive/product coordinates,
\[
 \frac{\mathrm{FR}(\mathrm{path}_m)}{\sqrt m}\to
 \frac{4\sqrt2}{\pi},\qquad
 \frac{\mathrm{FR}(\mathrm{cycle}_m)}{\sqrt m}\to
 \frac{2\sqrt2}{\pi}.
\]
The open-boundary constant is exactly twice the periodic one. These are not assertions about the optimized minimum over all labelings of the path.

### Rectangular nearest-neighbor lattice in all dimensions

Take the ±coordinate unit steps in dimension d with all weights 1. Terms \(F_T\) vanish for |T|≥2, since each step has only one nonzero coordinate and \(D_0=0\). For T a singleton, C_T=4/π as in the path example. With \(U_i\) iid uniform on [0,1], equations (4)–(5) become
\[
 \frac{\mathrm{FR}(A_m)}{\sqrt N}\to
 \frac{\mathbb E|2\sum_{i=1}^d\cos(2\pi U_i)|+4d/\pi}{\sqrt{2d}},\quad
 \frac{\mathrm{FR}(P_m)}{\sqrt N}\to
 \frac{\mathbb E|2\sum_{i=1}^d\cos(2\pi U_i)|}{\sqrt{2d}}.
\]
For d=2 the first symbol integral is \(16/\pi^2\). Indeed 2(cos u+cos v)=4 cos((u+v)/2)cos((u−v)/2). The product of absolute cosines is periodic mod π in both transformed angles, and the map (u,v)→(u+v,u−v) mod 2π carries uniform Haar measure on the 2-torus to itself (surjective integer linear homomorphism). This gives \(4(2/\pi)^2\). Consequently the induced rectangular grid constant is \(8/\pi^2+4/\pi\), and the periodic grid constant is \(8/\pi^2\).

For steps with multiple nonzero coordinates, higher-order boundary intersections genuinely contribute. For example a single step and its reverse with all d components nonzero has \(C_T>0\) for every T by the same φ-Fourier coefficient argument in Section 5. Hence omitting corner contributions is not generally justified.

## 7. Reproducibility and limits

An independent direct finite-coefficient diagnostic by the author compares (7) against the original double-coordinate Fourier sum for finite paths, signed/weighted two-dimensional multi-coordinate steps, and a signed three-dimensional mixed-step box; it also checks Parseval (9). On 2,983 frequency pairs across eight finite boxes the largest absolute coefficient discrepancy was \(1.36\times10^{-14}\) in floating-point arithmetic, and every squared norm check passed. This is a numerical check of the finite identities only, not a proof substitute. Exact checker source: check-numerical.js, 2036 bytes, SHA256 a9f2dedfe25a6574da2dd780ec76265c2cf6f064d5ec221ce765779a3ada1747.

The source question asks about box finite-volume ratios and the convolution symbol. This paper supplies an exact answer in natural product-group coordinates for every locally finite lattice Cayley graph and the weighted class (1), including both free and periodic boundary conditions. It does not claim that product coordinates minimize over all permutations, nor a classification for arbitrary Følner shapes, arbitrary nonabelian groups, or all possible nonsummable kernels. No graph isoperimetric sharp extremum claim or external peer review is made. The separate random weighted and random regular Fourier-law manuscript addresses a different part of the source's questions.

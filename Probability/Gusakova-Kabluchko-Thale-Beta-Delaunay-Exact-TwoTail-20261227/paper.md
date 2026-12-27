# Exact two-tail asymptotics of beta- and beta-prime-Delaunay weighted typical volumes

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. No spatial-extreme-value claim. Fixed admissible parameters throughout.

## 1. Source and priority

Gusakova, Kabluchko, Thäle, *The beta-Delaunay tessellation I: Description of the model and geometry of typical cells*, arXiv:2005.13875v2, https://arxiv.org/pdf/2005.13875 (direct PDF physical pp.15–16, 21–22), Theorem 4.5, Remark 4.6, Eq. (4.3), Theorem 5.1. Journal Advances in Applied Probability 54 (2022). These give the *prior* independent radius/weighted-shape representation and exact volume Mellin transforms in both models; these are not novel.

Their *The beta-Delaunay tessellation III: Kendall's problem and limit theorems in high dimensions*, arXiv:2104.07348v1, https://arxiv.org/pdf/2104.07348 (physical p.11, Theorem 3.5), published ALEA 19 (2022), 23–50, https://alea.impa.br/articles/v19/19-02.pdf, establishes the logarithmic upper tail for beta-model under d+2β+ν≥0, and lower-tail equivalent C x^{ν+2} under d≥2(1−β). Its regular-simplex concentration theorem is prior. We sharpen both tails, remove all these restrictions by giving exact phase formulas, and additionally derive both tails for the beta-prime model of Part I. In the beta-model, the small-volume phase transition in dimensions d=2,3 includes a logarithmic critical factor absent from the domain of Part III's theorem.

The 2025 monograph Kabluchko, Steigenberger, Thäle, *Random Simplices*, DOI 10.1007/978-3-032-02864-8, Ch.6 ("Volumes of Beta-Type Simplices", DOI 10.1007/978-3-032-02864-8_6), §6.6 expressly derives a right-tail equivalent of the bounded beta-simplex volume. Full chapter inaccessible through current primary text search, so credit bounded-shape tail asymptotics as prior and do not claim novelty for those or the underlying Mellin method. The precise independently reconstructed moment proof below suffices without relying on that inaccessible theorem. No directly matching full two-tail Delaunay phase formula found in conventional current queries or targeted WRS/AIProofWatch searches (provisional priority; no guarantee). Live repository code searches for both exact arXiv IDs returned zero matching files before freeze; another classical Poisson-Delaunay companion is related but beta=−1 only and is not duplicated. This result is a prior-derived strengthening, not a claim of solving a named unresolved conjecture.

## 2. Notation and exact transforms

Use d as in the cited papers: the spatial tessellation dimension is n=d−1. Write V and V' for the volume of weighted typical cells in the beta and beta-prime tessellations, with intensity parameter γ>0. Assume d≥2, ν≥−1, and β>−1 in beta case. In beta-prime case assume β>(d+1)/2 and −1≤ν<2β−d. In particular these include ν=−1, d=2. The precise weights and center are those of Part I Theorem 4.5, not normalized shape volume.

Define p=d+1+2β>n, b=p/n, r=d+(ν−1)n/p, m=γΓ(d/2+β+1)/[√πΓ((d+1)/2+β+1)]. Then r>0 since d−2n/p>d−2≥0.
Let
B=[d(d+2β)+ν n+1]/2,
C=d(d+ν+2β)/2+1,
J=(d+ν)/2+β+1,
E_i=(i+ν+1)/2 (i=1,...,n).
All positive: B≥[d(d−2)−n+1]/2=(d−1)(d−2)/2 (strict), C>(d(d−3))/2+1 at ν=−1, positive by d≥2, J>(d−1)/2 and E_i≥i/2.

For beta-prime put q=2β−d−1>0, a_+=2β−d−ν=q+1−ν>0,
r'=d−(ν−1)n/q>0, m'=γΓ(β−(d+1)/2)/[√πΓ(β−d/2)].
Use B'=[d(2β−d)−ν n+1]/2>0,
C'=d a_+/2>0, J'=a_+/2>0, same E_i.
The exact moment functions, meromorphically extended as Gamma quotients, are
\[
M(s)=(n!)^{-s}m^{-ns/p}
\frac{\Gamma(r+ns/p)}{\Gamma(r)}
\frac{\Gamma(B)}{\Gamma(B+ns/2)}
\frac{\Gamma(C+ds/2)}{\Gamma(C)}
\left[\frac{\Gamma(J)}{\Gamma(J+s/2)}\right]^d
\prod_{i=1}^n\frac{\Gamma(E_i+s/2)}{\Gamma(E_i)}. \tag{1}
\]
\[
M'(s)=(n!)^{-s}(m')^{ns/q}
\frac{\Gamma(r'-ns/q)}{\Gamma(r')}
\frac{\Gamma(B'-ns/2)}{\Gamma(B')}
\frac{\Gamma(C')}{\Gamma(C'-ds/2)}
\left[\frac{\Gamma(J'-s/2)}{\Gamma(J')}\right]^d
\prod_{i=1}^n\frac{\Gamma(E_i+s/2)}{\Gamma(E_i)}. \tag{2}
\]
They equal actual moments respectively for real s>−ν−1 and −ν−1<s<a_+, by Part I Thm5.1, and also on complex strips wherever real moments there exist, via the holomorphic integral and identity theorem. We use initially a positive vertical line, in particular when ν=−1 (zero is known by continuity). No unsupported analytic continuation as an expectation is needed.

Notation for constants below: if a leftmost relevant pole is at s=−a (the first negative pole encountered from zero) of order h, L=lim_{u↓0}u^h M(−a+u) or corresponding M'. If a right relevant pole is at s=a>0, L=lim_{u↓0}u^h M'(a−u). Each is a finite explicit Gamma product: simply set other factors to their values at the pole and replace Γ(cu) by 1/(cu), or 1/Γ(cu) by cu. Thus the constants are positive, effective and include all intensity factors. We give all poles and identify exactly which Gamma factors participate. This is not an indirect unspecified constant.

## 3. Beta upper tail: exact prefactor and independent conditional shape defect

Set
\[
v_n=\frac{d^{d/2}}{n!\,n^{n/2}},\quad A=\frac{d^2+3d-2}{4}+d\beta>0,
\]
\[
K=\frac{\Gamma(B)\Gamma(J)^d}{\Gamma(C)\prod_i\Gamma(E_i)}
(2\pi)^{-1/2}
(d/2)^{C-1/2}(n/2)^{-(B-1/2)}(1/2)^{-A-(\nu+1)/2}.
\]
For the normalized score T=m(V/v_n)^b, as t→∞,
\[
\boxed{\Pr(T>t)\sim\frac{K b^{-A}}{\Gamma(r)}t^{r-1-A}e^{-t}.} \tag{3}
\]
In particular for V itself insert t=m(x/v_n)^b. This yields exactly the Part III Thm3.5(i) logarithmic limit without d+2β+ν≥0.

Let R and shape simplex Y=(Y_i) have the independent representation of Remark4.6. Thus R has positive density proportional to R^{2dβ+d²+νn}e^{-mR^p}, and shape joint density on n-ball is proportional to Vol(conv Y)^{ν+1}∏(1−|Y_i|²)^β. Write S=mR^p, W=Vol(conv Y)/v_n, H=W^b. Then S~Gamma(r,1), H∈(0,1] independent, and T=SH. The regular simplex maximizes volume among n+1 points in the n-ball: by bordering vertex coordinates with a constant column 1 and scaling to unit rows (vertices have norm ≤1), Hadamard's determinant bound with column constant √(1/d) and spatial scale √(n/d) gives Vol≤v_n, equality regular unit simplex. Almost sure positivity is absolute continuity. Set U=H^{-1}−1. Conditionally on T>t,
\[
(T-t,\ t U)\Longrightarrow (\mathcal E,\mathcal G), \tag{4}
\]
where independent E~Exp(1), G~Gamma(A,1). In particular
\[
t(1-W)\Rightarrow \mathcal G/b,\qquad S-t\Rightarrow\mathcal E+\mathcal G\sim\mathrm{Gamma}(1+A,1).
\]
These shape-deficit laws use the exact stochastic representation, not a general metric-rate claim for individual vertices.

Proof. Divide (1) by E[R^{ns}]=m^{-ns/p}Γ(r+ns/p)/Γ(r). This gives the bounded shape volume moment. Apply Stirling's formula Γ(as+c)~√(2π)(as)^{as+c−1/2}e^{-as}. The total slopes cancel, the coefficient on s in the logarithm is log(v_n), and the exponent of s is C−B+∑_i(E_i−1/2)−d(J−1/2). Since C−B=(ν+1)/2, this equals −A. The powers of 2π give −1/2, and the fixed slopes give the displayed K. Consequently E W^s~K s^{-A}. Also A>(d²−d−2)/4=(d−2)(d+1)/4≥0; thus no hidden zero shape exponent at n=1, ν=−1. We now have E H^s~K b^{-A}s^{-A}.

On U≤δ, log(1+U)≤U≤(1+δ)log(1+U). Using H=(1+U)^{-1}, this bounds e^{-rtU} between H^{(1+δ)rt} and H^{rt} for every r>0 (in this argument r can be replaced by any fixed positive number, independent of the gamma shape). The contribution U>δ is exponentially small in both bounds. A factor (1+U)^z for any fixed real z changes the small-U multiplicative bounds by a factor tending to 1 as δ↓0; beyond δ it is harmless since (1+U)^z e^{-rtU}≤C_z e^{-rtU/2} for t≥1. Therefore, for fixed c>0,z∈R,
\[
E[(1+U)^z e^{-ctU}]\sim K b^{-A}(ct)^{-A}. \tag{5}
\]
The gamma survival equivalent Q_r(x)~x^{r−1}e^{-x}/Γ(r) is uniform for x≥t as t→∞, by ordinary one-variable asymptotics. For T>t, its argument t(1+U)≥t. Integrate against U and apply (5); this proves (3).

For h,w≥0, conditional joint tail/Laplace transform for excess and U is
\[
\frac{E[e^{-wtU}Q_r((t+h)(1+U))]}{P(T>t)}
\longrightarrow e^{-h}(1+w)^{-A}.
\]
Indeed its integrand after extracting ((t+h)^{r−1}/Γ(r))e^{-(t+h)} is (1+U)^{r−1}e^{-((1+w)t+h)U}, and the same squeeze proves (5) for c_t→1+w>0. Marginal convergence at w=0 and h=0 gives tightness, and the mixed tail/Laplace transforms identify the unique independent limit on R_+² (subsequence limits may be tested at continuity points h since E marginal continuous). This proves (4). Since U=O_P(1/t) conditionally and 1−W=1−(1+U)^{-1/b}=U/b+O(U²), the other conclusions follow from S=T(1+U).

## 4. Mellin inversion lemma for both lower tails and beta-prime upper tail

Use a positive c in the actual moment strip of V or V'. For positive-valued X, continuity of log X and the available integrable characteristic function of its exponential tilt give
\[
\Pr(X>x)=\frac{1}{2\pi i}\int_{c-i\infty}^{c+i\infty} M_X(s)x^{-s}\frac{ds}{s}. \tag{6}
\]
In detail the finite measure e^{cy}P(log X∈dy) has Fourier transform M_X(c+it). Asymptotics below make it integrable, so Fourier inversion yields its continuous density. Integrate e^{-cy} times that density on y>log x; since c>0, absolute Fubini is justified by integral of e^{-cy} on this halfline and ∫|M_X(c+it)|dt<∞. This gives (6).

Uniform vertical-line estimates on any compact real-part interval as |Im s|→∞: Stirling's complex formula on these strips gives polynomial factors times exp(−π |Im s|·σ/2), where σ is sum of absolute Gamma argument slopes in numerator minus denominator. For (1), shape cancellations yield σ=n/p>0. For (2), σ=n+n/q>0 (B' and E_i each contribute n/2, J' contributes d/2 canceled by C', radial n/q remains). Uniformity includes negative-slope gamma factors and reciprocals: their arguments have imaginary parts with unbounded absolute value and bounded real part on each such strip, and are away from the negative real-axis sector. Thus rectangular contour shifts over fixed real-part intervals have horizontal integrals tending to zero. The new line can always avoid the real discrete poles, and the new integral has absolute bound O(x^{-c_new}) for fixed c_new. All relevant poles are real because their arguments are affine real functions with real nonzero slopes; reciprocal Gamma factors may cancel poles but introduce none. Exponential base factors with positive bases are entire and bounded in absolute value on each such strip.

A first negative pole at −a, order h and positive L as above, gives lower-tail equivalent
\[
\Pr(X\le x)\sim \frac{L}{a(h-1)!}x^{a}(\log(1/x))^{h-1},\quad x\downarrow0. \tag{7}
\]
Indeed from c>0 shift to a fixed line just left of −a, encountering s=0 (M_X(0)=1 from (1)/(2)) and s=−a only. The survival equals shifted integral plus these residues; complement subtracts the negative-pole residue. Its highest logarithm coefficient is −L/[a(h−1)!], since x^{-s}=x^a e^{(s+a)\log(1/x)}. Higher/deeper poles irrelevant and lower-degree logs are smaller. New line contributes O(x^{a+δ}). For h=1 this also gives an absolute higher-power error. No existence of negative moments beyond the source domain is assumed.

Analogously first positive pole a in (2), order h and L positive as above, gives
\[
\Pr(X>x)\sim \frac{L}{a(h-1)!}x^{-a}(\log x)^{h-1},\quad x\to\infty. \tag{8}
\]
Shift right past a, subtract its residue (orientation); coefficient negative since M_X(s)~L/(a−s)^h, and x^{-s}=x^{-a}e^{-(s-a)\log x}. Error O(x^{-a−δ}) plus lower-degree log terms. This also directly gives eventual continuous density tail by Fourier inversion without 1/s, but no density claim needed. The moment strip endpoint can subsequently be identified from the tail equivalents, not assumed in the proof.

## 5. Complete beta lower-tail phase diagram

Put a_1=ν+2, a_2=d+ν+2β+2/d, a=min(a_1,a_2)>0, h=1 if distinct and h=2 at equality. Use (7) with L=lim_{u↓0}u^h M(−a+u). Explicit gamma-product prescription: in M(−a+u) replace Γ(E_1+s/2) by 2/u if a=a_1, replace Γ(C+ds/2) by 2/(du) if a=a_2, and evaluate all remaining factors at s=−a, then multiply the surviving constants. All other factors are finite strictly positive at −a.

Proof of last assertion and complete pole classification. E_i+s/2 has first zero at −ν−1−i, so i=1 is nearest; C+ds/2 first pole is −a_2. Radial first negative pole has modulus a_3=dp/n+ν−1, and a_3−a_2=p/n−2/d>0 (since p>n and d≥2). At s=−a_2, B+ns/2=(d+2β−1+2/d)/2>0 and J+s/2=1−1/d>0. At s=−a with a≤a_2 these are at least as large. For whichever Gamma numerator does not hit zero, all arguments strictly positive. No cancellation at the first pole(s), and the poles are isolated, so choose δ>0 before the next pole. Inversion lemma completes proof including exact coefficient.

Equivalently:
* d≥4: a=ν+2 always.
* d=3: a_1 regime for β>−5/6, a_2 regime for −1<β<−5/6, and C x^{ν+2} log(1/x) at β=−5/6.
* d=2: a_1 regime for β>−1/2, a_2=ν+2β+3 regime for −1<β<−1/2, and C x^{ν+2} log(1/x) at β=−1/2.

Here C is L/[a(h−1)!]. The Part III condition d≥2(1−β) entails a_2>a_1 because d+2β≥2, hence recovers their conclusion. The exact lower phase is new relative to that stated theorem. As a check at d=2 the shape is a weighted distance of two beta points on [−1,1]. Near endpoint x=1, each unweighted point has density proportional to (1−x)^β; two points in the same endpoint layer of width ε have total probability order ε^{2(β+1)}. Weight by their distance^{ν+1} adds ν+1 to exponent; threshold when 2(β+1)=1 precisely agrees with a_2 vs a_1. This check is not needed for the proof. No formula is asserted for β=−1 (a singular classical limit beyond current assumption).

## 6. Complete beta-prime tails

Lower tail: let a=ν+2 and L_−=lim_{u↓0}u M'(−a+u), explicitly with Γ(E_1+s/2) replaced by 2/u and all other factors evaluated at −a. They are positive finite: B',r',J',C' arguments rise as s moves negative and E_i for i≥2 stay positive. Hence simple pole and
\[
\Pr(V'\le x)\sim(L_-/a)x^a.
\]

Upper tail: a_+=2β−d−ν>0 as in §2. The first positive pole is at a_+ of order h=d−1. Indeed Γ(J'−s/2)^d has order d, and 1/Γ(C'−ds/2) cancels precisely one order. At s=a_+, B'−ns/2=(2β−d+1)/2>0 and r'−na_+/q=1 (calculation: d−n(ν−1+a_+)/q=d−n). All E_i+s/2 positive. The radial positive pole occurs later, at a_++q/n, and B' pole also later. Thus no nearer positive pole. The leading coefficient is
\[
L_+= (n!)^{-a_+}(m')^{na_+/q}
\frac{1}{\Gamma(r')}
\frac{\Gamma((2β-d+1)/2)}{\Gamma(B')}
\frac{d\,2^{d-1}\Gamma(C')}{\Gamma(J')^d}
\prod_{i=1}^n\frac{\Gamma(E_i+a_+/2)}{\Gamma(E_i)}.
\]
Here Γ(1)=1 from the radial factor, and Γ(u/2)^d/Γ(du/2)~d\,2^{d-1}u^{-(d-1)}. Formula (8) gives
\[
\boxed{\Pr(V'>x)\sim\frac{L_+}{a_+(d-2)!}x^{-a_+}(\log x)^{d-2}.}
\]
At d=2 the cancellation leaves a simple pole and no log factor. This is compatible with the geometric mechanism of multiple far shape vertices, but no assertion of individual vertex configurations. Intensity γ enters with the beta-prime scaling m'^{na_+/q}; beta-prime inverse radial law has a finite moment at s=a_+, so it does not change the shape's leading logarithmic multiplicity.

All moments can now be classified: beta V has finite real moment iff s>−min(a_1,a_2), and beta-prime V' iff −ν−2<s<a_+ (both endpoint divergences follow from tail integral, including every positive log exponent). In the beta case no upper moment bound. These exact domains follow *after* the tail proof.

## 7. Independent-check guide

Check exact Part I PDF physical p21 Eq (4.9)/(4.10) and Thm5.1 continuation p22; m,m' Eq4.3 and gamma ratio formulas. Check slopes in each Stirling expansion, the negative and positive poles, and contour orientation. Check d=2 example β=0 ν=−1: unweighted shape on [−1,1], W=distance/2 with density 2(1−W), hence E W^s=2/[(s+1)(s+2)] and K=2, A=2. At beta-prime d=2 all formula factors well-defined, h=1. Check source threshold d+2β+ν≥0 in III Thm3.5(i); the present Gamma argument is valid below it, e.g. d=2, ν=−1, β=−3/4. Scope: one weighted typical volume, all fixed admissible parameters; no spatial maxima, simultaneous parameter/dimension limits, or exact geometry-metric rate. No public edit was made.

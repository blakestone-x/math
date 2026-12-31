# Yan–Zheng Question 4.2: exact criterion for two-sided Weyl translates of arbitrary measurable Toeplitz symbols

Source: Fugang Yan and Dechao Zheng, "Toeplitz operators on Fock space via higher order two-variable Berezin transforms", arXiv:2612.45845v1, §1 Eq.(1.1), §4 Question 4.2, Theorem 4.3 and Proposition 4.1. Source explicitly defines T_g on D=span of reproducing kernels in lines 48–73, and asks when W_a T_g W_b* is Toeplitz. Theorem 4.3 gives an exact Fourier criterion when g and output h are both Schwartz, n=1. Here solve for the entire original measurable-symbol class (1.1), all n, using an explicit Gaussian-weighted Fourier–Laplace test on g. Also determine convexity of the complete allowable-difference set, real-symbol symmetry, and absence of nonzero admissible differences when g lies in a bounded strip transverse to the corresponding direction. Do not claim first Weyl covariance or first Schwartz product formula; these are source antecedents. Equality on D as defined in source, and on Fock space for their bounded extensions when these exist (no maximal unbounded-domain claim).

## 1. Definitions and theorem

Let n≥1, m=2n, identify x=(x_R,x_I)∈R^m with x_R+i x_I∈C^n. Use bilinear dot for vectors, including complexifications. Let dλ=π^{-n}e^{-|x|²}dx. Fock F² uses inner product linear in first variable and reproducing kernel K_w(v)=e^{v·bar w}; k_w=e^{-|w|²/2}K_w. D=span{K_w}. For measurable g define admissibility g∈A as in source:
    g k_w∈L²(λ) for all w∈C^n.
Equivalently (x∈R^m)
    ∫ |g(x)|² e^{-|x|²+2v·x} dx < ∞ for every v∈R^m.
Then T_g f=P(gf) on D. W_a f(z)=e^{z·bar a-|a|²/2} f(z-a), so W_a maps D bijectively to D, adjoint W_{-a}.

Define the entire Fourier–Laplace transform
    G_g(ζ)=∫_{R^m} g(x)e^{-|x|²}e^{-i ζ·x} dx,   ζ∈C^m.       (F)
Admissibility with v=0 already gives absolute convergence uniformly on compact ζ sets, by Cauchy–Schwarz with g e^{-|x|²/2}∈L² and Gaussian domination of all polynomial/exponential factors; hence G_g entire by dominated differentiation.

For p,w∈R^m put
    N_{p,w}(g)=∫_{R^m}∫_{R^m} e^{2 p·X} |G_g(X+iY)|² e^{-|Y-w|²} dX dY,
and set D_g={p: N_{p,w}(g)<∞ for every w∈R^m}.

Theorem:
(i) For g∈A and a,b∈C^n, W_a T_g W_b* equals T_h on D for a unique (a.e.) h∈A iff
    p = J(a-b)/2 ∈ D_g,                                  (1)
where J is multiplication by i in real coordinates, J(x_R,x_I)=(-x_I,x_R). Thus eligibility depends only on a-b, not its common displacement.
(ii) In the affirmative case the exact symbol is recovered by Fourier inversion:
    h(x)=e^{|x|²} F^{-1}[F_{a,b}](x)  a.e.,                 (2)
with F^{-1} normalized inverse of our unnormalized Fourier transform, evaluated on real frequencies, where
    F_{a,b}(ζ)=exp[-(|a|²+|b|²)/2 - iζ·d] G_g(ζ-iq),        (3)
    d=(b+bar a, i(bar a-b))/2∈C^m,
    q=(bar b+a, i(bar b-a))=2 bar d.
The inverse Fourier integral may be interpreted in L²; the established condition guarantees it.
(iii) D_g is convex and contains 0; it is symmetric if g is real a.e. For nonzero g supported, up to null sets, in a slab {l≤e·x≤u} with finite l,u and unit e∈R^m, D_g contains no nonzero p proportional to e. In particular, if g is nonzero and compactly supported, W_a T_g W_b* is Toeplitz in the original measurable-symbol class iff a=b. This holds even for nonzero smooth compactly supported g, and output h is allowed unbounded.
(iv) For g≡1, D_g=R^m; formula (3) yields the usual Weyl plane-wave symbol, in agreement with source Proposition 4.1. For Schwartz g and desired Schwartz h in n=1, this framework is compatible with source Theorem 4.3; it allows general measurable h, not necessarily Schwartz.

## 2. Exact range lemma for the entire Fourier–Laplace transform

For an entire F:C^m→C, define
    M_w(F)=∫_{R^m}∫_{R^m}|F(X+iY)|²e^{-|Y-w|²}dX dY.
Claim: F=G_h for some h∈A iff M_w(F)<∞ for every w∈R^m; then h unique and
    M_w(F)=(2π)^m π^{m/2} ∫ |h(x)|² e^{-|x|²+2 w·x} dx.       (4)
Indeed for h∈A, at fixed Y, F(X+iY) is Fourier transform of h(x)e^{-|x|²+Y·x} in L¹∩L² (admissibility, Cauchy–Schwarz). Plancherel followed Tonelli gives
    M_w(F)=(2π)^m ∫ |h(x)|² e^{-2|x|²} ∫ e^{2 Y·x-|Y-w|²} dY dx,
and complete square yields (4).

For converse use standard unitary Segal–Bargmann transform B from L²(R^m,dx) onto Fock F²(C^m, π^{-m}e^{-|z|²}dz):
    (Bf)(z)=π^{-m/4}∫ f(x)e^{-(|x|²+z·z)/2+√2 x·z} dx.
This explicit transform and surjectivity are classical (can also verify via orthonormal Hermite functions and monomial basis). Define
    H(z)=π^{-m/4} e^{-z·z/2} F(i√2 z).
Then H entire, and changing ζ=i√2 z gives
    ∥H∥²_Fock = const_m ∫ |F(ζ)|² e^{- |Im ζ|²} dζ
                = const_m M_0(F).
Check exponent: z=-i ζ/√2, hence |-z·z/2| in exponential contributes Re(ζ·ζ)/2, while e^{-|z|²}=e^{-|ζ|²/2}; their sum is -|Im ζ|². Thus finite M_0 yields f∈L² by B surjectivity. Rearrange H=Bf to obtain
    F(ζ)=∫ f(x)e^{-|x|²/2}e^{-iζ·x} dx.
Put h=f e^{|x|²/2}; baseline h∈L²(e^{-|x|²}dx) and G_h=F entire by the same Gaussian bound. For any w, apply the baseline argument to shifted entire F(ζ+iw), whose M_0 equals M_w(F) by Y shift. It produces baseline h_w∈L²(e^{-|x|²}dx). On the real axis both h_w e^{-|x|²} and h e^{-|x|²+w·x} are L¹ (Gaussian Cauchy–Schwarz from baseline), with equal Fourier transforms. Fourier uniqueness in L¹ gives h_w(x)=h(x)e^{w·x} a.e. This holds separately for every w, sufficient for admissibility. Claim (4) follows. Also h e^{-|x|²}∈L¹∩L², so L² Fourier inversion gives (2). No claim about unknown h in this criterion: M_w(F) uses explicit known entire F.

## 3. Weyl-kernel calculation and exact condition

Test the desired equality on arbitrary unnormalized reproducing kernels K_w,K_z, since D is dense and every output on a kernel lies in F². (Here w,z∈C^n are kernel parameters, distinct from real test weight w of §2.) Directly
    W_{-b} K_w(v) = e^{b·bar w-|b|²/2} K_{w-b}(v).
Likewise W_{-a} K_z. Using adjoint and inner product linear first,
    ⟨W_a T_g W_b* K_w, K_z⟩
      = π^{-n} exp[b·bar w+bar a·z-(|a|²+|b|²)/2]
        ×∫ g(v)e^{(bar w-bar b)·v+(z-a)·bar v-|v|²} dv.      (5)
Every complex ζ=(ζ_R,ζ_I) can be written uniquely with
    bar w=(-i ζ_R-ζ_I)/2, z=(-i ζ_R+ζ_I)/2,
so that bar w·v+z·bar v=-iζ·x. Furthermore
    bar b·v+a·bar v=q·x,
    b·bar w+bar a·z=-i ζ·d.
Indeed q=(bar b+a,i(bar b-a)), and d as above; both are vectors in complexified real dimension m. Since -i(ζ-iq)·x=-iζ·x-q·x, Eq.(5) equals π^{-n}F_{a,b}(ζ) with (3).
On the other hand ⟨T_h K_w,K_z⟩=π^{-n}G_h(ζ). Thus equality on D is equivalent to G_h=F_{a,b}, not just equality on a diagonal. §2 proves existence iff all M_w(F_{a,b}) finite and uniqueness a.e. (injective Fourier transform). If T_g has bounded extension, equality on D gives bounded extension of T_h by unitary conjugation; no new maximal-domain assumptions.

Write d=D+i p, q=q_R+i q_I, and change variables U=X+q_I, V=Y-q_R in (3). Since |e^{-i(X+iY)·d}|²=e^{2p·X+2D·Y},
    M_w(F_{a,b})= C_{a,b,w} ∫∫e^{2p·U}|G_g(U+iV)|²
                                   e^{-|V-(w+D-q_R)|²} dU dV,    (6)
with C strictly positive finite; complete square in Y. As w ranges over all R^m so does w+D-q_R. Direct coordinates give p=( (Im b-Im a)/2, (Re a-Re b)/2)=J(a-b)/2. This proves (1). It also proves common-shift invariance for every g, not merely Schwartz.

Check example g≡1: G=π^{m/2}exp(-ζ·ζ/4), Gaussian norms allow every p. Inverting (3), h(x)=C exp[-d·d+2 bar d·d] exp[2(d-bar d)·x] where C=exp[-(|a|²+|b|²)/2]; d=D+ip. This equals exp[|a-b|²/2-i Im(b·bar a)] exp[2i Im((bar a-bar b)·z)] with z=x_R+i x_I. Indeed |a|²+|b|²=2(|D|²+|p|²), -2D·p=-Im(b·bar a), and 4p·x=2 Im((bar a-bar b)·z). It matches W_aW_b*=e^{-i Im(b·bar a)}W_{a-b} and source plane-wave representation. For a=b, p=0, source W_a T_g W_a*=T_{g(·-a)} holds also directly by change of variable; admissible class translation-invariant since its condition all v.

## 4. Convex domain and bounded-strip obstruction

0∈D_g by (4). For p_0,p_1∈D_g, 0<t<1:
    N_{(1-t)p_0+t p_1,w}(g)
      ≤ N_{p_0,w}(g)^{1-t} N_{p_1,w}(g)^t
by Hölder on the product integrand (nonnegative), for every w. Thus convex. If g real, G_g(-X+iY)=bar G_g(X+iY), giving N_{-p,w}=N_{p,w} and symmetry. No claim that D_g is open or closed.

Assume g≠0 supported in slab l≤e·x≤u and p=c e, c≠0, belonged to D_g. Rotate/reverse coordinates so e=e_1, p=(c,0,...,0), c>0. Finiteness N_{p,0} implies for almost every Y,
    e^{c X_1} G_g(X+iY) ∈L²_X.
Fix one such Y. The function f(x)=g(x)e^{-|x|²+Y·x} is nonzero L¹∩L² (admissibility) supported in same slab, and its Fourier transform is G_g(X+iY). Use partial Plancherel in the other m−1 coordinates and Tonelli; for almost every x'∈R^{m−1}, the one-dimensional slice f(·,x')∈L²(R) has compact support in [l,u], and e^{cξ} times its one-dimensional Fourier transform is L². This step follows by ordinary partial Fourier unitary on L², multiplication e^{cξ} commutes with inverse Fourier in X', first truncate ξ to finite intervals if desired and then monotone convergence. Nonzero f means at least a positive measure of nonzero slices. We show each slice must be zero, contradiction.

One-dimensional elementary uniqueness lemma: if ψ∈L² has bounded support and e^{cξ} ψhat(ξ)∈L², c>0, then ψ=0. On the strip -c<Im z<0 the inverse Fourier integral
    Ψ(z)=(2π)^{-1}∫ ψhat(ξ)e^{iξ z} dξ
converges absolutely by Cauchy–Schwarz separately on positive and negative half-lines, with exponential slack uniformly on compact sub-strips; Ψ is holomorphic by dominated differentiated integrals. As y↑0 from below, Plancherel and dominated convergence give Ψ(·+iy)→ψ in L²: weight e^{-ξ y} bounded by e^{cξ} for ξ≥0 and 1 for ξ<0. Also horizontal L² norms uniformly bounded for -c<y<0. Choose a real interval disjoint from bounded support. In a small disk centered there and contained in the extended strip region, glue Ψ on lower half and zero on upper half. The resulting locally integrable function has distributional ∂bar=0: integrate by parts below horizontal line -ε, the boundary contribution tends to zero against every compactly supported test function in disk by the L² trace ψ=0 on the real interval, and removed strip integrals vanish by uniform horizontal L² bounds. The distributional Weyl lemma for Cauchy–Riemann gives a holomorphic representative on disk (or directly convolve a mollifier and use standard local holomorphic convergence). It is zero on the upper open half, hence zero also below. Then identity theorem throughout lower strip and L² boundary limit prove ψ=0. For c<0 reflect x. This proves the obstruction even for complex-valued symbols (one-sided weight suffices). For compact support every unit direction gives a bounded slab. Conversely a=b always allowed, completing classification.

## 5. Prior scope and reproducibility

Source §1 Eq.(1.1) lines 48–73 explicitly fixes D; Question4.2 (PDF p30) then restricts source discussion to Schwartz C; Theorem4.3 (4.2)-(4.3) gives exact Schwartz-output criterion. Our full source-symbol eligibility is genuinely broader because h allowed arbitrary A and unbounded. We credit the classical Segal–Bargmann unitary (Hermite basis), Plancherel, Weyl operator covariance and elementary strip uniqueness. No claim of new general Weyl/anti-Wick symbolic calculus, no solution to source Berger–Coburn conjecture (already disproved by Looi/Virtanen as source states), and no maximal-domain unbounded operator equality. Primary source https://arxiv.org/pdf/2612.45845v1. Exact own query YanZheng and source ID no results (pending independent prior); raw WRS and AIRR IDs/title no results. Nearby cross-Toeplitz/coherent symbolic calculus and Coburn prior noted but further targeted independent priority requested.

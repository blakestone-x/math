# Exact simultaneous finite monodromy-jet controllability for complex Hill operators

## Abstract

For any prescribed positive period, any finite list of distinct complex energies, and any finite Taylor jet of a determinant-one matrix at each energy, we construct a smooth complex periodic scalar potential whose monodromy has exactly those jets. The potential can be zero in a neighborhood of the period seam. The method combines a truncated polynomial algebra with arbitrarily short smooth controls: a fast rotation creates a missing upper shear, a singular diagonal conjugation isolates the spectral-parameter drift, and positive-time reachable endpoints become dense in the entire finite jet group. A local holomorphic submersion then turns this density into exact control, including an exactly prescribed elapsed time. As a consequence, every admissible finite pattern of algebraic periodic or antiperiodic multiplicities, geometric multiplicities, and immovable Dirichlet and Neumann multiplicities is realized simultaneously for one prescribed period. In particular the inequality in Gesztesy–Weikard's 1996 theory is the only numerical restriction for nonconstant potentials at a selected finite list of periodic or antiperiodic energies. The same jet theorem gives arbitrary exact higher-order discriminant degeneracies at every prescribed nonexceptional Floquet quasimomentum, beyond the order-two, order-three and special order-four constructions studied by Borisov–Taimanov in December 2026. The original 2015 Weikard existence question was already answered by Chen–Lin in 2018; our result is the unrestricted finite-jet and simultaneous multiplicity realization, not priority for the earlier counterexample.

## 1. Statements

Consider
$$
-y''+q(x)y=z y,\qquad
U'(x,z)=\begin{pmatrix}0&1\\q(x)-z&0\end{pmatrix}U(x,z),
\qquad U(0,z)=I.
$$
For a period $T>0$, put $M(z)=U(T,z)$ and $\Delta(z)=\operatorname{tr}M(z)$. The initial coordinates are the physical values $(y,y')$; no energy-dependent similarity or interval rescaling is implicit in the following theorem.

**Theorem 1 (arbitrary simultaneous jets at fixed time).** Let $T>0$ and let $z_1,\ldots,z_s$ be distinct complex numbers. For integers $N_j\ge0$, let
$$
R=\mathbb C[z]\big/\left(\prod_{j=1}^{s}(z-z_j)^{N_j+1}\right).
$$
For every $g\in SL_2(R)$ there is $q\in C_c^\infty((0,T);\mathbb C)$ such that the class in $SL_2(R)$ of $M(z)$ is exactly $g$. Equivalently, at each $z_j$, every determinant-one Taylor jet through order $N_j$ can be prescribed simultaneously. Extending $q$ periodically gives a smooth periodic potential with this monodromy.

Here the class of an entire function is its list of Taylor polynomials, as identified with $R$ by the Chinese remainder isomorphism. No bound on the size or derivatives of the potential is imposed. The conclusion concerns complex potentials, not real potentials.

**Corollary 2 (complete finite spectral multiplicity realization).** Fix $T>0$, distinct energies $z_1,\dots,z_s\in\mathbb C$, and for each $j$ a sign $\varepsilon_j\in\{1,-1\}$ and an integer $d_j\ge1$. Independently prescribe either

* geometric multiplicity one, with immovable Dirichlet and Neumann multiplicities both zero; or
* geometric multiplicity two, with common immovable multiplicity $p_j\ge1$ and $2p_j\le d_j$.

There is one $C^\infty$ complex potential, of period $T$, for which each $z_j$ is an eigenvalue of the indicated periodic ($\varepsilon_j=1$) or antiperiodic ($\varepsilon_j=-1$) problem, has exactly algebraic multiplicity $d_j$, and has precisely the specified geometric and immovable multiplicities. Other energies are unrestricted.

The necessary conditions for nonconstant potentials in this corollary are the classical identities and inequality of Gesztesy–Weikard [1], quoted explicitly in Weikard's 2015 problem [2]. In the exceptional constant-potential case $qequiv z_j$ at energy $z_j$, free monodromy is unipotent and the immovable Neumann multiplicity is one while the Dirichlet multiplicity is zero. Our constructed potentials are nonconstant; this case is not part of the classical nonconstant-potential classification. The sufficiency extends far beyond the already-known existence of an example with positive excess $d-2p$.

## 2. The finite jet group

Write $Z$ for the class of $z$ in $R$ and let
$$
E=\begin{pmatrix}0&1\\0&0\end{pmatrix},
\quad F=\begin{pmatrix}0&0\\1&0\end{pmatrix},
\quad H=[E,F],\qquad D=E-ZF.
$$
The group $G=SL_2(R)$ is a connected finite-dimensional complex Lie group with Lie algebra $\mathfrak g=sl_2(R)$ and complex dimension $n=3\dim_{\mathbb C}R$. To see this directly, the Chinese remainder theorem decomposes $R$ into local rings $\mathbb C[w]/(w^{N_j+1})$. In a local factor, evaluation at $w=0$ is a split surjection onto $SL_2(\mathbb C)$. The kernel consists of matrices $I+X$ with nilpotent entries in the ideal $(w)$. Polynomial logarithm and exponential are inverse maps between this kernel and $w sl_2(R)$. Indeed $\det e^A=e^{\operatorname{tr}A}$ holds over the commutative ring, by the power-series identity or by differentiation in a scalar parameter; on a nilpotent ideal exponential and logarithm are inverse, so $\det(I+X)=1$ implies $\operatorname{tr}\log(I+X)=0$. The kernel is thus connected and parametrized by an affine space, and $SL_2(\mathbb C)$ is connected. Products of these local groups prove the assertion.

Fix a submultiplicative matrix norm on the finite-dimensional algebra. Solving
$$
V'(x)=(D+q(x)F)V(x),\quad V(0)=I                                      \tag{1}
$$
in this algebra is an ordinary finite-dimensional linear differential equation. Picard iteration commutes with passing from an entire function of $z$ to its class in $R$: equivalently, differentiate the actual ODE at each $z_j$ and compare the resulting triangular systems of derivatives. Determinant is one, by Liouville's identity for trace-zero coefficients. Thus the endpoints of (1) are precisely the Hill monodromy jets of interest.

For $t>0$ let $S_t$ be the set of endpoints of (1) for $q\in C_c^\infty((0,t);\mathbb C)$, and set $S_{<t}=\bigcup_{0<u<t}S_u$. Concatenating two controls gives the product of their endpoints in reverse chronological order. Each concatenation is smooth because both controls are zero on collars of their endpoints. Consequently
$$
S_tS_u\subset S_{t+u}.
$$
All algebraic product orderings below are interpreted through this reverse chronological concatenation, which imposes no restriction on a finite ordered product.

For fixed length, an integrable potential may be approximated in $L^1$ by smooth potentials supported in the interval. Endpoint convergence in $G$ follows from the integral equation: the state has norm bounded by a constant times
$\exp(\int \|D+qF\|)$, and the difference of two states is bounded by Gronwall in terms of the $L^1$ difference. In particular constant controls can be used in taking closures, without claiming they themselves are collar-zero.

Define the zero-time limit set
$$
S_0^*=\bigcap_{\eta>0}\overline{S_{<\eta}}\subset G.                    \tag{2}
$$
It is closed. It is a semigroup: if $g,h$ each have approximating endpoints of lengths tending to zero, their product is approximated by concatenations of summed lengths tending to zero. The sequential description follows by taking a decreasing sequence of metric tolerances and time bounds. It contains the identity by zero free controls with lengths tending to zero. We do not assume that it is a group. That is the content of the next step.

## 3. Arbitrarily short controls are dense in the whole group

### 3.1. Lower and upper constant shears

For $c\in\mathbb C$ and $\delta>0$ the constant potential $c/\delta$ over a length $\delta$ has endpoint
$$
\exp(\delta D+cF)\longrightarrow e^{cF}.
$$
Replacing each constant pulse by a sufficiently close smooth collar-zero control of the same length proves $e^{cF}\in S_0^*$, for every complex $c$.

We next obtain the upper shear despite the fixed upper-right entry in (1). For real $a>0$ define the finite-algebra square root
$$
\zeta_a=a(1+Z/a^2)^{1/2}
$$
by its convergent binomial series for sufficiently large $a$. This works without assuming $Z$ nilpotent: $R$ has finite dimension and $\|Z/a^2\|\to0$. The constant potential $-a^2$ over a length $\pi/(2a)$ has endpoint
$$
L_a=\begin{pmatrix}
\cos\theta_a&\sin\theta_a/\zeta_a\\
-\zeta_a\sin\theta_a&\cos\theta_a
\end{pmatrix},\qquad \theta_a=\frac{\pi\zeta_a}{2a}.
$$
This identity follows by squaring the constant generator; its square is $-\zeta_a^2 I$. Since
$\zeta_a=a(1+O(a^{-2}))$ and $\theta_a=\pi/2+O(a^{-2})$ in the finite-algebra norm, putting $b_a=\sin\theta_a/\zeta_a$ and $d_a=\cos\theta_a$ gives
$$
b_a=a^{-1}(1+O(a^{-2})),\qquad d_a=O(a^{-2}).
$$
Direct multiplication of determinant-one matrices yields
$$
a^2L_aFL_a^{-1}
=a^2\begin{pmatrix}b_ad_a&-b_a^2\\d_a^2&-b_ad_a\end{pmatrix}
\longrightarrow -E.                                                  \tag{3}
$$
Also $L_a^4\to I$: this is the same sine-cosine expression with $4\theta_a=2\pi+O(a^{-2})$, whose lower off-diagonal has size $O(a^{-1})$.

For each $a$ the product
$$
L_a e^{ca^2F} L_a^3=
\exp(ca^2 L_a F L_a^{-1}) L_a^4
\longrightarrow e^{-cE}                                               \tag{4}
$$
is approximable by a positive-time control of length at most $2\pi/a+1/a$. Indeed the four constant rotation segments have total length $2\pi/a$; the middle shear can be approximated, for this fixed $a$, by an arbitrarily short lower pulse from the preceding argument. Approximate every factor to sufficient accuracy for the product error to be less than $1/a$, and smooth the rotations with errors subject to the same bound. No uniform-in-$a$ control norm is needed. Equation (4) therefore proves $e^{cE}\in S_0^*$ for all $c$.

The constant subgroup $SL_2(\mathbb C)\subset G$ is generated by these upper and lower shears. For completeness, their Lie algebra contains $E,F,H$ over $\mathbb C$, and the subgroup generated by their one-parameter groups is the full connected constant group (one can alternatively use elementary row elimination). Hence every constant determinant-one matrix, including its inverse, is in $S_0^*$.

### 3.2. Isolating the spectral parameter in zero time

For $c\ne0$ and small real $\delta>0$, choose a complex square root $b^2=\delta/c$ and let $A_b=\operatorname{diag}(b,b^{-1})$. Then
$$
A_b e^{\delta D} A_b^{-1}
=\exp\left(\frac{\delta^2}{c}E-cZF\right)
\longrightarrow e^{-cZF}.                                            \tag{5}
$$
Both constant conjugating matrices are in $S_0^*$, even though their norms may diverge as $\delta\to0$. At each fixed $\delta$, approximate both by controls of lengths below $\delta^2$ with endpoint accuracy sufficient to make the product error below $\delta$. The middle interval is exactly the free control of length $\delta$. Hence the approximating total time tends to zero. Formula (5) establishes $e^{cZF}\in S_0^*$ for every complex $c$, including $c=0$.

The distinction between (5) and an inversion of the free drift is essential. We have produced the spectral-parameter term itself, with both signs and arbitrary complex coefficients, without requiring a negative elapsed time.

### 3.3. Lie generation

The closed semigroup $S_0^*$ contains the subgroup generated by the full one-parameter groups $e^{cE},e^{cF},e^{cZF}$, as inverses of generators are among the same generators. Let $K$ be the closure in $G$ of that subgroup. It is a closed Lie subgroup, contained in $S_0^*$. Its real Lie algebra contains the complex spans of $E,F,ZF$, including $i$ times each, and their brackets. In particular $[E,F]=H$, $[E,ZF]=ZH$, and $[ZH,E]=2ZE$. Inductively
$$
[ZH,Z^jF]=-2Z^{j+1}F,\qquad
[E,Z^{j+1}F]=Z^{j+1}H,\qquad
[Z^{j+1}H,E]=2Z^{j+1}E.
$$
All integer powers $Z^j$, together with the constant $1$, span $R$ over $\mathbb C$ by definition of the quotient polynomial algebra. Thus the real Lie algebra of $K$ is all of the real Lie algebra underlying $sl_2(R)$. By the closed subgroup theorem, $K$ contains an open neighborhood of the identity in $G$. Since $G$ is connected, $K=G$. We have proved
$$
S_0^*=G.                                                               \tag{6}
$$
In particular, for any arbitrarily small positive time bound, smooth collar-zero controls of length below that bound have endpoints dense in $G$.

This is an approximation statement so far, not exact control. We turn it into an exact result with a fixed total time.

## 4. Exact control at every prescribed positive time

### 4.1. A fixed-duration open reachable set of arbitrarily small duration

The complex span of the adjoint orbit $\{\operatorname{Ad}_g F:g\in G\}$ is all of $\mathfrak g$. Indeed that span is invariant under every adjoint action, hence is an ideal by differentiation. It contains $F$. For any $f\in R$, bracketing with $fE$ gives $fH$, and subsequent brackets with $E,F$ give $fE,fF$. Consequently choose $n=\dim_\mathbb C\mathfrak g$ elements $g_i\in G$ for which $\operatorname{Ad}_{g_i}F$ form a complex basis.

Let $\varphi_\delta\ge0$ be a smooth real bump supported in $(0,\delta)$ with integral one. Denote by $P_\delta(c)$ the length-$\delta$ endpoint for $q=c\varphi_\delta$. The endpoint depends holomorphically on $c\in\mathbb C$ by the uniformly convergent finite-interval Picard series on bounded parameter sets. At zero,
$$
P_\delta(0)=e^{\delta D},\qquad
T_\delta=\left.\frac{\partial P_\delta(c)}{\partial c}\right|_{c=0}
P_\delta(0)^{-1}
=\int_0^\delta\varphi_\delta(x)\operatorname{Ad}_{e^{(\delta-x)D}}F\,dx.
$$
In particular $T_\delta\to F$.

Given a desired total time $T>0$, choose $\delta<T/(4n)$ sufficiently small that the vectors $\operatorname{Ad}_{g_i}T_\delta$ still form a basis. Using (6), choose fixed smooth control endpoints $s_0,\dots,s_{n-1}$, each of length below $T/(4n)$, such that the successive left prefixes at $c_i=0$ in the product
$$
\Phi(c_1,\ldots,c_n)=s_0P_\delta(c_1)s_1P_\delta(c_2)
\cdots s_{n-1}P_\delta(c_n)                                             \tag{7}
$$
are sufficiently close to $g_1,\dots,g_n$. Explicitly choose $s_0$ near $g_1$, and if the current prefix is $p_i$, choose $s_i$ near $(p_i e^{\delta D})^{-1}g_{i+1}$ to make the next prefix near $g_{i+1}$. Density of $S_{<T/(4n)}$ justifies every selection.

The right-trivialized differential of (7) at zero in coordinate $c_i$ is $\operatorname{Ad}_{p_i}T_\delta$, since the suffix cancels. These form a complex basis by the choice of tolerances. Therefore the holomorphic inverse function theorem gives a nonempty open neighborhood $O\subset G$ of $\Phi(0)$ contained in the image of $\Phi$. The total length of every control in (7) is the *same* number $t_0$, with $0<t_0<T/2$, because the prefix controls are fixed and the pulse lengths are independent of their amplitudes. In particular
$$
O\subset S_{t_0}.                                                       \tag{8}
$$

### 4.2. Exact target and exact elapsed time

Fix $g\in G$ and any $o_0\in O$. By (6) choose a sequence $s_k\in S_{\ell_k}$ with $\ell_k\to0$ and
$$
s_k\longrightarrow e^{-(T-t_0)D}g\,o_0^{-1}.
$$
For all sufficiently large $k$, the padding time $r_k=T-t_0-\ell_k$ is positive, and
$$
o_k=s_k^{-1}e^{-r_kD}g\longrightarrow o_0.
$$
Thus for some finite $k$ we have $o_k\in O\subset S_{t_0}$. The product identity
$$
g=e^{r_kD}s_ko_k
$$
is exact. Realize it by the length-$t_0$ control for $o_k$, followed by the length-$\ell_k$ control for $s_k$, followed by the free zero control for time $r_k$. The total length is exactly $T$ and the concatenated potential is smooth and zero on endpoint collars. This proves Theorem 1.

Notice that $e^{-r_kD}$ occurs here only in an algebraic target calculation. The actual padding uses $e^{+r_kD}$ and positive time. The exact argument is not an assertion that every negative-time drift has itself been realized at a specified time.

## 5. Spectral multiplicities and basepoint invariance

For a potential of period $T$, write $M_x(z)$ for the monodromy based at $x$. The periodicity identity and fundamental solution composition give
$$
M_x(z)=U(x,z)M_0(z)U(x,z)^{-1}.
$$
The two boundary conditions associated with a sign $\varepsilon$ are $y(T)=\varepsilon y(0)$ and $y'(T)=\varepsilon y'(0)$. Their characteristic determinant is
$$
\det(M_0(z)-\varepsilon I)=2-\varepsilon\Delta(z).
$$
At a zero with $\Delta=2\varepsilon$, its order equals that of $\Delta^2-4$, because the other discriminant factor does not vanish. These orders equal algebraic multiplicity of the regular (anti)periodic boundary problem, as in the standard Hill spectral setup [1,2]. Geometric multiplicity is $\dim\ker(M_0-\varepsilon I)$. The immovable Dirichlet and Neumann multiplicities are
$$
p_i(z)=\min_{x\in[0,T]}\operatorname{ord}_z (M_x)_{12},
\qquad r_i(z)=\min_{x\in[0,T]}\operatorname{ord}_z (M_x)_{21}.
$$
The order of an identically zero entry may be regarded as infinite; the constructed finite minima below do not depend on this convention.

Proof of Corollary 2. At each $z_j$ use the local variable $w=z-z_j$ and prescribe jets through order $d_j$ independently, using the Chinese remainder isomorphism. For geometric multiplicity one prescribe
$$
g_j(w)=\varepsilon_j
\begin{pmatrix}1&1\\w^{d_j}&1+w^{d_j}\end{pmatrix}.
$$
Its determinant is exactly one, its trace is $\varepsilon_j(2+w^{d_j})$, and its constant coefficient is a nonscalar Jordan matrix with multiplier $\varepsilon_j$. It has geometric multiplicity one and precisely the desired algebraic order. The immovable minima are checked directly below.

For geometric multiplicity two, abbreviate $p=p_j$, $d=d_j$ and $\varepsilon=\varepsilon_j$, and prescribe
$$
g_j(w)=\varepsilon\exp(w^p E+w^{d-p}F)\pmod {w^{d+1}}.                \tag{9}
$$
The matrix exponent has trace zero and square $w^dI$. Hence the determinant is one and
$$
\operatorname{tr}g_j(w)=2\varepsilon+\varepsilon w^d+O(w^{d+1}).
$$
Its constant matrix is $\varepsilon I$. Its first nonzero term in $g_j-\varepsilon I$ is at order $p$ and equals $\varepsilon E$ for $d>2p$, or $\varepsilon(E+F)$ for $d=2p$. Theorem 1 realizes all these exact coefficients at once by one potential supported within $(0,T)$.

To check the immovable minima, put $N(x)=U(x,z_j)N(0)U(x,z_j)^{-1}$ for the leading order-$p$ coefficient. Since all lower coefficients of $M_0-\varepsilon I$ vanish, all lower coefficients of $M_x-\varepsilon I$ also vanish and its order-$p$ matrix is exactly $N(x)$. It is a nonzero traceless matrix at every $x$ and satisfies
$$
N'(x)=\left[\begin{pmatrix}0&1\\q(x)-z_j&0\end{pmatrix},N(x)\right].      \tag{10}
$$
Writing $N=\left(\begin{smallmatrix}a&b\\h&-a\end{smallmatrix}\right)$ and $Q=q-z_j$, we have $b'=-2a$, $h'=2Qa$, and $a'=h-Qb$. If $b$ were identically zero, then $a=0$ and $h=0$, a contradiction. If $h$ were identically zero, then $Qa=0$. On any nonempty open interval where $Q\ne0$, this forces $a=0$, and hence $Qb=0$, again a contradiction. Such an interval exists: if $q\equiv z_j$, the monodromy at $z_j$ would be the free unipotent matrix $\left(\begin{smallmatrix}1&T\\0&1\end{smallmatrix}\right)$, not $\varepsilon I$. Therefore both off-diagonal leading coefficients are nonzero at some basepoints. This proves $p_i=r_i=p$.

For geometric multiplicity one, a direct check of our particular target is as follows: $b(0)=\varepsilon$ at order zero of the traceless nilpotent part. If $Q\not\equiv0$, (10) shows that $h$ cannot vanish identically. If $Q\equiv0$, the free monodromy may have this geometric multiplicity and $r_i$ at $z_j$ can differ from zero. However our collar-zero potential with prescribed trace coefficient avoids that case unless $z_j=0$, and in the latter case the free trace begins with $-T^2 w$, opposite to the prescribed positive coefficient for $\varepsilon=1$. Thus $Q\not\equiv0$ for all selected targets; the direct check agrees with the classical conclusion. The two different signs at a given complex energy cannot be prescribed simultaneously, and the energies were assumed distinct.

This proves the simultaneous realization. The construction of (9) permits $d=2p$ and every positive excess $d-2p$, not only odd excess or the earlier special examples. It also permits arbitrarily large $p$ and $d$ and simultaneous mixed signs at arbitrary prescribed distinct energies.

## 6. Arbitrary exact nonexceptional Floquet degeneracies

**Corollary 3.** Fix any positive period $T$, any finite set of distinct energies $z_j$, any unit-circle multipliers $\mu_j\ne\pm1$, and any positive integers $k_j$. One smooth complex periodic potential of period $T$ realizes each $z_j$ as an eigenvalue in the Floquet boundary problem $(y(T),y'(T))=\mu_j(y(0),y'(0))$ of geometric multiplicity one and exact algebraic multiplicity $k_j$. In addition to these conditions, any finite collection of the periodic/antiperiodic patterns from Corollary 2 can be prescribed at distinct other energies.

Indeed in each local ring prescribe
$
g_j(w)=\begin{pmatrix}\mu_j&0\\0&\mu_j^{-1}\end{pmatrix}\exp(w^{k_j}H)\pmod {w^{k_j+1}}.
$
Then $\Delta(z_j+w)=\mu_j+\mu_j^{-1}+(\mu_j-\mu_j^{-1})w^{k_j}+O(w^{k_j+1})$ and the nonzero coefficient is exact because $\mu_j\ne\pm1$. The Floquet characteristic determinant is $1-\mu_j\Delta+\mu_j^2$, and the constant matrix has distinct eigenvalues. The determinant and kernel criteria therefore give the asserted multiplicities. This also gives a local spectrum crossing of the prescribed order, since the entire trace near such an energy has exactly the prescribed first nonzero Taylor term.

In December 2026 Borisov–Taimanov [5,6] developed analytic Jordan-chain conditions and explicit smooth complex potential families giving degeneracies of orders two and three, and particular examples of order four. Their [5] §2 Discussion after Theorem 4 explicitly leaves analysis of constructing higher orders for further work. The corollary realizes every integer order at every prescribed nonexceptional Floquet multiplier and energy (and any finite simultaneous collection) by a different method. No claim is made about obtaining all these orders in their special analytic family or about priority for known lower orders.

## 7. Trigonometric polynomial realization

**Corollary 4.** For the finite jets of Theorem 1 one can alternatively choose the potential to be a complex trigonometric polynomial of period $T$.

To prove this, shrink the inverse function neighborhood in (8) so that the differential of (7) is invertible throughout the parameter neighborhood mapping biholomorphically onto $O$. The exact padding construction then gives a fixed complex amplitude vector $c_*$ and a family of smooth periodic potentials $q_c$ on $[0,T]$ whose jet endpoint equals $g$ at $c_*$ and whose differential in the $n$ complex amplitudes is invertible there. The controls concatenated before and after the amplitude family are fixed, so the lengths of all component intervals are fixed. In particular $q_c=q^{(0)}+\sum_{i=1}^n c_i q^{(i)}$ for fixed smooth periodic functions, by the definition of the pulses.

Replace each fixed function $q^{(i)}$ by its symmetric Fourier partial sum of degree $m$ to obtain a trigonometric-polynomial family $q_{c,m}$. Smooth periodicity implies convergence uniformly on the period, hence in $L^1$, uniformly in $c$ ranging over each compact amplitude set. On such compact sets both coefficients and endpoint states have bounded norms; the integral-equation continuity estimate of §2 gives uniform convergence of endpoint functions. They are holomorphic in $c$ by finite-dimensional Picard iteration, so convergence of their first derivatives on a smaller polydisc follows from the Cauchy integral formula. Restrict to a coordinate chart of $G$ around $g$, and a small closed ball about $c_*$ mapped into the chart by the original and all sufficiently large truncated maps. Denote the coordinate maps (with $g$ corresponding to zero) by $f$ and $f_m$, and let $A=f'(c_*)$ be invertible. By reducing the ball radius and increasing $m$, one ensures $\|I-A^{-1} f_m'(c)\|\le1/2$ uniformly on the ball and $\|A^{-1} f_m(c_*)\|$ smaller than half the radius. Thus $c\mapsto c-A^{-1} f_m(c)$ maps the closed ball into itself and is a contraction (integrate its derivative on a segment). Its fixed point gives $f_m(c)=0$ exactly. The associated finite trigonometric polynomial realizes $g$ at the prescribed period. This alternative need not vanish on a seam collar. The two forms of the theorem are separate regularity options, not simultaneously imposed.

## 8. Scope, historical relation and verification

Weikard's 2015 AIM question [2] asks whether positive excess $d-p_i-r_i$ is possible at geometric multiplicity two. Chen and Lin [3] already exhibited complex periodic examples with $d=1+2p_i$ and $p_i\ge1$, hence the answer to that existence question is affirmative. Fu [4] and later elliptic-potential work also give explicit examples in special families. The present theorem does not claim first resolution of that existence question. For related inverse monodromy work, Burghelea–Saldanha–Tomei [7] treat real potentials at one energy through the topology of the lifted real monodromy map; Gordon–Pearson [8] characterize polynomial point-transfer matrices as shrinking-interval limits for real potentials; Mostafazadeh [9] describes exact single-mode inverse scattering via finite-range complex potentials. We do not claim priority for single-energy transfer realization, point-interaction limits, or lower-order Floquet degeneracies. The distinction is simultaneous full finite complex matrix jets, exact smooth control, and a prescribed positive period. Its conclusion is complete finite local interpolation of the entire monodromy matrix at arbitrarily many distinct energies, with an independently fixed physical period, and consequently realization of the full allowed numerical patterns.

There are several limits to this assertion. We prescribe finitely many jets only, not an entire function: high-energy asymptotics constrain actual Hill monodromy. We impose no norm or Fourier-degree bound. The collar-zero realization is smooth, and Corollary 4 gives an alternative real-analytic spatial realization without the collar constraint. In particular, the use of arbitrarily large smooth controls near arbitrarily short intervals is part of the mechanism. The result is not a fixed-norm controllability theorem, a real-potential theorem, or a constructive complexity bound. It does not assert that undesignated eigenvalues are absent.

The proof uses standard Lie group/ODE tools, but does not import a general controllability theorem. The core is the direct proof of the zero-time limit set (2) equaling the group (6), followed by the finite-dimensional holomorphic inverse function argument (7)–(8) and the exact positive-time padding identity. Every estimate is in a fixed finite-dimensional quotient ring and does not require passage to an infinite formal power series.

A targeted source scan found [3] as a direct antecedent of the original multiplicity existence problem. Queries for prescribed Hill monodromy jets, simultaneous spectral-parameter monodromy interpolation, and arbitrary complex periodic multiplicity realization did not identify an exact full theorem matching Theorem 1 in the inspected results. The fresh own repository tree at 694616f (87,273 paths) and WRS (14,045 records)/AIRR (5,227 records) metadata scans for Weikard and Hill monodromy/multiplicity aliases also returned no exact matching title. Direct actual Borisov–Taimanov Theorems 2–4 (published November 28, 2026) and the discussion after Theorem 4 were inspected independently; the higher-order question and the lower-order antecedents are credited. These are scoped search results, not a categorical claim that no earlier paper exists. Independent cold mathematical reconstructions checked the zero-time semigroup, rotation and singular diagonal limits, complex Lie generation, fixed-duration submersion, exact positive padding, basepoint multiplicity check, nonexceptional Floquet trace jet, and trigonometric-polynomial amplitude-family approximation/contraction. The independent algebra diagnostic `diagnostic.py` and `diagnostic.txt` verifies identities and 36 finite target pairs, not the whole analytical theorem.

## References

[1] F. Gesztesy and R. Weikard, Picard potentials and Hill's equation on a torus, Acta Mathematica 176 (1996), 73–107.

[2] R. Weikard, Open problem for complex-valued periodic potentials, AIM 2015. [Original one-page problem](https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-27/2015-27_AIM_Weikard.pdf).

[3] Z. Chen and C.-S. Lin, On algebraic multiplicity of (anti)periodic eigenvalues of Hill's equations, Proceedings of the American Mathematical Society 146 (2018), 3039–3047. [DOI 10.1090/proc/14003](https://doi.org/10.1090/proc/14003).

[4] E. Fu, Deformation of the spectrum for Darboux–Treibich–Verdier potential along Re τ = 1/2, [author manuscript](https://bimsa.net/doc/publication/1548.pdf), especially the algebraic multiplicity examples.

[5] D. I. Borisov and I. A. Taimanov, Nonclassical thresholds in the essential spectrum of a one-dimensional periodic Schrödinger operator, Journal of Inverse and Ill-posed Problems (2026), [DOI 10.1515/jiip-2026-0194](https://doi.org/10.1515/jiip-2026-0194). Actual Theorems 2–4 and discussion after Theorem 4 explicitly give low-order examples and defer higher-order construction.

[6] D. I. Borisov and I. A. Taimanov, On thresholds in the essential spectrum of one-dimensional Schrödinger operator with periodic complex-valued potential, Russian Journal of Mathematical Physics 33 (2026), 675–692, [DOI 10.1134/S1061920826040035](https://doi.org/10.1134/S1061920826040035).

[7] D. Burghelea, N. C. Saldanha and C. Tomei, The topology of the monodromy map of the second order ODE, [arXiv:math/0507120](https://arxiv.org/abs/math/0507120).

[8] N. A. Gordon and D. B. Pearson, Point transfer matrices for the Schrödinger equation: the algebraic theory, Proceedings of the Royal Society of Edinburgh A, [publisher abstract](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/abs/point-transfer-matrices-for-the-schrodinger-equation-the-algebraic-theory/CF61C125EA3940143D7B10DC1889F1CD), 2011 online edition.

[9] A. Mostafazadeh, Transfer matrix in scattering theory: a survey of basic properties and recent developments, [arXiv:2009.10507](https://arxiv.org/abs/2009.10507), and Transfer matrices as nonunitary S matrices, multimode unidirectional invisibility, and perturbative inverse scattering, [arXiv:1311.1619](https://arxiv.org/abs/1311.1619).

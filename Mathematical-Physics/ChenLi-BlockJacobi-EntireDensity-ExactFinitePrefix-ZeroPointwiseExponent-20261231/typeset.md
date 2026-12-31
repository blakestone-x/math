# Entire spectral densities, exact finite Jacobi prefixes, and zero pointwise lower transport exponents

**Combined manuscript.** An arbitrary finite positive-hopping block Jacobi prefix is compatible with pure absolutely continuous interval spectrum and zero unaveraged lower transport exponents at every positive order. This remains true even when every boundary spectral-density entry on the interval extends to an entire function. Part I establishes the exact finite-moment and prefix recovery mechanism; Part II supplies the polynomial-phase encoding and polynomial-background moment recovery that attain the stronger entire-density conclusion, and also gives the entire-density counterexamples at arbitrary complex multiplicity below block width and real width two above multiplicity. The two separately audited mathematical texts are retained as `prefix-proof.md` and `entire-proof.md`. The scalar Chen--Li theorem and classical block realization are antecedents, not challenged here.

## Part I. Exact finite-prefix interpolation for purely absolutely continuous block Jacobi operators with subpolynomial pointwise returns

**Abstract.** Rank-deficient block spectral densities can encode late dynamical phases into low-degree polynomial spaces, yielding pure absolutely continuous spectrum with zero unaveraged lower transport exponents. We show this obstruction survives arbitrary finite coefficient prescriptions. Every finite prefix of any bounded complex block Jacobi matrix of width at least two, or real block matrix of width at least three, with positive-definite hopping blocks, extends *exactly* to a bounded pure absolutely continuous multiplicity-one operator with zero pointwise lower transport exponent at every positive order, for the first boundary vector. The norm bound and full interval spectrum may be prescribed simultaneously, provided the target operator has no larger norm. The proof uses the interior of the finite matrix moment cone, exact smooth rank-one moment matching, and an implicit-function correction that preserves the prescribed moments while installing the phase encoding. Thus no finite coefficient prefix can force the scalar pointwise-ballistic conclusion in these general block classes.

### 1. The theorem and its relation to the preceding construction

Take the half-line block convention of the companion *Purely absolutely continuous block Jacobi operators with zero pointwise lower transport exponents*. All hopping blocks $A_n$ are positive definite and invertible, so this is the positive polar gauge. For an operator with arbitrary invertible hopping one may first choose this gauge as in the companion. Real means all block entries are real, with symmetric diagonal and positive-definite symmetric hopping blocks.

**Theorem.** Let $H_*$ be any bounded half-line block Jacobi matrix of width $m\ge2$ over $\mathbb C$, or width $m\ge3$ over $\mathbb R$, with positive-definite hopping blocks. Fix an integer $N\ge0$, and any $L>0$ with $\|H_*\|\le L$. There exists a half-line block Jacobi matrix $H$ of the same width and real/complex class such that:
1. $A_n(H)=A_n(H_*)$ and $B_n(H)=B_n(H_*)$ exactly for all $0\le n\le N$.
2. All hopping blocks of $H$ are positive definite and invertible, $\|H\|=L$, and $H$ has purely absolutely continuous spectrum equal to $[-L,L]$, of multiplicity one.
3. Its boundary matrix spectral measure has a smooth rank-one density on the interior interval.
4. For the first standard vector $\psi$ in block zero, there are $t_j\to\infty$ and integers $d_j=t_j^{o(1)}$ with
$$\sum_{n>d_j}\|(e^{-it_jH}\psi)_n\|^2\le t_j^{-2j}.$$
In particular $\beta^-_\psi(p)=0$ and $\beta^+_\psi(p)=1$ for every $p>0$, and $T^{-1}\int_0^T M_p(t)dt\asymp T^p$.

In the real case a subsequence of the construction's stage indices is relabeled to obtain the displayed estimate. No uniform boundedness of inverse hopping blocks is asserted. The theorem implies product-topology density of this counterexample class within bounded positive-gauge block Jacobi matrices at the chosen norm bound, in the stronger sense of exact prefix equality rather than approximation. It does not claim operator-norm density, or an extension with all prescribed identity hopping blocks on an infinite line.

The previously frozen companion proves existence without finite coefficient constraints and the positive pointwise escape theorem under full ac spectral multiplicity. Its phase encoding and block realization remain antecedents. Here we establish the new exact interpolation of finite data, using a moment-preserving encoding.

### 2. Interior of the finite matrix moment cone

Let $K=2N+2$, and $\mathcal X$ be the finite-dimensional real vector space of tuples of $K+1$ Hermitian $m\times m$ matrices in the complex case, or real symmetric matrices in the real case. Use its standard trace inner product. For $E\in[-L,L]$ and a unit row vector $v$ over the chosen field let
$$z(E,v)=(E^k v^*v)_{k=0}^K\in\mathcal X.$$
The cone $\mathcal C$ generated by these atoms is closed and full-dimensional. In fact the atom set is compact, its convex hull is compact, and all atoms have trace one in their zeroth coordinate. A convergent sequence of conical combinations has bounded sum of coefficients by the zeroth trace, proving closedness. If a real linear functional vanishes on all atoms, it is represented by a Hermitian (or real symmetric) matrix polynomial $P(E)=\sum_{k=0}^K E^kP_k$ with $vP(E)v^*=0$ for every $E,v$. This forces each polynomial coefficient to vanish, proving full span and hence full dimensionality. The dual cone is precisely the set of such polynomials with $P(E)\succeq0$ for all $E\in[-L,L]$.

Write $E_0:\mathbb F^m\to\ell^2(\mathbb N_0;\mathbb F^m)$ for the boundary-block inclusion, where $\mathbb F=\mathbb R$ or $\mathbb C$, and let the target moments be
$$\mathcal M_k=E_0^*H_*^k E_0,\qquad 0\le k\le K.$$
Its boundary matrix spectral measure $\boldsymbol\mu_*$ is supported in $[-L,L]$ and yields the indicated moments. The moment tuple belongs to $\mathcal C$: equivalently it pairs nonnegatively with each dual polynomial by integrating the trace against the positive measure, and the cone is closed. More importantly,
$$\mathcal M\in\operatorname{int}\mathcal C. \tag{1}$$
To prove this, let a nonzero dual polynomial $P$ have zero pairing with $\mathcal M$. On the compact interval, $P(E)^2\preceq C P(E)$ for $C=\sup_E\|P(E)\|$, so positivity gives
$$0\le\int\operatorname{Tr}(P(E)^2d\boldsymbol\mu_*(E))\le C\int\operatorname{Tr}(P(E)d\boldsymbol\mu_*(E))=0.$$
But the first integral is the sum over columns $P(E)e_i$ of their squared norms in the boundary matrix-measure Hilbert space. Each nonzero polynomial column must have strictly positive norm there. Indeed, invertibility of all the hopping blocks of $H_*$ shows that vector polynomials of degree at most $d$ applied to the boundary span exactly the first $d+1$ blocks, with dimension $m(d+1)$; hence no nonzero vector polynomial is annihilated. This contradicts $P$ being nonzero. Thus the pairing is strictly positive on every nonzero dual element. For a closed full-dimensional convex cone in finite dimension this is equivalent to being interior, by the supporting-hyperplane separation theorem. This proves (1) even when $\|H_*\|=L$.

### 3. Exact smooth rank-one realization with a positive first generator

Let $D=\dim_{\mathbb R}\mathcal X$. There exist $D$ linearly independent atoms $z(E_i,v_i)$ with distinct energies in $(-L,L)$ and with the first coordinate of each $v_i$ real and strictly positive. In fact a unit vector with nonzero first coordinate may be multiplied by a unit phase (or sign in the real case) without changing $v^*v$, to make it positive. These vectors are dense in the unit sphere up to that harmless phase. Atoms with interior energies outside any finite list and with this coordinate property still span $\mathcal X$: the same annihilator argument from Section 2 applies by continuity. Select a basis of atoms inductively with distinct energies.

By (1), for all sufficiently small $\alpha>0$,
$$\mathcal M-\alpha\sum_{i=1}^D z(E_i,v_i)\in\mathcal C.$$
By the definition of the closed cone (or finite-dimensional Carathéodory), express this residual exactly as a finite positive combination of rank-one atoms; discard any zero weights. Perturb their energies and unit vectors by arbitrarily small amounts to have all energies interior and distinct from each other and from the first $D$, and all first coordinates positive real after phase choices. All moment changes are arbitrarily small. Denote the resulting list of vectors/energies by $(v_i,E_i)$, $1\le i\le J$, with the first $D$ unchanged and with weights $c_i^{\rm init}$ equal to $\alpha$ there and the fixed residual weights beyond $D$.

Choose nonnegative smooth real bump functions $\phi_i$ of disjoint compact supports in $(-L,L)$, close to $E_i$, normalized by $\int\phi_i(E)^2dE=1$. Set
$$\widetilde z_i=\left(\int_{-L}^L E^k\phi_i(E)^2v_i^*v_i\,dE\right)_{k=0}^K.$$
By making the supports sufficiently small, these are arbitrarily close to $z(E_i,v_i)$. In particular the first $D$ remain a basis. The tuple $\sum_i c_i^{\rm init}\widetilde z_i$ is arbitrarily close to $\mathcal M$, and an exact linear adjustment of just the first $D$ weights makes it equal to $\mathcal M$. Indeed solve in the basis $\widetilde z_i$ for the residual; the inverse of this basis map is uniformly bounded for sufficiently small perturbations of the fixed basis. The corrections may be made smaller than $\alpha/2$, preserving positivity of all weights. Call the adjusted positive first weights $c^0=(c_1^0,\ldots,c_D^0)$, and keep the remaining weights fixed.

Using variables $c$ near $c^0$ in the positive orthant, define a row-valued smooth function
$$h(c,0;E)=\sum_{i=1}^J\sqrt{c_i}\phi_i(E)v_i,$$
where as above $i>D$ have fixed weights. Disjoint supports make the moment map
$$\mathcal F(c,0)=\left(\int_{-L}^L E^k h(c,0;E)^*h(c,0;E)dE\right)_{k=0}^K$$
exactly linear in the variable weights, with invertible derivative $\partial_c\mathcal F(c^0,0)$ given by the first $D$ atoms $\widetilde z_i$.

Add a nonnegative constant $\tau$ to the first coordinate, writing
$$h(c,\tau;E)=h(c,0;E)+\tau(1,0,\ldots,0).$$
The moment map is smooth in $(c,\tau)$ for positive $c$. At $(c^0,0)$ it equals the target, with invertible $c$-derivative. The real finite-dimensional implicit function theorem thus gives exact matching $\mathcal F(c(\tau),\tau)=\mathcal M$ for small $\tau$. Choose one sufficiently small $\tau>0$; all adjusted weights remain strictly positive, and the derivative remains invertible by continuity. Write $\bar c$ for this solution and hold $\tau$ fixed henceforth. Because each bump is nonnegative and each first coordinate $v_{i,1}$ is positive real, we now have
$$h_1(c,\tau;E)\ge\tau>0\quad(E\in[-L,L])$$
for all nearby positive $c$. This supplies a strictly positive smooth scalar reference density on the whole interval, not just on the separated moment bumps.

### 4. Moment-preserving addition of arbitrary small phase functions

Let $\mathcal Y=C([-L,L];\mathbb F^{m-1})$ with the uniform norm, regarded as a real Banach space even in the complex case. For $f=(f_1,\ldots,f_{m-1})\in\mathcal Y$ define the perturbed generators by
$$\widehat h_1(c,f;E)=h_1(c,\tau;E),\qquad
\widehat h_i(c,f;E)=h_i(c,\tau;E)+h_1(c,\tau;E)f_{i-1}(E),\quad 2\le i\le m.$$
The perturbed moment map
$$\widehat{\mathcal F}(c,f)=\left(\int_{-L}^L E^k\widehat h(c,f;E)^*\widehat h(c,f;E)dE\right)_{k=0}^K$$
is continuously Fréchet differentiable as a map from a positive open weight neighborhood times $\mathcal Y$ into the real vector space $\mathcal X$: it is a quadratic expression of continuous functions with smooth finite-dimensional square-root coefficients, integrated over a compact interval. At $(\bar c,0)$ the value is exactly $\mathcal M$ and the partial derivative in the $D$ real weight variables is the invertible matrix just obtained in Section 3. The Banach implicit function theorem therefore gives a continuous map $c=c(f)$ for all sufficiently small $\|f\|_\infty$, such that
$$\widehat{\mathcal F}(c(f),f)=\mathcal M. \tag{2}$$
All weights stay positive. Shrink the permitted ball of $f$ so all $c(f)$ lie in a fixed compact neighborhood $U$ of $\bar c$ within the positive orthant. This construction imposes no differentiability limitation on the small phase perturbations; in particular they may be the smooth lacunary functions constructed next.

For any $c\in U$ write
$$b_i(c,E)=h_i(c,\tau;E)/h_1(c,\tau;E),\qquad i\ge2.$$
These are smooth on $[-L,L]$, with uniform bounds on every finite derivative order as $c$ varies in $U$, by smoothness of fixed bumps and the uniform positive denominator. In particular, for each integer $s\ge2$ there is a constant $C_s$ such that each $b_i(c,\cdot)$ has a polynomial approximant of degree at most $d$ with uniform error at most $C_s d^{1-s}$, uniformly over $c\in U$. To see this without a quantitative approximation theorem, expand the even smooth $2\pi$-periodic function $\theta\mapsto b_i(c,L\cos\theta)$ in its cosine Fourier series. Integrating by parts $s$ times bounds the $k$th Fourier coefficient by $C'_s k^{-s}$ uniformly over $c$. The first $d$ terms give a polynomial of degree at most $d$ in $E/L$ via the Chebyshev polynomials; the sum of the coefficient tail proves the assertion. In the real case the approximants are real.

### 5. Phase encoding with the exact moment correction

In the complex case choose an assignment $i(j)\in\{1,\ldots,m-1\}$ visiting each index infinitely often. As in the companion, choose large increasing times $t_j$ and set
$$\epsilon_j=\delta_j=t_j^{-j},\qquad
f_i(E)=\sum_{j:i(j)=i}\epsilon_j e^{-it_jE}.$$
In the real case designate indices 1 and 2 as a pair; at infinitely many stages assign the pair and put the corresponding terms $\epsilon_j\cos(t_jE)$, $\epsilon_j\sin(t_jE)$ into $f_1,f_2$; assign each of the remaining indices individually at infinitely many stages, with term $\epsilon_j\cos(t_jE)$ in its coordinate. Such an assignment exists since $m\ge3$. Impose $t_j\ge2^j$ and the same tail constraints as in the companion,
$$\epsilon_{j+1}\le\epsilon_j\delta_j/16,\qquad\epsilon_{j+1}\le\epsilon_j/2.$$
These ensure arbitrarily small uniform norm of $f$ by choosing $t_1$ sufficiently large so that (2) applies; they also ensure that the functions are smooth, since the series of each derivative is uniformly summable. Unlike the unrestricted construction, we must approximate the smooth base ratios $b_i(c,E)$ as well as the previous phase terms.

Set $d_j=\lfloor t_j^{1/j}\rfloor$ (positive). At stage $j$, all earlier frequencies and coefficients are fixed. Choose $t_j$ sufficiently large that:
- the constraints with stage $j-1$ hold, and $d_j$ exceeds $2eL t_{j-1}$ when $j>1$;
- Taylor truncation at degree $d_j$ approximates every earlier exponential (hence its real and imaginary parts) on $[-L,L]$ with total weighted error at most $\epsilon_j\delta_j/16$, using the factorial tail bound $2\,2^{-d_j}$ for frequencies bounded by $t_{j-1}$ as in the companion;
- every base ratio $b_i(c,E)$ is approximated by a polynomial of degree at most $d_j$ with error at most $\epsilon_j\delta_j/16$ uniformly in $c\in U$.

The last requirement follows from Section 4 with a fixed integer $s$ at this stage satisfying $(s-1)/j>2j$. Indeed $d_j^{1-s}=O(t_j^{-(s-1)/j})=o(t_j^{-2j})$. The previous-exponential requirement follows from $2^{-d_j}=o(t_j^{-2j})$ for fixed $j$, so all requirements can be achieved by enlarging $t_j$. The sum of the as yet unchosen later coefficients will be at most $2\epsilon_{j+1}\le\epsilon_j\delta_j/8$, independently of their signs. This completes the inductive selection.

Use the actual parameter $c=c(f)$ supplied by (2), and write
$$g_1(E)=1,\qquad g_i(E)=b_i(c(f),E)+f_{i-1}(E),\quad2\le i\le m.$$
For every stage $j$ there are polynomial approximants $Q_{i,j}$ of degree at most $d_j$ to the sum of the base and earlier terms, such that
$$\|g_i-Q_{i,j}-\text{the designated term at stage }j\|_\infty\le\epsilon_j\delta_j/4, \tag{3}$$
with zero designated term in coordinates not assigned at that stage. The sum of the three error allowances above is exactly at most $\epsilon_j\delta_j/4$. In the real pair stages this yields
$$\left\|\epsilon_j^{-1}\{(g_2-Q_{2,j})-i(g_3-Q_{3,j})\}-e^{-it_jE}\right\|_\infty\le\delta_j.$$
In the complex case the single designated coordinate gives the same approximation by its residual divided by $\epsilon_j$ at each stage.

The family $g_1,\ldots,g_m$ has no nonzero polynomial relation. Suppose one exists. Its continuous functions imply the relation holds throughout the interval if it holds almost everywhere. Choose a designated individual coordinate with nonzero relation coefficient and take stages assigned to it; or, if the only nonzero coefficients beyond the first are in the real pair, take the pair stages. Substitute (3) and divide by $\epsilon_j$. A polynomial of degree $d_j+O(1)=o(t_j)$ would approximate a nonzero fixed polynomial times $e^{-it_jE}$ in the complex case, a nonzero fixed polynomial times $\cos(t_jE)$ for a real individual coordinate, or $P_c(E)\cos(t_jE)+P_s(E)\sin(t_jE)$ with at least one nonzero polynomial in the real pair case. The alternating-grid zero-count argument in Section 2 of the companion applies verbatim on a nondegenerate subinterval of $(-L,L)$, contradicting the degree bound. If all coefficients except that of $g_1$ vanish, the latter must vanish as well. Thus polynomial independence holds.

### 6. Block realization and exact finite-prefix recovery

Take the scalar Hilbert space
$$\mathcal H=L^2([-L,L],\rho),\qquad d\rho(E)=h_1(c(f),\tau;E)^2dE.$$
This scalar density is strictly positive, smooth, bounded, and bounded away from zero on the interval. Moreover it has mass one by the $(1,1)$ entry of (2) at order zero. The spectral generators $g_i$ just defined are orthonormal because (2) gives original zeroth moment $I_m$, and their higher Gram moments through order $K$ are exactly $\mathcal M_k$ because $\widehat h_i=h_1g_i$. Build the increasing vector-polynomial spans $\mathcal V_n=\operatorname{span}\{E^kg_i:0\le k\le n,1\le i\le m\}$. Polynomial independence gives their exact dimensions $m(n+1)$, and their union is dense because $g_1=1$. Multiplication by $E$ gives the same block-tridiagonal realization with invertible hopping as in the companion. Choose the first block basis *exactly* $(g_1,\ldots,g_m)$ (already orthonormal), then the positive polar gauge for every successive block. In the real case use real bases. The operator thus realized has norm $L$ and pure ac spectrum $[-L,L]$ of multiplicity one; boundary measure density $\widehat h^*\widehat h$ has rank one and is smooth throughout the interior.

To verify exactly the claimed coefficient interpolation, recall the block Lanczos recursion in the positive polar gauge. Write $U_n$ for the isometry from $\mathbb F^m$ into the $n$th orthonormal block (in either original spectral representation or original physical space). Starting with $U_0$ the specified boundary generators, put
$$B_n=U_n^*HU_n,\qquad R_n=HU_n-U_nB_n-U_{n-1}A_{n-1}^*$$
(the third term is absent at $n=0$). In the positive polar gauge $R_n=U_{n+1}A_n$, so
$$A_n=(R_n^*R_n)^{1/2},\qquad U_{n+1}=R_nA_n^{-1}.$$
The positive square root exists and is invertible by block span growth. These identities prove inductively that each $U_n$ is a vector-polynomial combination of the boundary generators of degree at most $n$, with coefficients determined by earlier Gram moments, and that $B_n$ and $A_n$ use only Gram moments through degree $2n+1$ and $2n+2$ respectively. More explicitly, in the inductive step all products $U_n^*HU_n$ require moments of degree at most $2n+1$; the norm Gram matrix of $R_n$, a polynomial combination of degree at most $n+1$, uses moments through $2n+2$. In the original target, the same recursion with the same initial block identifications recovers its given positive-definite $A_n$, by uniqueness of the positive square root, and the original $B_n$. Equality of all moments through $K=2N+2$ therefore gives exact equality of every $A_n,B_n$ for $n\le N$, not just closeness or agreement up to an unspecified unitary. This proves part 1.

### 7. Transport consequences

The first initial boundary vector is $g_1=1$. At complex stages (3) gives a vector in $\mathcal V_{d_j}$ within uniform error $\delta_j$ of $e^{-it_jE}$; at real pair stages the same holds by the displayed complex combination. Since $\rho$ has mass one, this is also the Hilbert norm error. Thus the exterior block mass is at most $\delta_j^2=t_j^{-2j}$. In the real case relabel the increasing subsequence of pair stages; their original index is at least the new index, preserving the asserted bound and $d_j=t_j^{o(1)}$.

The moment estimate (8) of the companion now uses the norm $L$ of multiplication by $E$: the Taylor spatial tail bound holds for $n\ge\lceil2eL|t|\rceil$ and is again at most $2\,2^{-n}$ in norm. The same moment split proves the lower exponent zero for every $p>0$ and a ballistic upper moment bound. The averaged lower bound also follows exactly as in the companion, with an innocuous density factor: if $w(E)=d\rho/dE$ is bounded and $\varphi$ is any normalized spatial basis vector viewed in $\mathcal H$, Plancherel gives
$$\int_{\mathbb R}|\langle\varphi,e^{-itE}\rangle_{L^2(\rho)}|^2dt
=2\pi\int_{-L}^L |\varphi(E)|^2w(E)^2 dE\le 2\pi\|w\|_\infty.$$
Summing over the first $n+1$ blocks and choosing $n$ a sufficiently small fixed multiple of the observation length gives uniformly positive time-averaged exterior mass. This proves the averaged lower bound and, by applying it on $[T/2,T]$, upper transport exponent one. All claimed properties are now established.

### 8. Scope and antecedents

This is a finite-prefix interpolation strengthening of the preceding block Jacobi rank-deficiency construction. The scalar pointwise ballistic theorem of C. Chen and Y. Li, arXiv:2612.48159v1 (2026), https://arxiv.org/html/2612.48159v1, remains valid. Classical truncated matrix moment cones, finite atomic representation (Carathéodory), matrix Favard/block-Lanczos realization, Fourier polynomial approximation, and the implicit function theorem are used as standard tools, not claimed as new. The exact finite-data constraint is combined here with the low-degree dynamical phase encoding to show that every finite positive-hopping prefix admits a nonballistic pure ac multiplicity-one extension. No statement about indefinite or uniformly invertible hopping beyond the finite prefix, ergodic or periodic operators, fixed identity hopping on the entire strip, operator-norm approximation, or scalar failure is made.

A concrete consequence is that matching any finite number of the coefficients of a ballistic constant-coefficient block operator does not distinguish it from an extension with pure ac spectrum and zero pointwise lower transport exponents. This is a mathematical indistinguishability statement about finite initial coefficient lists; it is not a statement about experimental observability or finite-time measurements.

## Part II. Entire matrix spectral densities with zero pointwise lower transport exponents, including exact finite-prefix constraints

**Abstract.** We give a stronger phase-encoding construction for the rank-deficient block Jacobi phenomenon. Encoding polynomial approximants to each rapidly oscillating phase, rather than the phase itself, makes all earlier encoding terms exactly polynomial. This permits entire energy-dependent spectral densities and simultaneously a zero lower transport exponent for every positive moment order. By combining this mechanism with an exact moment-preserving polynomial-background construction, the entire-density conclusion persists under arbitrary finite positive-gauge block Jacobi coefficient prescriptions. The spectral density is entire on its interval before extension by zero outside the spectrum; no analyticity of the compact-support cutoff or lattice-site dependence is claimed.

### 1. Precise statements

The terms block Jacobi matrix, positive polar gauge, position moments $M_p(t)$ and transport exponents have the meanings of the two companion manuscripts *Purely absolutely continuous block Jacobi operators with zero pointwise lower transport exponents* and *Exact finite-prefix interpolation for purely absolutely continuous block Jacobi operators with subpolynomial pointwise returns*.

**Theorem A.** For every $1\le r<m$ the first companion's complex width-$m$, multiplicity-$r$ counterexample can be chosen with all boundary spectral-density entries on $[-1,1]$ the restrictions of entire functions of energy. The same holds for real width $r+2$ and multiplicity $r$. In each case the hopping blocks are positive definite and invertible, the spectrum is purely absolutely continuous equal to $[-1,1]$, and the first boundary vector satisfies $\beta^-_\psi(p)=0$, $\beta^+_\psi(p)=1$ and $T^{-1}\int_0^T M_p(t)dt\asymp T^p$ for all $p>0$.

**Theorem B.** In the exact finite-prefix theorem of the second companion (any bounded complex $m\ge2$ or real $m\ge3$ target $H_*$, any $N\ge0$ and $L\ge\|H_*\|>0$, or any positive $L$ with $\|H_*\|\le L$), the extending rank-one matrix spectral density on $[-L,L]$ can also be chosen as restrictions of entire functions. All original conclusions, including exact equality of the coefficients through $N$, norm $L$, pure absolutely continuous multiplicity one, and zero lower exponents at every positive moment, remain true.

These assertions strengthen the separately proved Gevrey and entire-density sublinear-recurrence bounds: they give zero lower exponent even in the entire case. They do not assert uniform inverse hopping, a standard strip operator with identical identity hopping at all sites, or analyticity across the compact-spectrum endpoints.

### 2. Entire polynomial-phase encoding

We use energy interval $[-L,L]$ with any fixed $L>0$. Fix any finite number of auxiliary complex generators, or a pair of real generators possibly with additional real auxiliaries. In the complex case choose an assignment visiting each auxiliary index infinitely often. In the real case assign the pair together at infinitely many stages and each other index individually at infinitely many stages.

Choose increasing integer times $t_j>e^e$ recursively. Put
$$\epsilon_j=\exp[-t_j\log\log t_j],\qquad\delta_j=t_j^{-j}.$$
For each $j$ let $P_j(E)$ be the Taylor polynomial of $e^{-it_jE}$ of integer degree
$$K_j=\left\lceil\max\{2eLt_j,\log_2(32/\delta_j)\}\right\rceil.$$
Then the usual factorial bound for the Taylor tail gives
$$\|P_j-e^{-it_jE}\|_{\infty,[-L,L]}\le2\,2^{-K_j}\le\delta_j/16. \tag{1}$$
Here $K_j+1\ge2e L t_j$ and the omitted term ratio is at most $1/(2e)$, so for $|E|\le L$ the first tail term is at most $2^{-(K_j+1)}$ by $k!\ge(k/e)^k$. Bound (1) follows with slack. For every complex disk $|z|\le R$, directly from the finite Taylor sum,
$$|P_j(z)|\le e^{Rt_j}. \tag{2}$$
In the real construction take the real-coefficient polynomials $P_j^c=(P_j+P_j^\sharp)/2$ and $P_j^s=(P_j^\sharp-P_j)/(2i)$, where $P_j^\sharp(z)=\overline{P_j(\bar z)}$. They approximate cosine and sine respectively on the real interval with the same error (1); they obey (2), and $P_j^c-iP_j^s=P_j$ identically.

For a fixed finite background polynomial degree bound $D_0$ (zero in Theorem A), set
$$d_j=\max\{1,D_0,K_1,\ldots,K_{j-1}\}.$$
Notice $d_j$ is fixed before choosing $t_j$. Choose $t_j$ large enough that
$$t_j\ge2^j,\quad d_j\le t_j^{1/j},\quad
\epsilon_j\le\epsilon_{j-1}\delta_{j-1}/64,\quad
\epsilon_j\le\epsilon_{j-1}/2$$
where the last two conditions are omitted at the first stage. These requirements are compatible by arbitrarily enlarging $t_j$. At complex stages add $\epsilon_jP_j$ to the designated auxiliary function; at real pair stages add $\epsilon_jP_j^c$ and $\epsilon_jP_j^s$ to the two respective functions, and at other real stages add $\epsilon_jP_j^c$ to the designated individual function. Thus each auxiliary $f_i$ is an infinite locally uniformly convergent series of polynomials: on each fixed disk, (2) and $\log\log t_j\to\infty$ bound the summands eventually by $e^{-t_j}$. Every $f_i$ is entire. On the real interval, (1) gives $\|P_j\|_\infty\le2$ and the same bound for the cosine and sine polynomials. Hence the total uniform norm of each auxiliary is at most $4\epsilon_1$, arbitrarily small by choice of the first time. The tail beyond stage $j$ has norm at most $4\epsilon_{j+1}\le\epsilon_j\delta_j/16$.

Let $b_i$ be any background polynomial of degree at most $D_0$, and define $g_i=b_i+f_i$. At each stage $j$ let $Q_{i,j}$ denote the background plus all terms assigned to this coordinate *strictly before stage* $j$. This is an exact polynomial of degree at most $d_j$, regardless of the smallness of $\epsilon_j$. From (1) and the tail control,
$$\|g_i-Q_{i,j}-\epsilon_j\times(\text{designated exact phase at stage }j)\|_\infty\le\epsilon_j\delta_j/8, \tag{3}$$
where the phase is $e^{-it_jE}$, the cosine or sine as designated, or zero in a nonassigned coordinate. At complex stages in the designated coordinate, the residual divided by $\epsilon_j$ approximates $e^{-it_jE}$ with error at most $\delta_j$. At real pair stages use the two residuals combined with coefficients $1,-i$, yielding the same error. Also $d_j\le t_j^{1/j}$.

This is the key distinction from directly encoding exact exponential phases as infinite series: previous terms here are finite polynomials and hence need no approximation at the tiny scale of a future coefficient. The choice of $\epsilon_j$ can be extremely small to ensure entire convergence without affecting the low degree of the previous-term subtraction.

The family $1,g_1,\ldots$ is polynomially independent. For a hypothetical nontrivial relation, select a nonzero auxiliary coefficient and a subsequence assigned to it, or a nonzero coefficient in the real pair and the pair subsequence. Use (3), subtract the earlier polynomials, and divide by $\epsilon_j$. A polynomial of degree at most $d_j+D_1=o(t_j)$ (for fixed relation degree bound $D_1$) would approximate a fixed nonzero polynomial times $e^{-it_jE}$, or a cosine, or a fixed nonzero combination of cosine and sine with polynomial coefficients. The errors tend uniformly to zero. On a nondegenerate interior interval select a constant phase so the real part of the coefficient (a fixed combination at a suitable angle in the pair case) is bounded below by a positive number. Consecutive points of the grid $(\vartheta+k\pi)/t_j$ make the real part of the approximating polynomial strictly alternate signs. There are order $t_j$ such grid points, contradicting its degree $o(t_j)$ by the real zero count. This is exactly the independence mechanism of the companions and applies unchanged.

### 3. Proof of Theorem A

Use the first companion's scalar measure $dE/2$ on $[-1,1]$ and its spectral space $L^2([-1,1],dE/2;\mathbb F^r)$. Take the constant coordinate generators $e_1,\ldots,e_r$ and the $m-r$ entire encoded functions $f_i e_1$ in the complex case, or the two real-pair entire functions in the real case. There are no background polynomials beyond the constant generators. Section 2 gives polynomial independence of the full list by separating coordinates. The block Krylov orthogonalization of the first companion is therefore valid: the span through degree $n$ has dimension $m(n+1)$ and increasing union dense; its degree layers give a block Jacobi representation of multiplication by $E$ with invertible hopping, made positive by the recursive polar gauges. The initial block can have first basis vector $e_1$.

The boundary matrix density is the pointwise Gram matrix of finite constant combinations of these entire vector functions times $1/2$. On the real interval every conjugated factor is extended by the sharp operation, so each entry extends to an entire function. Its rank is $r$ because the constant generators already span $\mathbb F^r$ pointwise before the nonsingular basis change. Pure ac spectral multiplicity and interval are immediate from multiplication by $E$. The approximants in Section 2, multiplied by $e_1$, place the evolved initial state within norm $\delta_j$ of its degree-$d_j$ span, at every complex stage or at the real pair stages. Therefore the exact tail estimate and moment splitting of the companion, with $d_j\le t_j^{1/j}$, yield $\beta^-_\psi(p)=0$ for every $p>0$. Its norm-based spatial cone upper bound and elementary Plancherel averaged lower bound then give the other asserted transport conclusions. This proves Theorem A.

### 4. Exact polynomial background from the smooth moment construction

For Theorem B retain the exact target moments $\mathcal M=(E_0^*H_*^k E_0)_{k=0}^{2N+2}$, real finite-dimensional coordinate space $\mathcal X$, and all notation of Sections 2--4 of the exact finite-prefix companion. That proof constructs a smooth real-positive first coordinate $h_1(c,\tau;E)\ge\tau>0$ and smooth ratios $b_i(c,E)=h_i(c,\tau;E)/h_1(c,\tau;E)$ for $i=2,\ldots,m$, depending on a vector of positive real weights $c$ near a base point $\bar c$. With $w(c,E)=h_1(c,\tau;E)^2$ and row $g_0(c,E)=(1,b_2,\ldots,b_m)$ the base moment map is
$$\mathcal F(c)=\left(\int_{-L}^L E^k w(c,E)\,g_0(c,E)^*g_0(c,E)dE\right)_{k=0}^{2N+2}.$$
It satisfies $\mathcal F(\bar c)=\mathcal M$ with invertible square real derivative $A=D\mathcal F(\bar c)$. These facts follow from the interior atom argument, disjoint smooth bumps, and small constant positivity adjustment proved there. We now replace this base family by one with polynomial weight and polynomial ratios, keeping an exact moment match and full derivative rank.

On a fixed small closed ball around $\bar c$ contained in positive weights, $h_1(c,\tau;E)$, all ratios, and their first $c$-derivatives have uniform bounds on every finite energy-derivative order: the bumps are fixed and smooth, and the denominator is at least $\tau$. For each of these functions of energy use the degree-$D$ cosine Fourier truncation of $E=L\cos\theta$, producing real polynomial approximants for real functions and complex polynomial approximants for complex functions. Denote the resulting polynomial of energy for $h_1$ by $p_D(c,E)$ and for the ratios by $b_{i,D}(c,E)$. The truncation is a linear integral operator independent of $c$, so differentiation in $c$ commutes with it. The Fourier coefficient estimate by integration by parts twice (or any higher fixed order) gives uniform convergence on the interval of all these approximants *and of their first $c$-derivatives* as $D\to\infty$. In particular $p_D(c,E)\ge\tau/2$ for all $c$ in the ball and large $D$, and it has real coefficients. Put $w_D(c,E)=p_D(c,E)^2$, $g_D(c,E)=(1,b_{2,D},\ldots,b_{m,D})$. The moment maps
$$\mathcal F_D(c)=\left(\int_{-L}^L E^k w_D(c,E)g_D(c,E)^*g_D(c,E)dE\right)_{k=0}^{2N+2}$$
converge to $\mathcal F$ in $C^1$ uniformly on the ball, since all factors and derivatives converge uniformly on the compact interval.

For clarity we justify exact recovery from this $C^1$ approximation, not just an approximate moment match. Shrink the ball of radius $r>0$ until $\|I-A^{-1}D\mathcal F(c)\|\le1/4$ throughout it. For all sufficiently large $D$, $\|I-A^{-1}D\mathcal F_D(c)\|\le1/2$ there, and $\|A^{-1}(\mathcal F_D(\bar c)-\mathcal M)\|\le r/2$. The map
$$c\longmapsto c-A^{-1}(\mathcal F_D(c)-\mathcal M)$$
is therefore a contraction of the closed ball into itself: the derivative bound gives Lipschitz constant $1/2$ and the center displacement is at most $r/2$. Its fixed point $c_D$ has $\mathcal F_D(c_D)=\mathcal M$. The derivative $D\mathcal F_D(c_D)$ is invertible by the same closeness to $A$. Fix one sufficiently large finite $D$. All its polynomial ratios have degree at most the fixed $D$ even as $c$ varies, and the polynomial first-coordinate weight stays strictly positive near $c_D$.

Consider now the real Banach space $C([-L,L];\mathbb F^{m-1})$, and the moment map with ratio row
$$\widehat g_D(c,f;E)=(1,b_{2,D}(c,E)+f_1(E),\ldots,b_{m,D}(c,E)+f_{m-1}(E))$$
and weight $w_D(c,E)$. This moment map is continuously Fréchet differentiable in $(c,f)$ by its finite integral quadratic expression, just as in Section 4 of the exact-prefix companion. At $(c_D,0)$ it matches $\mathcal M$ with invertible weight derivative. The Banach implicit function theorem therefore supplies $c=c(f)$ for all sufficiently small continuous $f$, with exact moment match
$$\left(\int_{-L}^L E^k w_D(c(f),E)\widehat g_D(c(f),f;E)^*\widehat g_D(c(f),f;E)dE\right)_{k=0}^{2N+2}=\mathcal M. \tag{4}$$
The weight is still a strictly positive polynomial on the interval. In particular all the actual background ratios at the adjusted parameter remain polynomials of degree at most $D$.

### 5. Completing Theorem B

Choose the auxiliary functions by the entire polynomial-phase construction of Section 2 with background degree bound $D_0=D$, and with the first coefficient small enough to meet the Banach implicit function theorem's uniform-norm neighborhood from Section 4. This is possible because that construction allows arbitrarily small uniform norms independent of the times chosen. Once the functions are selected, take the exact corrected parameter $c=c(f)$ supplied by (4). The resulting ratios
$$g_1(E)=1,\qquad g_i(E)=b_{i,D}(c(f),E)+f_{i-1}(E)\quad(i\ge2)$$
have precisely the form treated in Section 2, with fixed actual polynomial backgrounds of degree at most $D$. Hence they are polynomially independent and have the low-degree phase approximants there. There is no need to choose the parameter before the times, since the degree bound, not the coefficients of these polynomials, is used in computing $d_j$.

Use scalar spectral space $L^2([-L,L],w_D(c(f),E)dE)$ and generators $g_i$. By (4), their zeroth Gram matrix is $I_m$, in particular this scalar measure has mass one and the generators are already orthonormal. Their Gram moments up through degree $2N+2$ are exactly those of the target. Their independent polynomial spans are dense (they include the constant generator). Repeat the block Lanczos and positive-gauge argument of Section 6 of the exact-prefix companion. To recall, its recursion uses Gram moments through degree $2n+1$ for $B_n$ and $2n+2$ for $A_n$; equality of the zeroth Gram matrix fixes the first block basis, and positivity of each hopping gives the unique square root in each recursion. Thus the coefficients $A_n,B_n$ for $n\le N$ exactly match those of the target in the specified gauge. The representation is multiplication by $E$, with norm $L$ and pure absolutely continuous spectrum of multiplicity one on the whole interval because the scalar weight is strictly positive. Its boundary matrix spectral density is
$$w_D(c(f),E)(\overline{g_i(E)}g_j(E))_{i,j=1}^m.$$
This has rank one everywhere on the interval because $g_1=1$. Each entry extends to the entire function $w_D(c(f),z)g_i^\sharp(z)g_j(z)$, using the real polynomial extension of the weight and the entire sharp functions.

Finally the approximation, moment cone bound and averaged Plancherel arguments of Section 7 of the exact-prefix companion apply with this bounded positive scalar weight, now with the stronger phase approximations from Section 2. They give the same tail estimates, zero lower exponents, upper exponent one and time-averaged ballistic moments. This proves Theorem B.

### 6. Priority and scope

The scalar result of Chen--Li, arXiv:2612.48159v1 (2026), remains an antecedent. The earlier rank-deficient block and exact finite-prefix papers supply the block realization, moment cone and moment-preserving IFT mechanism; the analytic/Gevrey companion supplies the earlier weaker regularity-constrained recurrence construction. The distinct improvement here is to encode finite polynomial approximants to the oscillatory phases themselves, which removes the need to approximate earlier terms at the scale of later tiny coefficients, and the polynomial-background moment recovery that permits the same improvement under exact finite-prefix constraints. The classical Taylor approximation, Chebyshev/Fourier truncation and contraction/implicit-function theorems are standard. No optimal analytic regularity classification or uniform hopping lower bound is asserted.

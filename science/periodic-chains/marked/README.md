# Recovering a periodic mass chain with one marked site

**27 December 2026. AI-assisted working argument.** No priority claim or external validation. The results concern exact spectra in a specified linear model. Section 9 gives a conservative finite-precision bound for a specific grid of settings under exact tuning.

**Finite unmarked result.** For a fixed, noise-tolerant test at every length 5 through 24, see [gap.md](gap.md). It uses a full spectrum at one phase. This is a separate computer-assisted argument.

## Results

Let $n\ge 3$ be the known cell length and $u=(u_0,\ldots,u_{n-1})$ the unknown real profile, periodically repeated. In the binary case $u_i\in\{0,1\}$ labels the species. Use the mass and bond laws

$$
m_i=m+v u_i+z\mathbf1_{i=0},\qquad
k_i=k+\lambda(u_i+u_{i+1}),\qquad q>0.
$$

Here $k_i$ connects $i$ to $i+1$, and $q$ connects every $i$ to $i+2$. All masses and stiffnesses must be positive. A marker adds the same mass $z$ at site 0 in **every** cell. It leaves the springs unchanged. The affine spring family is a subfamily of the three independently variable nearest-neighbor stiffnesses allowed for two species.

With $h=2\cos\theta$, write

$$
F(h)=\det(K_\theta-M)/\det M=\prod_{a=1}^n(\omega_a(\theta)^2-1).
$$

Here $M$ is the diagonal mass matrix and $K_\theta$ is the spring Laplacian on displacements satisfying $x_{i+n}=e^{i\theta}x_i$. For $n=3,4$, count each forward bond of each type once per site, including any periodic wrap. The reference squared frequency 1 fixes units. The product uses all bands including multiplicity.

**Claim 1.** For real profiles, the values of $F(2),F(-2)$ as functions of the parameters on a nonempty common open set determine $u$ up to reversal about the marker. One may fix $q=1$ throughout.

**Claim 2.** For binary profiles, at a generic single choice of positive parameters and the single phase $\theta=\pi/4$, **one number** $F(\sqrt2)$ determines the profile up to reversal about site 0. For fixed $n$ the exceptional parameter set lies in a finite union of proper algebraic sets. The same parameter choice works for all $n$ outside a countable union of null sets. Section 9 gives an explicit exact choice and a finite-bit design. Recovery by exhaustive matching can be expensive, and distinct values can be extremely close.

**Claim 3.** Without a marker and with spatially uniform springs of each type ($z=\lambda=0$), sweeping the remaining parameters at phases 0 and $\pi$ recovers the reflection-invariant bispectrum. This determines generic real profiles by a theorem of Edidin and Katz. It also determines **every rational profile of odd prime period** up to translation and reversal by the argument below. In particular, at those periods a generic single parameter choice and $\theta=\pi/4$ already distinguish all binary bracelets. Sections 7–8 give further sufficient conditions for composite periods. The unrestricted untagged binary question remains open in this work.

**Constructive alternative.** Section 11 gives a polynomial-time reconstruction method for all binary profiles using at most $12(n+1)^3$ scalar spectral observations, with $O(n\log n)$ fractional bits of precision per squared frequency under exact parameter tuning. A tested implementation is included.

## 1. Extract the determinant

Put $Z=e^{i\theta}$. In the expansion of $\det(K_\theta-M)$ each chosen entry represents a shift by $-2,-1,0,1$ or 2. These shifts sum to $n$ times the exponent of $Z$, so the degree is at most two in either direction. Transposition exchanges $Z$ and $Z^{-1}$. Only the permutation shifting every site by 2 contributes to $Z^2$, with positive permutation sign and weight $(-q)^n$. The determinant is therefore

$$
A+B h+(-q)^n(h^2-2).
$$

If $\det M$ is known, the values at $h=\pm2$ determine this whole polynomial.

Here $\det M$ is recoverable even when only the normalized function $F$ is known. Fix $q=1$. As a polynomial in $k$ at $h=-2$, the leading coefficient of $F$ is $\det(L_{\pi})/\det M$, where $L_{\pi}$ is the antiperiodic nearest-neighbor Laplacian with unit links. This matrix has trivial kernel because a constant displacement obeying the sign change must vanish. Consequently equality on an open set gives equality of mass products and then of the unnormalized determinants. We use polynomial identities after clearing denominators. Coefficient comparisons and complex substitutions need not themselves be physical experiments.

For rational profiles with $q=1$, if the normalized functions agree identically at $h=\sqrt2$, the independent rational coefficients of $1,\sqrt2$ in the cross-multiplied identity vanish separately. In particular the normalized functions agree at $h=-\sqrt2$ too. At either phase the same leading-$k$ argument gives equality of mass products because neither phase is zero. The known quadratic coefficient again supplies all $h$. Once an identity is ruled out for a pair, equality at a single parameter setting lies in a proper algebraic set. Taking the finite union over length-$n$ binary pairs proves the generic single-test assertions from the sweep assertions. Allowing $q$ to vary cannot turn a nonidentity at $q=1$ into an identity.

## 2. Fourier representation

Use $\zeta=e^{2\pi i/n}$, $w^n=Z$, $t_r=w\zeta^r$, $c_r=t_r+t_r^{-1}$. For $|w|=1$ use the normalized modes $n^{-1/2}t_r^i$. Define

$$
f_j=n^{-1}\sum_i u_i\zeta^{-ij},\qquad
H_{rs}=2+\zeta^{r-s}+\zeta^{s-r}-c_r-c_s.
$$

In the matrix $K_\theta-M$ set $q=1$, $k=-(x+y)$, $m=2k+4+xy$, and rename $V=-v$, $D=-z/n$. The transformed matrix is $L+P$ where $L$ is diagonal and

$$
L_{rr}=2k+4-kc_r-c_r^2-m=-(c_r-x)(c_r-y),\qquad
P_{rs}=(V+\lambda H_{rs})f_{r-s}+D.
$$

Indeed the nearest-bond perturbation has factor $(1+\zeta^{r-s})(1-t_r^{-1})(1-t_s)=H_{rs}$. The formulas extend algebraically to nonzero complex $w$. The matrix $P$ is Hermitian at real parameters on the unit circle.

Divide the determinant by $\det L$. Its homogeneous term of degree $b$ in $(V,\lambda,D)$ is

$$
R_b=\sum_{|I|=b}\frac{\det P[I,I]}{\prod_{r\in I} L_{rr}}.
$$

The identities below use just $b\le3$. For generic $w$ the $c_r$ are distinct. The term $R_1$ gives $f_0$. To isolate indices $a\ne b$, multiply $R_2$ by $L_{aa}L_{bb}$ and specialize $x=c_a$, $y=c_b$, canceling factors first. Only the minor on $a,b$ survives. Subtracting the known diagonal product gives $|P_{ab}|^2$. Thus $|f_j|^2$ is known for every $j$, as is $\operatorname{Re} f_j$ in the tagged case by the coefficient of $VD$. These conclusions are Laurent polynomial identities in $w$ wherever the conjugated Fourier factors are written as $f_{-j}$.

## 3. The moving-pole argument

Compare two profiles giving identical data. Write $E(I;w)$ for the difference of their three-row principal determinants, as a polynomial in all contrasts. In $R_3$ use the same two-mode specialization as above with indices $0,a$. The remaining identity is

$$
\sum_{l\notin\{0,a\}}\frac{E(\{0,a,l\};w)}{-(c_l-c_0)(c_l-c_a)}=0. \tag{1}
$$

The only possibly different terms in $E$ are the two oriented products around the triangle, since diagonal entries and two-row products are already known.

We prove inductively on $j=2,\ldots,n-1$ that for every $0<a<j$, all the following real products agree. Use the three directed frequency differences $r_1=-a$, $r_2=a-j$, $r_3=j$ around $0,a,j$.

- The cubic product $\operatorname{Re}(f_{r_1}f_{r_2}f_{r_3})$.
- When a tag is available, the three products $\operatorname{Re}(f_{r_s} f_{r_t})$ for distinct edges $s,t$.

Together with the first and second order data, these equalities imply $E(\{0,a,j\};w)=0$ **for all** $w$ by expanding $P_{0a}P_{aj}P_{j0}$ and its reverse.

In (1), approach either value $w=\pm e^{-\pi i j/n}$ so $c_j=c_0$ but $c_a\ne c_0$. The pole is simple since $c_l=c_b$ for $l\ne b$ precisely when $w^2=\zeta^{-(l+b)}$. The only other possible pole is from $l=j-a$. If $j=2a$ that term is absent. Otherwise the triple $\{0,a,j-a\}$ has smaller largest index and its difference is identically zero by induction. Thus the numerator $E(\{0,a,j\};w)$ vanishes at **both** specializations. The coefficient of $V^3$ gives equality of the cubic product, including in the untagged case. This already completes the untagged induction.

For the tagged case let $Q_i$ be the difference of real products on the two edges **other than** edge $i$, and write $H_1,H_2,H_3$ for $H_{0a},H_{aj},H_{j0}$. The coefficient linear in $D$ gives

$$
\sum_i Q_i\prod_{b\ne i}(V+\lambda H_b)=0.
$$

At each of the two specializations the sum of the $Q_i$ over each group with equal $H_i$ must vanish. To see this, divide by the three linear factors, take $\lambda=1$ and read the simple poles in $V$.

At these phases $c_0=c_j$. Thus $H_1=H_2$ exactly when $a=j-a$, since $0<j<n$. Neither $H_1$ nor $H_2$ can equal $H_3$ at both phases, since changing $w$ to $-w$ flips the sign of each $c_r$ and $c_a\ne c_0$. If $j\ne2a$, each of edges 1 and 2 is therefore a singleton at some phase, giving $Q_1=Q_2=0$ and then $Q_3=0$. If $j=2a$, the first two frequency differences coincide, so $Q_1=Q_2$. At a phase with $H_1\ne H_3$ we obtain $2Q_1=Q_3=0$. This proves the induction in full. Simply treating the tag as if it only occurred at one of the three positions would fail to justify these separate product identities.

## 4. Recover the profile

Every triple of distinct mode indices is a translate of one sorted as above, and its edge differences have the same cyclic order up to reversal. Reversal conjugates products without changing their real parts. For arbitrary nonzero $i,j$ with $i+j\ne0$, three modes $0,-i,-i-j$ thus supply $\operatorname{Re}(f_i f_j)$ in the tagged experiment. If a difference vanishes or $i+j=0$ the needed data follow from orders one and two.

Writing $f_i=a_i+\mathrm{i} b_i$ with real parts $a_i$ already known, the matrix $b_i b_j=a_i a_j-\operatorname{Re}(f_i f_j)$ is determined. Its real factor is unique up to a simultaneous sign, including when all $b_i$ vanish. Fourier inversion gives the original real profile or its reflection. No nonvanishing or genericity hypothesis on Fourier components was used.

Without a tag the cubic products and $f_0, |f_j|^2$ recover every $\operatorname{Re}(f_i f_j\overline{f_{i+j}})$, including repeated mode cases. Fourier inversion identifies these with the reflection-averaged cyclic third moment. By Edidin and Katz [1] the moments through degree three determine a generic dihedral orbit. The spectral derivation of those moments is the issue addressed here.

For $n=p$ an odd prime and rational entries, let $f,g$ be two profiles' Fourier coefficients. If $f_1=0$, cyclotomic conjugacy forces all nonconstant Fourier coefficients to vanish in both profiles. Otherwise the complex numbers $g_1^2\bar g_2$ and $f_1^2\bar f_2$ agree up to conjugation by equality of their real parts and magnitudes. Reflect one word if necessary. The ratio $r=g_1/f_1\in\mathbb Q(\zeta)$ then satisfies $\sigma_2(r)=r^2$ for the automorphism $\sigma_2(\zeta)=\zeta^2$. Iterating shows $r$ has odd finite order $h$ dividing $2^{\operatorname{ord}_p(2)}-1$. Since $\mathbb Q(\zeta)$ contains a primitive root of order $\operatorname{lcm}(h,p)$, comparison of Euler totients gives $h\mid p$ (any proper odd multiple of $p$ has larger totient). Thus $r=\zeta^b$ and cyclotomic conjugacy gives $g_j=\zeta^{bj} f_j$ for every nonzero $j$. Their means agree. This is just a circular shift.

## 5. Exact finite checks

Run **python3 verify.py --limit 18** using the Python standard library. Reference results are in census.txt. The script uses

$$m_i=13+23u_i+41\mathbf1_{i=0},\quad k_i=17+7(u_i+u_{i+1}),\quad q=1.$$

It also repeats the census without the marker. All 263,670 marked reflection classes and 16,891 unmarked dihedral classes at lengths 3 through 18 give distinct normalized fingerprints within each length and experiment. These finite untagged checks do not settle longer periods.

For the transfer calculation, let $T$ be the four-dimensional cell transfer obtained by solving the difference equation for the next displacement, and let $a=\operatorname{tr}T$, $b$ be its sum of principal two-row minors. A Bloch solution is equivalent to $Z$ being an eigenvalue of $T$. Hence for $q=1$,

$$
\det(K_\theta-M)=(-1)^n Z^{-2}\det(ZI-T)=(-1)^n(h^2-ah+b-2).
$$

For completeness, the matching-zero argument can first use independent real diagonal terms and arbitrary nearest stiffnesses. At a constant diagonal and generic constant nearest stiffness the dispersion equation is quadratic with distinct roots in $t+t^{-1}$, and its four nonzero site multipliers have distinct $n$th powers. Simple roots persist in an open neighborhood in the full parameter space. The leading coefficients then identify the two polynomials there and polynomial continuation proves the identity everywhere. At $h=\sqrt2$ the scalar is represented exactly by the two rational components of $(-1)^n(b-a\sqrt2)/\prod m_i$. Independent integer determinants of periodic and antiperiodic matrices test the formula for every binary word through length 8.

## 6. Scope and related work

- [1] Dan Edidin and Josh Katz, [The reflection invariant bispectrum: signal recovery in the dihedral model](https://arxiv.org/abs/2408.09599). The generic orbit-recovery theorem is theirs (Theorem 2.6). The special prime-period argument above is included to avoid relying on genericity for binary data.
- [2] T. Keleti and M. N. Kolountzakis, [On the determination of sets by their triple correlation in finite cyclic groups](https://combinatorialpress.com/ojac-articles/issue-1-2006/on-the-determination-of-sets-by-their-triple-correlation-in-finite-cyclic-groups/). Oriented triple correlations are generally stronger data than the reflection-invariant ones used here.
- [3] [Floquet isospectrality for periodic graph operators](https://www.sciencedirect.com/science/article/pii/S0022039623005430). Related inverse spectral theory for graph operators.
- [4] [Spectral and transmission properties of periodic 1D tight-binding lattices with a generic unit cell](https://doi.org/10.1088/2399-6528/aab065). Transfer-matrix background.

The sharp question left open is whether an **untagged** binary pair can be universally isospectral for the second-neighbor model at composite period. Equal symmetric third moments alone do not generally settle this. Parameter tuning here describes a mathematical family and can be demanding experimentally. The marker and the nearest spring contrast are used explicitly. This proof does not show either is necessary, and genericity alone gives no quantitative stability. Section 9 supplies a conservative bound for a specific grid.


## 7. A stronger untagged result using all three nearest spring constants

Retain $z=0$ and add $\mu u_i u_{i+1}$ to the nearest bond law. In the binary case this is precisely the family of three free nearest stiffnesses. Put $J_i=u_i u_{i+1}$ and

$$
g_l=\rho^{-l}n^{-1}\sum_i J_i\zeta^{-il},\qquad
\rho^2=\zeta.
$$

Use $\rho=\zeta^{(n+1)/2}$ for odd $n$ and $\rho=e^{\pi\mathrm{i}/n}$ for even $n$. With the latter convention $g_{l+n}=-g_l$, so use integer differences and retain signs when changing representatives. In both cases $g_{-l}=\bar g_l$. Reflection $u_i\mapsto u_{-i}$ conjugates both $f_l$ and $g_l$, and shifting the profile multiplies both by the same phase at each frequency.

**Claim 4.** Suppose $\operatorname{Im}(g_1\bar f_1)\ne0$. The untagged spectral sweep determines the profile up to shift and reflection in either of the following cases.

1. All $f_j$ are nonzero, at any length (one may allow $f_0=0$).
2. The profile is rational and $n$ is odd, with arbitrary other Fourier zeros.

The generic one-test corollary applies to binary profiles satisfying either condition. The sweep rules out collisions of such a profile with any other profile, including those outside the stated conditions.

**A mixed third moment.** The new term in $P_{rs}$ is $\mu S_{rs} g_{r-s}$, where

$$
S_{rs}=\rho^{r-s}(1-t_r^{-1})(1-t_s).
$$

This is real for unit $w$ and symmetric in $r,s$. The one-row and two-row arguments give $g_0,|g_i|^2,\operatorname{Re}(g_i\bar f_i)$ by varying $\mu$ at ordinary phases with nonzero $S_{rs}$. In (1) take only terms of first degree in $\mu$. We claim recovery of every

$$\operatorname{Re}(g_i f_j \bar f_{i+j}).$$

Indeed at the two specializations in the induction the polynomial equation now reads

$$
\sum_i S_i Q_i \prod_{b\ne i}(V+\lambda H_b)=0,
$$

where $S_i$ uses the same edge as $H_i$, and $Q_i$ is the difference of the real triple product having $g$ on edge $i$ and $f$ on the other two. Only the first-degree part of $E$ must be identically zero for preceding triples, since we work coefficient by coefficient in $\mu$.

If $2a\ne j$ all $S_i$ are nonzero at both phases. In fact $t_0,t_j$ cannot equal 1 there, and $t_a=1$ would force $2a=j$. Thus each isolated coefficient still vanishes, as in Section 3. If $2a=j$, choose the phase with $t_a=-1$. There $H_1=H_2=4-4c$ and $H_3=4c^2-4c$ with $c=\operatorname{Re} t_0\in(-1,1)$. The two values differ. Also $S_1=S_2\ne0$ since $t_j=t_0^{-1}$ and the first two differences coincide, and $Q_1=Q_2$. So all three differences vanish in this case too. Moving indices across a period only changes known signs, and the missing cases with zero mode differences follow from orders one and two.

**Recovering phases.** Denote a second profile's transforms by $f',g'$. The known real part and modulus of $g_1/f_1$ determine that ratio up to conjugation. Reflect the second profile to make the ratios agree. The two projections

$$
\operatorname{Re}(f_1 f_j\bar f_{1+j}),\qquad
\operatorname{Re}((g_1/f_1) f_1 f_j\bar f_{1+j})
$$

now determine the full complex product by the nonzero imaginary part assumption. Wherever the three Fourier factors are nonzero, writing $r_l=f'_l/f_l$ gives $r_{1+j}=r_1r_j$. In case 1, marching from $j=1$ to $n-2$ gives $r_{n-1}=r_1^{n-1}=\bar r_1$. This is a circular shift.

In case 2, $f_2=\sigma_2 f_1$ is nonzero. As in Section 4, $\sigma_2 r_1=r_1^2$ forces $r_1$ to have odd order dividing $n$. Shift the second profile so $f_1=f'_1$ and $g_1=g'_1$. Cyclotomic conjugacy makes both transforms agree at all units modulo $n$ and guarantees $\operatorname{Im}(g_a\bar f_a)\ne0$ at each unit $a$. For any nonzero $l$ write $l=a+b$ with both $a,b$ units. For each prime dividing $n$ choose $a$ modulo that prime outside $\{0,l\}$, which is possible for odd $n$, and combine by the Chinese remainder theorem. The projections onto $f_a f_b$ and $g_a f_b$ now determine $f_l$ by the same argument. The mean already agrees, which completes the proof.

The noncollinearity test is a sufficient condition. It fails, for example, when no adjacent pair of ones occurs. Section 4 still covers every rational prime-period profile, whether or not this test succeeds.


## 8. An internal marker requiring no external tag

**Claim 5.** In the same untagged three-stiffness family, if there is exactly one cyclic occurrence of $11$, every binary length is covered, even with arbitrary Fourier zeros. The same holds for exactly one $00$ by swapping labels. Here "exactly one" counts bonds, so a run of three ones has two occurrences.

The known value of $g_0$ certifies the occurrence count. Shift the unique $11$ bond to start at site 0. Then $g_l=\rho^{-l}/n$ for every integer $l$. Put $b_j=\rho^j f_j$. The order-two cross terms give $\operatorname{Re}b_j$. The mixed order-three terms, using the bond factor $g_{-i-j}$, give $\operatorname{Re}(b_i b_j)$. The rank-one argument of Section 4 fixes all $b_j$ up to simultaneous conjugation. Returning to $f_j$, this ambiguity is $f_j\mapsto\zeta^{-j}\bar f_j$, precisely reflection $u_i\mapsto u_{1-i}$ through the marked bond. No marker has been added in this experiment.


## 9. Explicit settings and a finite precision guarantee

**One fixed exact choice for all lengths.** Let $\alpha=2^{1/5}$ and take $(m,v,k,\lambda,z)=(e,e^\alpha,e^{\alpha^2},e^{\alpha^3},e^{\alpha^4})$ and $q=1$. For every binary length the tagged single-phase conclusion holds. Indeed $1,\alpha,\ldots,\alpha^4$ are rationally linearly independent by Eisenstein's criterion. By [Lindemann–Weierstrass](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/Transcendental/Lindemann/Basic.html) their exponentials are algebraically independent over the algebraic numbers. Hence no nonzero difference polynomial at $\theta=\pi/4$ from Section 1 can vanish. This example requires exact tuning.

**A rational design for a specified length.** A quantitative alternative uses a random grid. Let $L$ be a power of two at least $2n4^n$. Choose each of $m,v,k,\lambda,z$ independently and uniformly from $1+j/L$, $0\le j<L$, with $q=1$. At least half of these settings separate every anchored binary class of length $n$ at $\theta=\pi/4$. At any separating setting from this grid, a certified minimum spacing between the scalar observations is

$$
\left|F_u(\sqrt2)-F_v(\sqrt2)\right|\ \ge\ \frac{1}{2\cdot7344^n L^{4n}}.
$$

Here the subscripts on $F$ denote two inequivalent words. To prove the probability bound, write $A_u=\det(K_\theta-M)$ and $B_u=\det M$ for each word. Every cross difference $P=A_uB_v-A_vB_u$ is a nonzero polynomial of total degree at most $2n$. On a product grid of size $L$ per coordinate its zero fraction is at most $2n/L$ by the polynomial zero bound. This follows by induction on variables, separating the exceptional points where the leading coefficient in the last variable vanishes and then counting univariate roots. There are fewer than $4^n/2$ relevant pairs. The union bound gives the probability claim.

For the gap, $L^{2n}P$ belongs to $\mathbb Z[\sqrt2]$ by the Bloch determinant expansion. A nonzero value has absolute algebraic norm at least one. Its conjugate is evaluated at $h=-\sqrt2$. For either phase, $M$ has entries between 1 and 6. Each nearest stiffness is at most 6. The operator norm of $K$ is at most 28 by its absolute row sums, so $|A_u|\le34^n$ and $B_u\le6^n$. Thus $|\bar P|\le2\cdot204^n$ where the bar here means algebraic conjugation. Consequently $|P|\ge L^{-4n}/(2\cdot204^n)$. Dividing by $B_u B_v\le36^n$ gives the displayed spacing.

If each squared frequency is measured within $\delta\le1$ in absolute error, the product changes by at most $n\,35^{n-1}\delta$ by telescoping. An error bound smaller than half the spacing therefore suffices at a separating setting. With the smallest allowed $L$, this is a sufficient $O(n^2)$ fractional-bit guarantee under exact tuning, with an exponentially expensive exhaustive decoder. The bound is deliberately conservative and gives no practical noise tolerance for large cells. One can test a sampled setting by exact comparison over the finite candidate set and resample on a collision.

## 10. Additional verification

Run **python3 poles.py --limit 100**. It checks the three-column linear systems in Sections 3 and 7 at all 161,700 choices of $(n,a,j)$ with $3\le n\le100$ and $0<a<j<n$. Reduction uses a primitive $2n$th root in a finite field of characteristic coprime to $2n$. A nonzero minor after reduction certifies that the corresponding cyclotomic minor over the complex numbers is nonzero. The root convention for $S$ in this check agrees with Section 7 at even $n$. At odd $n$ changing the square root of $\zeta$ only flips fixed column signs and preserves rank, including the equal-edge constraint. Reference results are in ranks.txt. These rank checks corroborate only the coefficient separation step.


## 11. A polynomial reconstruction method with a smaller precision requirement

The single-value result involves expensive matching. Allowing polynomially many settings yields a different guarantee. **For a binary profile with a marker, exact recovery up to reversal can be done with polynomially many bit operations from $O(n^3)$ scalar spectral observations, each computed from $n$ squared frequencies with $O(n\log n)$ fractional bits under exact tuning.** The prefactors in the precision bound are large. This is a complexity statement for the ideal model.

Here are explicit settings. Fix $q=1$. Let $k$ and $m$ independently range over $1+j/n$, $0\le j\le n$. Set $v=t$, $\lambda=rt$ with $r=0,1,2$, $t=j/n$, $0\le j\le n$. Take $z=0,1$. Measure at $h=\pm2$. All parameters used here are small nonnegative rationals. Vanishing contrasts give positive masses and springs.

**Step 1. Recover exact rationals and interpolate.** All entries of $K_\theta-M$ and $M$ at these phases are integer multiples of $1/n$. Thus $F(h)$ has reduced denominator at most $D=(6n)^n$. As in Section 9 the product error is at most $n\,35^{n-1}\delta$ for error at most $\delta\le1$ in each squared frequency. Use

$$
\delta < (4n\,35^{n-1} D^2)^{-1}.
$$

The resulting observation lies within $1/(4D^2)$ of the true fraction. Distinct reduced fractions of denominator at most $D$ are at least $1/D^2$ apart. The true value is found by continued fractions, since its error is less than $1/(2b^2)$ for its denominator $b$. Input frequencies can be supplied as dyadic approximations and their product evaluated exactly in polynomial bit length.

For each fixed $(m,r,t,z)$ interpolate the degree-at-most-$n$ polynomial in $k$ at $h=-2$. Its leading coefficient gives $\det M$ as in Section 1. Multiply the normalized observations by this product. At fixed $(k,m,r,z,h)$ the resulting determinant has degree at most $n$ in $t$. It is affine in $z$ by the single diagonal entry. Extract coefficients of $t,t^2,zt,zt^2$ by interpolation and subtraction. Three choices of $r$ suffice to recover every homogeneous combination of degree one or two in $(v,\lambda)$ in those coefficients. Their dependence on $k,m$ is determined by the grid. The normalized observations do not have to be interpolated in $m$ or $t$ before removing their denominator.

**Step 2. Solve a linear system on even moments.** Define

$$
a_i=(u_i+u_{-i})/2,\quad C_{ij}=(u_i u_j+u_{-i}u_{-j})/2.
$$

The coefficients involving $t$ to degree one are linear forms on $a$, and those involving degree two are linear forms on $C$. Indeed the profile appears linearly in each $t$-perturbation, and the determinant is unchanged under reflection. The rational system can be built by evaluating determinants on basis vectors for the linear terms and on basis vectors and pairwise sums for the quadratic terms, using polarization. Include $a_i=a_{-i}$, $C_{ij}=C_{ji}=C_{-i,-j}$ and

$$
\sum_j C_{ij}=a_i\sum_j a_j.
$$

Solve first for $a$ using the degree-one terms, then use its determined values on the right in the quadratic system.

To see that these systems have full identifying power, the $t,zt$ terms already give $f_0$ and all $\operatorname{Re}f_j$ by Section 2. Their inverse Fourier transform is $a$. For the second system consider the difference of two solutions. The symmetric real matrix difference is a linear combination of matrices $(u u^\top+(Ru)(Ru)^\top)/2$ by ordinary polarization and averaging, where $R$ denotes reversal. Interpret any homogeneous quadratic expression in $u$ below through this linear combination. The row sums being zero means that all quadratic expressions involving $f_0$ and one other Fourier factor vanish in this interpretation. The coefficients of $t^2$ force each $|f_j|^2$ to vanish as well, by the same two-mode isolation as in Section 2. For the $zt^2$ terms in the three-row minors, all diagonal and two-row contributions therefore vanish. In Section 3 keep only the part linear in $D$ and quadratic in $(V,\lambda)$. Its induction is linear in the remaining real Fourier products, including for the interpreted matrix difference. Hence all $\operatorname{Re}(f_i f_j)$ vanish. These are precisely the double Fourier transform of the difference matrix, with the chosen normalization. The difference is zero. This argument avoids assuming that an arbitrary solution of the linear system has rank one.

Finally $C-aa^\top$ equals $bb^\top$ where $b_i=(u_i-u_{-i})/2$. If the matrix vanishes the profile is $a$. Otherwise a nonzero diagonal entry is $1/4$ in the binary model. Choose the corresponding $b_i=1/2$ and recover every other entry from that row. The opposite sign gives reversal.

All interpolation systems and the two moment systems have polynomial size over the rationals. The entries have polynomial bit length by determinant bounds, the grid denominators, and ordinary interpolation (or Cramer's rule). Fraction-free elimination thus gives a polynomial bit complexity bound. The default examples need only part of the grid. Noise tolerance under uncertain tuning is an independent question.


**Reproduction.** Run **python3 -B decode.py** from this directory. The program generates the physical matrices and computes the scalar spectral products by determinants. It rounds each scalar to a dyadic approximation, then uses rational reconstruction. The observation callback supplies no profile labels to the linear solver. The solver exploits the binary identity $C_{ii}=a_i$ and stops as soon as full rank is attained. On the six default examples of lengths 3–8 the results in reconstruction.txt recover each input up to reflection without enumerating binary words. Rounding is applied to the products directly. The per-frequency noise estimate above is analytical.

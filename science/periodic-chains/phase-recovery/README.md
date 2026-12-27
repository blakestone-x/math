# Phase recovery from unmarked vibration spectra

**Research draft, 27 December 2026.** The arguments below concern exact identifiability in one model. They have not been independently refereed. No assertion of literature priority is made.

## 1. Problem and results

Let $n\ge3$ be known. An unknown periodic binary profile $u_j$ governs the mass at each site and the nearest-neighbour spring. Include a uniform second-neighbour spring. In fixed units the laws are

$$m_j=m+v u_j,\qquad k_{j,j+1}=k+\lambda(u_j+u_{j+1}),\qquad k_{j,j+2}=1.$$

Include one forward bond of each type from each site with Bloch convention $x_{j+n}=e^{i\theta}x_j$. The squared frequencies are the generalized eigenvalues of the spring Laplacian $K_\theta$ against the diagonal mass matrix $M$. At $h=2\cos\theta$ consider

$$F(h)=\det(K_\theta-M)/\det M=\prod_{a=1}^n(\omega_a^2(\theta)-1).$$

Agreement of spectral data here means equality of $F(2)$ and $F(-2)$ throughout a common open set of parameters $(m,v,k,\lambda)$ on which all masses and spring constants are positive. There is no distinguished position. Rotation and reflection of the word preserve the data. Set

$$\zeta=e^{2\pi i/n},\qquad f_j=\frac1n\sum_{s=0}^{n-1}u_s\zeta^{-js}.$$

**Theorem A.** Agreement determines the word up to rotation and reflection under any one of the following hypotheses.

1. $n$ is odd and $f_1\ne0$. More generally this suffices for rational profiles, without the binary restriction.
2. $n$ is an odd prime power, with arbitrary Fourier zeros. This also holds for rational profiles.
3. $n$ is even and $f_1 f_2\ne0$.
4. $n$ is even, $f_1\ne0$, and $u_{j+n/2}=1-u_j$ for every $j$.

In particular this resolves **all odd prime cubes**. It separates the infinite family of ambiguities of the restricted cubic and quartic statistics described in Section 7. Those ambiguities are resolved already at order four.

**Theorem B.** In all even lengths with $f_1\ne0$, the data determine the entire odd-frequency part of the binary profile up to rotation and reflection. There are at most two dihedral classes consistent with the data. After aligning the odd-frequency part, at most one alternative for the even-frequency part remains. Section 6 gives the explicit alternative.

**A limitation and its resolution for one family.** Section 8 constructs infinitely many inequivalent words with exactly equal full Bloch spectra for every species-independent finite-range spring law. In a subfamily of length $16L$ with $L\ge3$, the affine response first distinguishes the two words at **order five** in the contrasts. An integer certificate gives separation at every phase and spacing even at the single positive setting $(m,v,k,\lambda)=(16,12,4,3)$.

**Corollary.** For independent fair bits, the fraction of labeled words with any inequivalent spectral match is bounded by

$$
\begin{cases}
 2^{-\varphi(n)},& n\text{ odd},\\
 2^{-\varphi(n)}+2^{-\varphi(n/2)},& n\text{ even},
\end{cases}
$$

where $\varphi$ is Euler's totient. The exceptional fraction decays faster than any power of $n^{-1}$. Indeed the rational linear map to $f_j$ has rank $\varphi(n/\gcd(j,n))$ by the cyclotomic power basis. A codimension-$d$ rational subspace contains at most $2^{n-d}$ binary vectors by projection onto free coordinates. Apply the union bound and $\varphi(n)\ge\sqrt{n/2}$, obtained prime power by prime power.

For binary words, **a single generic value of $F(\sqrt2)$ at phase $\pi/4$** gives the same conclusions, simultaneously for all known lengths. This does not imply numerical stability. The measurements include all bands with multiplicity. Allowing three independent nearest spring constants includes the affine family above and preserves the separation results.

The main idea is to tune one Fourier matrix entry to zero in a polynomial identity. At a double pole the quartic coefficient then gives the squared modulus of a sum over two-step paths. Lower order data fix one real projection of the entire sum. This synchronizes the remaining signs over all intermediate modes.

## 2. Determinant identities and lower moments

Write $Z=e^{i\theta}$. The determinant $\det(K_\theta-M)$ is $A+Bh+(-1)^n(h^2-2)$. In each term the chosen integer shifts lie in $[-2,2]$ and sum to $n$ times the exponent of $Z$. Winding 2 requires all forward steps of length 2, with permutation sign positive. Transposition exchanges $Z$ and $Z^{-1}$. The coefficient of $k^n$ in $F(h)$ is $(2-h)/\det M$ because the unit nearest-neighbour Laplacian is a product of the two first differences and has determinant $(1-Z)(1-Z^{-1})$. Thus the mass products agree, and so do the unnormalized determinants at every phase.

For rational profiles an identity of the normalized functions at $h=\sqrt2$ likewise determines equality of the mass products. After clearing this denominator, algebraic conjugation gives equality at $-\sqrt2$, hence at all phases. A pair distinguished by the sweep therefore agrees at a single setting at $h=\sqrt2$ only on a proper algebraic set. Taking a countable union over binary pairs and lengths proves the generic assertion. All substitutions used below concern identities of polynomials or rational functions. They need not be physically attainable.

Put $w^n=Z$, $t_r=w\zeta^r$, $c_r=t_r+t_r^{-1}$, $k=-(x+y)$, $m=2k+4+xy$, $V=-v$. In the orthonormal basis $n^{-1/2}t_r^j$ for $|w|=1$ the matrix $K_\theta-M$ becomes $L+P$, where

$$
 L_{rr}=-(c_r-x)(c_r-y),\qquad
 P_{rs}=(V+\lambda H_{rs})f_{r-s},\qquad
 H_{rs}=2+\zeta^{r-s}+\zeta^{s-r}-c_r-c_s.
$$

Here $L$ is diagonal. The first formula follows by evaluating the background on a mode. For the last formula expand $(1+\zeta^{r-s})(1-t_r^{-1})(1-t_s)$. In the determinant divided by $\det L$, the homogeneous part of degree $d$ in $(V,\lambda)$ is

$$R_d=\sum_{|I|=d}\frac{\det P[I,I]}{\prod_{r\in I}L_{rr}}.$$

Agreement gives the same $R_d$ for both profiles. The first gives $f_0$. For generic $w$ all $c_r$ are distinct. Multiply $R_2$ by $L_{aa}L_{bb}$ for $a\ne b$ and set $x=c_a,y=c_b$, after cancellation. Only the minor on $a,b$ survives. This determines $|f_{a-b}|^2$.

For completeness the corresponding operation on $R_3$ at $0,a$, with $\lambda=0,V=1$, gives the difference identity

$$\sum_{l\ne0,a}\frac{E(0,a,l)}{-(c_l-c_0)(c_l-c_a)}=0,$$

where $E$ is the difference of cubic minors, independent of $w$. Induct on $j=2,\ldots,n-1$ for all $0<a<j$. At $w^2=\zeta^{-j}$ the $l=j$ denominator has a simple zero. The only other possible pole, $l=j-a$, is absent if $j=2a$ and otherwise has zero numerator by induction after sorting the triple. Hence $E(0,a,j)=0$. The diagonal and pair terms are already known. Translation of the indices and conjugation give equality of all

$$T(a,b)=\operatorname{Re}(f_a f_b\bar f_{a+b}).$$

Degenerate cases follow from the mean and magnitudes. Since each edge factor $V+\lambda H_{rs}$ is real for real contrasts, all triangular terms at arbitrary contrasts now agree as well.


## 3. Fixing a common frequency in the quartic identity

Take $b\ne0$ and write $p_d=f_d f_{b-d}$. Use tildes for the comparison profile. With $\lambda=1,V=-H_{0b}$ put

$$G_d=(H_{0d}-H_{0b})(H_{db}-H_{0b}).$$

In $R_4$ multiply by $L_{00}L_{bb}$ and isolate the terms containing both $0,b$ in either of the following ways.

* At $w^2=\zeta^{-b}$, the modes $0,b$ form a pair of equal cosine values and no other mode shares their value. Set $x=c_0$, with $y$ free.
* At generic $w$, set $x=c_0,y=c_b$.

In each case cancellation is performed before specialization. Among terms with four distinct indices $0,b,d,e$, contributions other than four-cycles agree by Section 2. Every cycle using the edge $0,b$ has zero weight. The sole remaining undirected cycle $0,d,b,e,0$ and its reverse give $-2 G_d G_e\operatorname{Re}(p_d\bar p_e)$ in the minor. Adding the known diagonal terms of the square proves equality between the two profiles of

$$
\left|\sum_{d\ne0,b} \frac{G_d p_d}{L_{dd}}\right|^2 .\tag{1}
$$

All modulus identities here are identities at real free parameters away from poles. They extend as rational identities using coefficientwise conjugation. The same argument applies if $n=3$, with the cross sum empty.

### Supported frequencies

**Lemma 1.** If $f_b\ne0$ and either $n$ is odd or $b$ is odd, then the list
$$
 p_d\bar f_b=f_d f_{b-d}\bar f_b\qquad(d\bmod n)
$$
agrees between the two profiles up to a *single simultaneous* conjugation.

Use the first specialization in (1), put $\alpha=w$, $a=\alpha+\alpha^{-1}$, $z=t_d$, $X=c_d$. Then

$$
 G_d=(2-a)(X-a)(X+a^2-2).\tag{2}
$$

Indeed $t_b=\alpha^{-1}$, and one factor is
$(\alpha^{-1}-1)(z-\alpha^{-1})(1+\alpha^2/z)$, with the second obtained by exchanging $\alpha,\alpha^{-1}$. Choose $\alpha$ among the $n$th roots of unity for odd $n$. For even $n$ and odd $b$ either square root of $\zeta^{-b}$ has $\alpha^n=-1$. In both cases $-\alpha$ is not an $n$th root. Thus $X+a^2-2$ never vanishes, since vanishing would require $t_d=-\alpha^2$ or $-\alpha^{-2}$, i.e. $\zeta^d=-\alpha$ or $-\alpha^{-3}$, neither an $n$th root. Also $a\ne 2$.

After cancellation of $X-a$ in (1), multiply the sum there by $\bar f_b$. Its real part is known by the cubic products. Its imaginary part is a real rational function of $y$ whose square is therefore known. Two such functions with equal squares agree or are negatives identically, without changing the sign from pole to pole. The terms with the same pole $X$ are exactly $d,b-d$ or a singleton if they coincide. They have identical products $p_d$. Every remaining weight is nonzero by (2). Taking residues therefore gives the asserted common sign of all imaginary parts. The two omitted terms are real after multiplication by $\bar f_b$. This proves the lemma.

### Odd lengths and odd-order subgroups

Apply Lemma 1 with $b=1$ when $n$ is odd and $f_1\ne0$. After reflecting if necessary, the full complex lists agree. For rational profiles the automorphisms $\sigma_a(\zeta)=\zeta^a$ for units $a$ send $f_j$ to $f_{aj}$ and commute with conjugation. Thus the same alignment holds at every unit $b$. For supported frequencies, meaning $f_j\ne0$, let $r_j=\tilde f_j/f_j$. These ratios have modulus one. We have

$$r_i r_j=r_{i+j}\quad\text{whenever all three are supported and at least one index is a unit.}\tag{3}$$

Indeed a unit summand can be moved to the other side by negating the other summand. In particular $\sigma_2r_1=r_1^2$. Iterating this finite-order automorphism shows $r_1$ is a root of odd order. Its order divides $n$, because adjoining it to $\mathbb Q(\zeta)$ gives the cyclotomic field for the least common multiple of its order and $n$. A proper odd multiple has larger totient. Translate the comparison profile to align all unit coefficients. Every residue is a sum of two units, by choosing the first summand to avoid zero and the target modulo every prime dividing $n$. Equation (3) proves equality of the remaining coefficients. This proves Theorem A(1).

For odd $n$ one can apply this argument to any supported frequency $g$ with $g\mid n$ and $1\le g<n$, using Lemma 1 at $b=g$. The list restricted to multiples of $g$ is exactly the list on $\mathbb Z/(n/g)$ for the profile obtained by averaging over positions in each residue class modulo $n/g$. Consequently **every such averaged profile is determined up to its own dihedral action**. This observation uses the measured list directly. No spectral data from a shorter chain are needed.

For $n=p^k$ with $p$ odd prime, the constant case is immediate. Otherwise choose $g$ to be the smallest gcd of a supported nonconstant frequency with $n$. The Galois orbit includes $g$ itself and all supported indices are multiples of $g$, since the divisors are nested. Fourier inversion says the word is precisely a repetition of its averaged profile of length $n/g$. This proves Theorem A(2). The same reduction applies at any odd length when the supported indices lie in a subgroup whose generator is supported.


## 4. Recovering products through a missing frequency

The following extension is useful when $f_2=0$. It is given for arbitrary $b$ since it also supplies additional constraints when $f_1=0$.

**Lemma 2.** For a binary word, let $b\ne0$ with $f_b=0$, and $g=\gcd(b,n)$. Up to reflecting one of the profiles once for this lemma, the ratios
$$
 \frac{\tilde f_d\tilde f_{b-d}}{f_df_{b-d}}
$$
are constant within each residue class $d\bmod g$ wherever defined. In particular the real inner products $\operatorname{Re}(p_d\bar p_e)$ agree when $d\equiv e\bmod g$.

**Proof.** Here $\sum_d p_d=f_b=0$ by $u_j^2=u_j$, and $p_0=p_b=0$. Choose $\beta=\pi b/n$, $a=2\cos\beta$, and use
$$
 \gamma_d=2\pi d/n-\beta,\quad X_d=2\cos\gamma_d,\qquad
 R(y)=\sum_{d\ne0,b}\frac{p_d}{y-X_d}.
$$
The paired specialization $w=e^{-i\beta}$ in (1) and (2) yields equality of $|R(y)|^2$ for the two words. In fact after cancellation the sum in (1) is $(2-a)(y+a^2-2)R(y)$ by $\sum p_d=0$. This does not require the nonvanishing of individual weights. The poles of $R$ have coefficients equal to $p_d$ times the size of the corresponding class under $d\leftrightarrow b-d$. We may suppose $R$ is not identically zero.

Use the second specialization in (1), with $w=e^{i(\tau-\beta)}$ for a generic real $\tau$. The three angles at $0,b,d$ are $\tau-\beta,\tau+\beta,\tau+\gamma_d$. Write
$$
 U=2\cos(2\tau-\beta),\qquad W=2\cos(2\tau+\beta).
$$
We claim the sum in (1) has the form
$$
 A(\tau)R(U)+B(\tau)R(W),\qquad A(\tau)B(\tau)\ne0\quad\text{generically},\tag{4}
$$
where the coefficients are real and independent of the profile.

To verify (4), treat $\gamma=\gamma_d$ as a continuous variable and $X=2\cos\gamma$. The product of the two denominator factors is
$$
 (c_d-c_0)(c_d-c_b)=(a-X)\big(a-2\cos(2\tau+\gamma)\big).
$$
As $p_d=p_{b-d}$, average the kernel $G_d/L_{dd}$ over $\gamma$ and $-\gamma$. This gives a rational function of $X$, since it is invariant under inversion of $e^{i\gamma}$. Its only possible finite poles are $a,U,W$, generically distinct and simple. At $X=a$ the two angular choices $\pm\beta$ give a zero of one of the factors in $G_d$, removing that pole. The kernel is bounded as $X\to\infty$, since numerator and denominator have Laurent degrees at most two and the denominator has nonzero extreme coefficients. Thus it is a constant plus simple fractions at $U,W$.

For clarity, both fractions have generically nonzero coefficients. At $\gamma=-2\tau+\beta$ the mode $t_d=t_0^{-1}$, and the values of $H_{0d},H_{db}$ are
$$
 c_0(c_0-2),\qquad 2+2\cos(2\tau)-c_0-c_b .
$$
At $\gamma=-2\tau-\beta$ the analogous pair uses $c_b(c_b-2)$ in place of the first value, with roles interchanged. Neither value is identically $H_{0b}=2+2\cos(2\beta)-c_0-c_b$. The reflected kernel has no pole at the indicated angular point for generic $\tau$. The simple poles therefore survive averaging. The constant contributes zero because $\sum p_d=0$. This proves (4).

From the norm in (4) and the known squared norms at $U,W$, we obtain equality of $\operatorname{Re}(R(U)\overline{R(W)})$. Put $z=e^{i(2\tau-\beta)}$, $\eta=\zeta^b$, and $D(z)=R(z+z^{-1})$. For $z$ on the unit circle away from zeros and poles, the two quotients
$$
 \frac{\tilde D(\eta z)}{\tilde D(z)},\qquad \frac{D(\eta z)}{D(z)}
$$
have equal modulus and real part. The first therefore equals the second or its conjugate. On this circle the conjugate is another rational function, obtained by conjugating coefficients of $R$. The product of the differences from the two choices vanishes identically, so a single choice holds identically. Reflect the comparison word if needed to get equality of the quotients. It follows that $\tilde D(z)/D(z)$ is invariant under $z\mapsto\eta z$.

At $z=e^{i\gamma_d}$ for $p_d\ne0$, this last ratio has removable value $\tilde p_d/p_d$, also at the possible double poles over $X_d=\pm2$. The orbits of multiplication by $\eta$ on those angular grid points correspond to residue classes modulo $g$. The rational identity holds across any missing intermediate poles, proving the lemma.


## 5. Even lengths and the arithmetic of the odd modes

Suppose $n$ is even, $f_1\ne0$. All unit frequencies are supported. We first arrange, by one possible reflection, that
$$
 r_{2a+j}=r_a^2 r_j
 \quad\text{for units }a,j\text{ with }f_{2a+j}\ne0.\tag{5}
$$

If $f_2\ne0$, apply Lemma 1 at $b=1$ as in Section 3. Every $f_{2a}$ is then nonzero for $a$ a unit. Apply (3) first to $a+a$ to obtain $r_{2a}=r_a^2$, then to $2a+j$ using the unit summand $j$. This gives (5). The same choice of reflection gives
$$
 r_l=r_i r_{l-i}\quad\text{for supported even }l\text{ and every decomposition into two units}.\tag{6}
$$
If $f_2=0$, use Lemma 2 at $b=2$. For odd $d$ the common ratio is $r_1^2$ by taking $d=1$. Given units $a,j$ as in (5), put $d=-a^{-1}j$ modulo $n$. The factors are supported since multiplication by $a$ sends $d,2-d$ to $-j,2a+j$. Applying $\sigma_a$ to $r_d r_{2-d}=r_1^2$ gives $r_{-j}r_{2a+j}=r_a^2$, proving (5). In this case we do not yet assert (6).

### The unit ratios

We give the arithmetic argument in detail, including the possible obstruction at the prime 3. Let $D=\gcd(n,6)$, so $D$ is 2 or 6. For each shift $h$ divisible by $D$ we claim that
$$
 r_{a+h}/r_a=C_h
$$
is independent of the unit $a$ for which $a+h$ is a unit. All such shifts have admissible endpoints by the Chinese remainder theorem.

First, if $a,c,a+h,c+h$ are units and $\gcd(a+c+h,n)=2$, choose a unit $t$ with $2t=a+c+h\bmod n$. Such a lift exists since the gcd is 2. Equation (5) applied with $-a$ and $-c$ gives
$$r_a r_{c+h}=r_t^2=r_c r_{a+h}.$$

Here is the connectivity check for this equality. Consider two admissible starting points $a,a'$ in the same residue class modulo 3 when $3\mid n$, and in the same residue class modulo 4 when $4\mid n$. Choose a common intermediary $c$.

* At each prime $p\ge5$ dividing $n$, avoid $0,-h,-a-h,-a'-h$ for $c$.
* At 3, if present, take $c\equiv a\bmod3$, since $h\equiv0\bmod3$.
* At 2 take $c$ odd, requiring $c\equiv2-a-h\bmod4$ when $4\mid n$.

These choices give both required gcds by the Chinese remainder theorem. First suppose $4\nmid n$ or $h\equiv 2\bmod4$. In the latter case the rule $a\mapsto 2-a-h$ exchanges the two starting classes modulo 4. An admissible intermediary as above joins them. When $3\mid n$ the involution $a\mapsto-a-h$ exchanges the two starting classes modulo 3 without changing the ratio, since
$$\frac{r_{-a}}{r_{-a-h}}=\frac{r_{a+h}}{r_a}.$$
This proves the independence in these cases. Finally, if $4\mid n$ and $h\equiv0\bmod4$, write $h=h_1+h_2$ with $h_i$ divisible by $D$ and both $2\bmod4$. For any two admissible starts $a,a'$, choose $h_1$ to avoid $-a,-a'$ at all prime divisors at least 5, so both intermediate points are units. Independence for the two shorter steps proves it for $h$.

For shifts $h,k$ divisible by $D$, there exists $a$ with $a,a+h,a+h+k$ all units. At each prime at least 5 at most three residues are forbidden and at 2 and 3 we can take 1. Hence $C_{h+k}=C_h C_k$. This character on the subgroup of multiples of $D$ extends to a character of $\mathbb Z/n$ since $C_D$ is an $(n/D)$th root of unity. Translate the comparison word to remove that character. Now the unit ratios depend only on the residue modulo $D$.

If $D=2$, conjugation makes this common ratio $1$ or $-1$, removable by translation by $n/2$. Equation (5) aligns each remaining supported odd $l$ by writing $l=2a+j$ with $a,j$ units, possible by avoiding $0,l/2$ for $a$ locally at each odd prime.

### The remaining third-root ambiguity

If $D=6$, write $c$ for the common unit ratio at $1\bmod 3$ and $\bar c$ for the one at $-1\bmod 3$. For supported odd $l$, equation (5) with $l=2a+j$ and $a,j$ units gives $r_l=c$ or $\bar c$ according as $l\equiv 1$ or $-1\bmod3$. Indeed $a\equiv l$ and $j\equiv-l$ at 3, with the other prime choices as above. If any supported odd $l$ is divisible by 3, we may take $a,j$ both 1 or both $-1\bmod3$, giving $r_l=c^3=\bar c^3$. Thus $c^6=1$.

Otherwise write $N=n/2$ and $d_s=u_s-u_{s+N}$. Its nonzero Fourier coefficients are twice those of the word at odd indices. The three entries at $s,s+n/3,s+2n/3$ sum to zero because all odd frequencies divisible by 3 vanish. At least one triple is nonzero since $f_1\ne0$. Its entries are a permutation of $(-1,0,1)$. With $\omega=e^{2\pi i/3}$, the number
$$d_s+\omega^{-1}d_{s+n/3}+\omega^{-2}d_{s+2n/3}$$
selects only frequencies $1\bmod3$. It is nonzero and the comparison profile multiplies it by $c$. The six permutations yield numbers differing by sixth roots of unity, since cyclic permutation and sign reversal generate the six cases. Again $c^6=1$. This step uses binarity.

A shift by a multiple of $n/6$ now removes the remaining unit ratios. Equation (5) aligns all supported odd indices. When $f_2\ne0$, (6) also aligns every supported even index since every even residue is a sum of units. This proves Theorem A(3). If $u_{j+n/2}=1-u_j$, all even coefficients apart from the mean vanish, proving Theorem A(4).

## 6. The size of a remaining fibre

For even $n$ with $f_1\ne0$, align the odd coefficients as just proved. For each supported even $l$ choose a decomposition $l=i+j$ into two units. Applying Lemma 1 to the aligned words at $b=1$ leaves two global orientation choices for the list. By Galois action the same choice holds at every unit. In the direct case we obtain $f'_l=f_l$ for all $l$, writing $f'$ for the aligned comparison transform. In the conjugated case the triangle $f_i f_j\bar f_l$ must be conjugated, giving
$$
 f'_l=\frac{f_i f_j}{\overline{f_i f_j}}\,\bar f_l .\tag{7}
$$
This is at most one other candidate. Inconsistency between decompositions, nonbinary inverse transform or disagreement with any further spectral constraint discards it. This proves Theorem B. In particular, in the entire class of even binary words with $f_1\ne0$, the argument leaves at most one possible partner for each bracelet and does not assert such a partner exists.


For binary profiles Lemma 1 also holds at **every supported even** $b$ when $n$ is even. In the proof the only obstacle is a zero of an individual weight $X+a^2-2$. But $\sum_{d\ne0,b}p_d=(1-2f_0)f_b$ by binarity, so
$$
 \operatorname{Im}\sum_{d\ne0,b}\frac{(X_d+a^2-2)p_d\bar f_b}{y-X_d}
 =
 (y+a^2-2)\operatorname{Im}\sum_{d\ne0,b}\frac{p_d\bar f_b}{y-X_d}.
$$
Divide by the common polynomial before taking residues. Here $X_d$ denotes $c_d$ at the paired specialization. This extension also allows the following useful refinements.

* In a binary word, if the supported frequencies lie in the subgroup of multiples of $g\mid n$ and $f_g\ne0$, the preceding inverse theorems apply at the effective length $n/g$. For odd effective length the proof uses Lemma 1 directly, as in Section 3. For even effective length one uses that lemma at $g$ if $f_{2g}\ne0$ and Lemma 2 at $2g$ otherwise. The relevant odd multiples of $g$ form one residue class modulo $2g$. Fourier inversion reduces to the binary repetition block. Effective lengths one and two follow from mean and magnitudes. In particular **every binary word of length a power of two has at most two possible dihedral classes**.
* For odd lengths one can combine the averaged profiles of Section 3. Let $\mathcal D$ consist of the minimal elements under divisibility among the gcds of supported nonconstant frequencies with $n$. Every supported frequency is a multiple of some $d\in\mathcal D$. If the projection on each pairwise common period $\gcd(n/d,n/e)$, $d\ne e$ in $\mathcal D$, has no nonidentity translation symmetry and no translated reflection symmetry at all (excluding a common period of one), all projections align uniquely up to a common dihedral action. Indeed, two choices of dihedral actions on the profiles of lengths $n/d,n/e$ must coincide on the common period by averaging. The signs are therefore the same and the shifts agree modulo every pairwise gcd. The generalized Chinese remainder theorem gives a common shift. This proves uniqueness by Fourier inversion. A constant profile is immediate.


## 7. Resolving the prime-cube examples

Let $n=p^3$ for a prime $p\ge5$ and $(s,t)=(1,2)$, or $(s,t)=(2,4)$ if $p\ge11$. On $\mathbb Z/n$ consider the two sets of ones
$$
 A\cup B\cup D_\pm,\qquad
 A=\{jp:|j|\le(p-1)/2\},\quad
 B=\{i:i\bmod p^2\in\{s,p-s\}\},\quad
 D_\pm=\{i:i\equiv\pm t\bmod p\}.
$$
At unit frequencies only $A$ contributes a real nonzero centred geometric sum. At nonzero frequencies divisible by $p$ but not $p^2$ only $B$ contributes, a nonzero real multiple of $e^{-\pi i p j/n}$ at frequency $j$ since $B$ is invariant under $i\mapsto p-i$. At nonzero multiples of $p^2$, $A$ and $B$ have real coefficients and the $D_\pm$ coefficients are nonreal conjugates. These facts follow directly by summing over the indicated classes.

Consequently the words agree in the mean, magnitudes and all real products $f_a^k f_b\bar f_{ka+b}$ for $k=1,2$, where agreement of a real product means agreement of its real part. Indeed on multiples of $p$ the change is precisely reflection about $p/2$. A displayed product involving a unit and a changed coefficient involves only real unit factors besides coefficients that are conjugated, since $p\nmid k$.

The more general fourth-order data in Section 3 distinguish them. Take $b=1$, $d=p$, $e=p^2$. The real inner product of $p_d=f_p f_{1-p}$ and $p_e=f_{p^2} f_{1-p^2}$ changes, since both have nonzero imaginary part and exactly one is conjugated. Lemma 1 determines that inner product by division by $|f_1|^2$. This gives an explicit separating statistic for the entire family.

## 8. A genuine obstruction for uniform springs

The affine spring contrast matters. Here is a different infinite family showing exactly equal **full Bloch spectra at all phases** if one varies the masses but keeps the spring constants independent of species. The construction works simultaneously for every choice of the uniform stiffness at each interaction distance, even with additional finite-range springs.

**Proposition.** Let $n=m_0 L$, $L\ge3$, and let $a$ be a nonconstant binary word of length $m_0$ with no translated reflection symmetry. Define $u^\pm$ by setting
$$
 u^\pm_{jL}=a_j,\qquad
 u^\pm_i=\mathbf 1_{\{i\equiv\pm1\bmod L\}}\quad(L\nmid i).
$$
The words are inequivalent and are isospectral for every mass law $m_i=m+v u_i$ and every choice of species-independent springs as described above.

**Proof.** The only nonconstant column by residue modulo $L$ is column zero. A dihedral equivalence must preserve this column. A translation then cannot exchange the two constant columns $\pm1$, and a translated reflection would induce a forbidden reflection on $a$.

First set the variable column to zero and denote the two resulting pencils by $B_\pm=K_\theta-\xi M_\pm^{(0)}$, where $\xi$ is a free spectral variable. They have period $L$. Decompose the cell into the $m_0$ Bloch sectors for shifting by $L$, with multipliers $t$ satisfying $t^{m_0}=e^{i\theta}$. On each length-$L$ sector, reflection sends the plus pencil at $t^{-1}$ to the minus pencil at $t$, preserving the coordinate at site zero. Transposing the plus pencil at $t$ gives the plus pencil at $t^{-1}$. Therefore in each sector the determinants agree and the inverse entries at $(0,0)$ agree wherever the inverses exist.

Let $J$ inject a vector on the variable column into the full cell. The matrices $J^* B_\pm^{-1}J$ are diagonal in the same basis of column Bloch modes, with eigenvalues the inverse entries just identified. Hence the compressed inverses are equal. Restoring the column, the determinant lemma gives
$$
 \det(B_\pm-\xi v J\operatorname{diag}(a)J^*)
 =
 \det B_\pm\,\det(I-\xi v\operatorname{diag}(a)J^*B_\pm^{-1}J).
$$
The right hand sides agree, initially for generic $\xi$ and then identically by polynomiality. This proves full spectral agreement for every phase. For example a fixed asymmetric column and arbitrary $L$ give infinitely many lengths.

### Even the full real fourth moment can fail

Take $m_0=16$ and set $2a_j-1$ equal to $(1,1,1,1,1,-1,1,1)$ on the first eight positions and its negative on the next eight. The column has no translated reflection symmetry, as can be checked over its 16 possible axes. It has fundamental period 16 by antiperiodicity across eight positions. The two words in the proposition have equal reflection-averaged translation-invariant moments through order four, **even when all real Fourier products of these orders with total frequency zero are included**.

Indeed write $f_j$ for the transform at length $16L$. At odd $j$ it is the same for both words and depends only on $j\bmod16$, by the variable column. At even $j$ it vanishes unless $16\mid j$, by the sign antiperiodicity. At multiples of 16 the two coefficients are conjugates. In a product of total frequency zero with at most four factors there are zero, two or four odd indices. With two, their sum is divisible by 16 whenever the product is nonzero, so those two factors are conjugates of one another. The zero-odd and four-odd cases are immediate. This proves the assertion. The unit coefficient is nonzero since otherwise the column of length 16 would have period dividing eight by Galois conjugacy.

For this family the full affine determinant agrees through total degree four in $(v,\lambda)$ for every $m,k,\theta$. Indeed in the Fourier expansion of Section 2 each permutation term of degree $q$ contains $q$ Fourier factors of total frequency zero. For real parameters and a physical phase, reversing each cycle conjugates the product and preserves the real edge weights. Thus these terms sum using only the real parts just considered. The mass polynomials are identical because the two words have the same number of ones. Consequently the normalized response also agrees through fourth order at any $m>0$. These words realize both alternatives left open by the low-order information in Theorem B.

### The first separating order

**Theorem C (integer certificate).** For the specific 16-site column above, fix $m=16$, $k=4$ and put $(v,\lambda)=(12s,3s)$. At every integer spacing $L\ge3$ and every physical phase $-2\le h\le2$ the two responses satisfy
$$
 F_+(h;s)-F_-(h;s)=c_L(h)s^5+O_L(s^6),\qquad c_L(h)\ne0.
$$
The same two responses differ at the single setting $s=1$. Both the fifth coefficient and the difference at $s=1$ are positive for $L=3$ and negative for every $L\ge4$. This statement concerns the two specified profiles at each length. It gives no uniform lower bound on experimental signal size.

**Transfer formula.** Write $\ell_i=k+\lambda(u_{i-1}+u_i)$ and $r_i=k+\lambda(u_i+u_{i+1})$. At site $i$ the equation $(K-M)x=0$ advances the state $(x_{i+1},x_i,x_{i-1},x_{i-2})^{\mathsf T}$ by a matrix with first row
$$
 (-r_i,\ 2+\ell_i+r_i-m-vu_i,\ -\ell_i,\ -1)
$$
and remaining rows the first three coordinate rows. Let $P$ be the product over the cell with later factors on the left. For even $n=16L$,
$$
 \det(P-ZI)=Z^2\det(K_\theta-M),\qquad Z=e^{i\theta}. \tag{8}
$$
To see this, take the $n$ recurrence equations on indices $0$ through $n-1$ and four equations equating the final state to $Z$ times the initial state. There are $n+4$ unknowns $x_{-2},\ldots,x_{n+1}$. Eliminating the four exterior unknowns by the boundary equations has pivot product $Z^2$ up to sign and leaves the physical matrix. Eliminating instead the $n$ successive new displacements by the recurrence uses unit pivots up to sign and leaves $P-ZI$. Both sides of (8) have leading coefficient one in $Z$ by Section 2, fixing the sign.

Let $D_L(h;s)$ be the difference of the two **unnormalized** determinants, the value for $u^+$ less the value for $u^-$. Section 2 shows it is affine in $h$ because the quadratic terms cancel. It suffices to prove the asserted signs at $h=2,-2$, where $D_L$ is the difference of $\det(P-ZI)$ for $Z=1,-1$ respectively. Dividing by the common mass product preserves the difference sign at $s=1$. It divides the fifth coefficient by $16^{16L}$ since all lower differences vanish.

**Polynomial dependence on the spacing.** At $s=0$ the transfer matrix $T$ has first row $(-4,-6,-4,-1)$, so $(T+I)^4=0$ by its characteristic polynomial. For integers $g\ge0$,
$$
 T^g=(-1)^g\sum_{j=0}^3\binom gj(-T-I)^j. \tag{9}
$$
When $L\ge4$ each adjacent pair $(a_j,1)$ in the plus word or $(1,a_j)$ in the minus word is flanked by at least two zeros on each side. The four potentially nonconstant transfer steps are the interior triples in $(0,0,a_j,1,0,0)$ or $(0,0,1,a_j,0,0)$. The remaining $L-4$ steps per block have transfer matrix $T$. Choose the start of the cell just before the first four-step block. Cyclic permutation of factors preserves the characteristic polynomial of the product.

For the full value at $s=1$, the 16 gaps in (9) contribute no net sign and give degree at most $48$ in $L$ for each entry of $P$. Thus $D_L(h;1)$ has degree at most $192$ in $L$ at either endpoint.

For the fifth coefficient a smaller degree bound is available. Each step has the form $T+sY_i$. The $64$ possible positions of the matrices $Y_i$ occupy four fixed offsets per block. For $[s^q]P$ choose exactly $q$ of these positions. The remaining steps form $q+1$ stretches of $T$, including the possibly empty end stretches. Each length is affine in $L$, their sum is $16L-q$, and the total sign in (9) is $(-1)^q$. Hence $[s^q]P$ has degree at most $3(q+1)$ in $L$. In any term of $[s^5]\det(P-ZI)$ the four selected orders sum to five. It follows that $[s^5]D_L(h;s)$ has degree at most $3(5+4)=27$ in $L$.

**Integer calculation.** For a polynomial $Q$ of degree at most $b$, its $b+1$ consecutive values starting at 4 give the expansion
$$
 Q(L)=\sum_{j=0}^b\Delta^j Q(4)\binom{L-4}{j},
 \qquad \Delta Q(L)=Q(L+1)-Q(L).
$$
The script `fifth.py` forms the original words and multiplies the transfer matrices site by site. For the fifth coefficient it works in $\mathbb Z[s]/(s^6)$ and expands each four-by-four determinant over the 24 signed permutations. For $s=1$ it uses ordinary integers. It obtains the following signs at **each** of the two phases.

| Quantity | Direct evaluation at $L=3$ | Evaluated spacings for interpolation | Negative differences at 4 | Zero differences at 4 |
|---|---|---|---|---|
| $[s^5]D_L(h;s)$ | positive | 4 through 31 | orders 0 through 12 | orders 13 through 27 |
| $D_L(h;1)$ | positive | 4 through 196 | orders 0 through 54 | orders 55 through 192 |

For example the two fifth coefficients at spacing 3 are $258203506802688$ at $h=2$ and $267042444012288$ at $h=-2$. At spacing 4 they are $-3322484745043968$ and $-3435046945947648$. All binomial factors in the expansion are nonnegative at integer $L\ge4$ and the order-zero factor is one. The finite sign checks and degree bounds therefore prove negativity at every such spacing. A linear function whose endpoint values have the same strict sign retains that sign throughout $[-2,2]$. This proves Theorem C.

### Independent certificate for separation

The original verification remains available in `lift.py`. It checks a different specialization $k=-4$, $m=0$, $v=\lambda=1$ and the antiperiodic determinant. Although the normalized quantity is undefined there, the unnormalized determinants are polynomials and the mass products agree identically, so unequal values suffice to distinguish the two sweeps.

At this specialization the constant transfer matrix has first row $(4,-6,4,-1)$ and $(T-I)^4=0$. As above the determinant difference at $t=L-4\ge0$ has degree at most 192. The script builds the products in blocks, evaluates that difference for $t=0,\ldots,192$ and obtains degree 51. It checks nonvanishing at $0\le t\le6$ and shifts the forward differences seven times by $\Delta^j D(t+1)=\Delta^jD(t)+\Delta^{j+1}D(t)$. All 52 differences of orders zero through 51 at $t=7$ are strictly positive. Thus the expansion about 7 proves $D(t)>0$ at every integer $t\ge7$. For $L=3$ the original calculation uses the direct residue check in `check.py`. This second certificate proves separation of the sweeps, independently of the first separating order.

The uniform obstruction has another direct comparison with Theorem A. At every odd prime cube choose $L=p$ and $m_0=p^2$, with the ones of the column at $0,1,3$. The three cyclic gaps $1,2,m_0-3$ are distinct, excluding any translated reflection. These words have identical full spectra for all uniform springs and are separated in the affine family by Theorem A(2). This comparison is independent of the computer-assisted lift.

## 9. Reproduction, context and limitations

Run these commands in this directory with Python 3.9 or later. All three scripts use only the standard library.

```sh
python3 -B check.py
python3 -B fifth.py
python3 -B lift.py
```

The recorded outputs are in `check.txt`, `fifth.txt` and `lift.txt`. The integer calculations in `fifth.py` are part of the proof of Theorem C. The script also checks the transfer convention on each word by directly building the two physical matrices at spacings 3, 4 and 5. At each phase endpoint it compares the full value at $s=1$ and the coefficients of orders zero through five modulo 1,000,003. For this supplementary test, the physical determinant has degree at most $n$ in $s$ and is interpolated from its values at $0,1,\ldots,n$.

`check.py` tests 37,950 four-cycle expansions and the two rational kernel specializations at lengths through 25 by reduction in finite fields containing the requisite roots. It checks the elementary connectivity and decomposition arguments through 200. For the prime-cube examples it compares the old statistics and the separating inner product in split finite fields, omitting the common Fourier normalization. These are supplementary checks of analytic proofs. For the column pairs, it evaluates the actual matrices at antiperiodic phase with $m=13,v=24,k=5$, second stiffness 24, and $\lambda=0,26$. Common rescaling to second stiffness 1 preserves $F$. Distinct residues modulo $2^{61}-1$ certify distinct rational products. The independent certificate uses this $L=3$ separation and the integer forward-difference calculation in `lift.py`.

[Edidin and Katz](https://arxiv.org/abs/2408.09599) address generic recovery from reflection-invariant third moments. [Keleti and Kolountzakis](https://arxiv.org/abs/math/0603415) study cyclic subsets with oriented triple correlation. The latter data record orientation, which is lost here. The compressed inverse method of Section 8 is related to [isospectral reduction in graph theory](https://www.sciencedirect.com/science/article/pii/S0024379520300926). These connections give context for further priority and literature checks.

The results leave open unrestricted binary reconstruction in the affine model, including possible exceptional pairs when $f_1=0$ and the possible second candidate at even lengths when $f_2=0$. The estimates and the generic single-parameter statement are for exact data. Neither a uniform noise tolerance nor an efficient full decoder is asserted.


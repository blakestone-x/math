# An unmarked inverse theorem for periodic binary chains

**Proof draft, 27 December 2026.** These are proposed mathematical results for an ideal experiment. Literature priority, an independent proof audit and practical measurement stability are open.

## Main results

A cell of known length $n\ge3$ has profile $u\in\{0,1\}^n$. Write $M$ for the diagonal mass matrix and $K_\theta$ for the spring Laplacian at Bloch phase $\theta$. The $\omega_j^2$ are the eigenvalues of $M^{-1/2}K_\theta M^{-1/2}$, counted with multiplicity. The masses and spring stiffnesses are

$$m_i=m+v u_i,\qquad k_{i,i+1}=k+\lambda(u_i+u_{i+1}),\qquad k_{i,i+2}=1.$$

Use all forward bonds once per site with the Bloch convention $x_{j+n}=e^{i\theta}x_j$. The four scalar parameters vary over a common positive open set. **No site is marked.** The law uses just an affine nearest spring contrast. It is sufficient for the larger family with three independently variable nearest spring constants.

Two profiles agree spectrally if the scalar

$$F(2\cos\theta)=\prod_{j=1}^n(\omega_j^2(\theta)-1)$$

agrees throughout the parameter sweep at $\theta=0,\pi$. Agreement of full spectra is stronger. The conclusions below are up to translation and reversal, with species labels fixed.

1. **All semiprime periods.** For every $n=pq$ with primes $p,q$ allowing $p=q$, agreement implies equivalence for every binary cell. The same holds for prime periods.
2. **A sufficient condition at every length.** Write $\zeta=e^{2\pi i/n}$ and $f_a=n^{-1}\sum_j u_j\zeta^{-aj}$. Suppose
   $$
   \operatorname{Im}(f_1^2\overline{f_2})\ne0.
   $$
   For odd lengths this suffices. For even lengths additionally require $f_3\ne0$ if $3\mid n$ and $f_4\ne0$ if $4\mid n$. These few conditions suffice even for rational profiles, with all remaining zeros allowed. There is no condition on the transform of adjacent products.
3. **Almost all words, uniformly in length.** If the bits are independent fair coin flips, the probability that the word admits any inequivalent binary spectral match is at most
   $$
   \begin{cases}
   n\,2^{-\varphi(n)/2},&n\text{ odd},\\
   2^{-\varphi(n/2)}+2(7/8)^{(\varphi(n)-1)/2}
   +\mathbf1_{3\mid n}2^{-\varphi(n/3)}
   +\mathbf1_{4\mid n}2^{-\varphi(n/4)},&n\text{ even}.
   \end{cases}
   $$
   Terms with a false indicator are omitted. Here $\varphi$ denotes Euler's totient. Cap the bound at 1. This is a bound on the fraction of labeled words. It decays as $\exp(-\Omega(\varphi(n)))$ and hence faster than every power of $1/n$. It does not prove the absence of exceptional pairs at unrestricted composite periods.

For binary words there is also a single-setting consequence. For almost every common parameter setting, a single value of $F(\sqrt2)$ at $\theta=\pi/4$ separates all the indicated classes, simultaneously for all known lengths. It uses all the bands at this one phase. This is an exact-data statement. Estimating this product at finite precision may be difficult.

## 1. A fourth-order spectral invariant

Let $M,K_\theta$ be the mass and Bloch stiffness matrices. The determinant $\det(K_\theta-M)$ is $A+Bh+(-1)^n(h^2-2)$ with $h=2\cos\theta$. Indeed each term shifts every index by an integer of magnitude at most 2, and the total shift is $n$ times the winding number. The extreme winding 2 uses all positive length-2 shifts. Reversing phase transposes the matrix. The coefficient of $k^n$ in the normalized $F(-2)$ is $4/\det M$ by the unit antiperiodic nearest-neighbor Laplacian. Thus spectral agreement determines both the mass product and the full determinant as polynomial identities. For rational profiles, assume an identity of the normalized functions of the four parameters at $h=\sqrt2$. First compare the $k^n$ coefficients $(2-\sqrt2)/\det M$ to recover equality of the mass products. Clear the common denominator. Applying algebraic conjugation to the coefficients of this polynomial identity then gives the identity at $-\sqrt2$ as well. This again gives all phases. Distinct polynomials can agree only on a null set of parameter choices, which proves the stated generic consequence by countable union.

Here is the Fourier reduction including the lower-order steps for completeness. For $w^n=e^{i\theta}$ put $t_r=w\zeta^r$, $c_r=t_r+t_r^{-1}$, and set

$$
 k=-(x+y),\quad m=2k+4+xy,\quad V=-v .
$$

These substitutions are in polynomial identities. They need not be physical settings. In the Fourier basis $n^{-1/2}t_r^j$, the matrix has diagonal background $L$ and perturbation $P$ given by

$$L_{rr}=-(c_r-x)(c_r-y),\qquad
P_{rs}=(V+\lambda H_{rs}) f_{r-s},\qquad
H_{rs}=2+\zeta^{r-s}+\zeta^{s-r}-c_r-c_s.$$

The order-$d$ homogeneous part of the determinant divided by $\det L$ is

$$R_d=\sum_{|I|=d}\det P[I,I]\bigg/\prod_{r\in I}L_{rr}.$$

The first order determines the mean. At generic $w$ all $c_r$ are distinct. Multiply $R_2$ by $L_{aa} L_{bb}$ and set $x=c_a,y=c_b$. The surviving minor yields $|f_{a-b}|^2$. For $R_3$, set $\lambda=0$ and perform the same operation at $0,a$. The resulting difference of expressions for two profiles is

$$\sum_{l\ne0,a}\frac{E(0,a,l)}{-(c_l-c_0)(c_l-c_a)}=0,$$

where $E$ is the difference of the indicated cubic minors, independent of $w$. Induct on $j=2,\ldots,n-1$ for $0<a<j$. At $w^2=\zeta^{-j}$ the term $l=j$ has a simple pole. The only other possible pole is $l=j-a$, absent if $j=2a$ and otherwise already zero by induction after sorting. Therefore $E(0,a,j)=0$. Thus all real triple products

$$T(a,b)=\operatorname{Re}(f_a f_b\bar f_{a+b})$$

agree. Repeated indices follow from the mean and magnitudes. In particular at any phase all triangular contributions to higher principal minors agree, because each edge is weighted by a real factor.

**Parallelogram lemma.** The spectra also determine

$$Q(a,b)=\operatorname{Re}(f_a^2 f_b \bar f_{2a+b})$$

for *all* residues $a,b$. To see this, use four mode indices $0,a,s,a+s$ with $s=a+b$. First suppose all four are distinct. Choose $w^2=\zeta^{-(a+s)}$. The cosine values then coincide in two pairs $c_0=c_{a+s}$ and $c_a=c_s$, with different values for the two pairs, and no other modes share either value. Multiply $R_4$ by all four corresponding $L$ factors, cancel common factors termwise, and set $x=c_0,y=c_a$. This isolates the four-row determinant.

Diagonal, pair and triangle contributions are known. One undirected four-cycle uses each of the two opposite edge differences with its negative and contributes only known magnitudes. The other two undirected four-cycles both use the two diagonals of the parallelogram. Divide out their common nonzero polynomial $(V+\lambda H_{0,a+s})(V+\lambda H_{a,s})$. Up to a common factor the remaining unknowns multiply

$$
(V+\lambda H_{0a})^2,\qquad (V+\lambda H_{0s})^2.
$$

These are linearly independent since $H_{0a}-H_{0s}=2\cos(2\pi a/n)-2\cos(2\pi s/n)\ne0$ by distinctness. The first cycle $0,a,s,a+s,0$ yields exactly $Q(a,b)$ by taking real parts. If the four indices were not distinct then one of $a,b,a+b,2a+b$ is zero. Each such product reduces to the lower-order data. This proves the lemma.



## 2. A complex relation and a rigidity argument

Write $f'_j$ for a second profile with the same data and $r_j=f'_j/f_j$ at nonzero frequencies of the transform. All these ratios have modulus one. For rational profiles, a unit $a$ modulo $n$ acts by the automorphism $\sigma_a(\zeta)=\zeta^a$ of $K=\mathbb Q(\zeta)$, taking $f_j$ to $f_{aj}$ and commuting with complex conjugation. The orbits consist of the indices with each prescribed gcd with $n$, by lifting units or the Chinese remainder theorem.

Suppose $C=f_1^2\bar f_2$ is nonreal. Its magnitude and real part are known. Reflect the second profile if necessary to have $C'=C$. Writing $r=r_1$ gives $r_2=r^2$. For every unit $a$ the number $f_a^2\bar f_{2a}$ is also nonreal since it is a Galois conjugate, and $r_{2a}=r_a^2=(\sigma_a r)^2$. Now $T(2a,b)$ and $Q(a,b)$ give independent real projections of $f_b\bar f_{2a+b}$ with coefficients $f_{2a}$ and $f_a^2$. For the second profile both coefficients acquire the same phase $r_a^2$. Thus
$$r_{2a+b}=r_a^2 r_b \tag{1}$$
whenever $a$ is a unit and both other ratios are defined.

**The phase $r$ is an $n$th root of unity.** For odd $n$, $\sigma_2 r=r^2$, so iteration gives $r$ finite odd order. More generally a root of unity in $K$ of order $d$ has $d\mid n$ when $n$ is even or $d$ is odd. Indeed adjoining it yields the cyclotomic field of order $\operatorname{lcm}(n,d)$, whose degree cannot stay $\varphi(n)$ for a proper multiple under these hypotheses.

For even $n$, $f_3\ne0$ either by hypothesis or by the unit orbit. By (1), $r_3=r^3$. Pick a unit $t$ such that $3+2t$ and $3+2t^2$ are both units. Use $t=1$ locally at 2 and 3, $t=2$ at 5, and avoid at most four forbidden roots at each larger prime, then apply the Chinese remainder theorem. Equation (1) yields
$$\sigma_{3+2a}r=r^3(\sigma_a r)^2,\qquad a=t,t^2.$$

Here is why this forces finite order. Take the finitely generated multiplicative group generated by the conjugates of $r$. Quotient by torsion and tensor with $\mathbb R$. The Galois group acts by isometries for an inner product averaged over this finite group. If the image $x$ of $r$ is nonzero, then
$$3x=\sigma_{3+2a}x-2\sigma_a x.$$
Equality holds in the triangle inequality, forcing $\sigma_a x=-x$ for both $a=t$ and $a=t^2$. This contradicts $\sigma_{t^2}=\sigma_t^2$. Thus $r$ has finite order, hence order dividing $n$.

Translate the second profile to arrange $r=1$. Every unit and twice every unit now has ratio one. To reach a supported index $l$, write $l=2a+b$ with $a$ a unit and $b$ already aligned and supported. At every odd prime divisor of $n$, choose $a$ avoiding zero and $l/2$ locally, so $b$ avoids that prime. For odd $n$ this suffices. For even $n$ choose $a$ odd. If $l$ is odd then $b$ is a unit. If $l$ is even, then $\gcd(b,n)=2$ provided $4\nmid n$ or $4\mid l$. The remaining case has $4\mid n$ and $l\equiv2\bmod 4$. Here $f_4\ne0$ and (1) gives $r_4=r_1^2r_2=1$, so the orbit of gcd 4 is aligned and supported. Choose $a\equiv l/2-2\bmod4$ so $\gcd(b,n)=4$. All choices are compatible by the Chinese remainder theorem. Applying (1) proves the sufficient condition.

## 3. A uniform bound for binary words

A rational affine subspace of codimension $d$ in $\mathbb Q^s$ contains at most $2^{s-d}$ points of a binary cube, by projecting onto free coordinates. The argument also applies to a product of two-point sets. The rational linear map $u\mapsto f_j$ is onto $\mathbb Q(\zeta^j)$, so
$$\Pr(f_j=0)\le2^{-\varphi(n/\gcd(n,j))}.$$

For odd $n$, when $f_1\ne0$ and $C$ is real, the quotient $\delta=f_1/\bar f_1$ satisfies $\sigma_2\delta=\delta^2$, hence $\delta=\zeta^d$ as above. The exceptional set including $f_1=0$ lies in the union of the $n$ conditions $f_1=\zeta^d\bar f_1$. For each one, its image in $K$ lies on a line through the origin in $\mathbb C$. The intersection of any such line with $K$ has rational dimension at most $\varphi(n)/2$, since multiplication by $\zeta$ sends it to a disjoint subspace except at zero. The cube bound gives the claim.

For even $n$, set $N=n/2$. Condition on the sums $X_j=u_j+u_{j+N}$ for $0\le j<N$. The value of $f_2$ is then fixed. Charge $f_2=0$ separately. Otherwise the event $C$ real puts $f_1$ on one of two perpendicular lines through zero. We have
$$nf_1=\sum_{j<N}(u_j-u_{j+N})\zeta^{-j}.$$
The active indices with $X_j=1$ supply independent fair signs and the others supply zero. Write $D=\varphi(n)\le N$. Further condition on all signs beyond the first $D$ indices. Among the first $D$ let $A$ be the number active and $B$ the number of adjacent pairs both active, counted on the linear interval without wrap. Let $V$ be the rational span of the active powers there. They form part of a power basis, so $\dim V=A$. Since each active adjacent pair contributes an independent element of $V\cap\zeta V$, we have $\dim(V+\zeta V)\le2A-B$. For either fixed line $L$, the subspace $W=V\cap L$ satisfies
$$2\dim W=\dim(W+\zeta W)\le 2A-B.$$
Consequently the signs hitting the specified line obey an affine restriction of codimension at least $B/2$ if any such signs exist. Conditional probability is at most $2\cdot2^{-B/2}$ for the two lines together.

Split $B=B_0+B_1$ by parity of the starting index. Before conditioning, the pairs within each parity are disjoint and each is active with probability $1/4$. Cauchy–Schwarz gives
$$\mathbb E[2^{-B/2}]\le \sqrt{\mathbb E[2^{-B_0}]\mathbb E[2^{-B_1}]}=(7/8)^{(D-1)/2}.$$
Adding the zero events for frequencies 2, 3 and 4 as indicated proves the even bound. Finally $\varphi(n/j)\ge\varphi(n)/j$ for $j\mid n$, and $\varphi(n)\ge\sqrt{n/2}$ follows prime power by prime power.


## 4. All prime and semiprime lengths

Three elementary observations will be useful.

* The mean and magnitudes give every cyclic autocorrelation by inverse Fourier transformation. For a binary word this determines the multiset of shorter pairwise circular distances among ones. If there are at most three ones this suffices up to dihedral symmetry. For three points, the three positive cyclic gaps sum to $n$ and their order is immaterial up to rotation and reflection. If all gaps are at most $n/2$, the distances are the gaps. Otherwise the distances sum to less than $n$ and the largest is the sum of the other two. Replace that largest distance by its complement to $n$ to recover the gaps. The same argument applies to zeros by complementing both profiles. In particular this handles $n=4,6$.
* Restricting to the frequency subgroup of order $d\mid n$ gives the Fourier transform of the rational profile of length $d$ obtained by averaging in each residue class modulo $d$. If no other frequency is supported, the original is precisely the repetition of this profile by Fourier inversion.
* For an odd prime $p$, the mean, magnitudes and $T$ suffice for any rational profile. If $f_1=0$, all nonconstant frequencies vanish. Otherwise $f_2\ne0$ and after a possible reflection $C'=C$, including when $C$ is real. Then $\sigma_2 r=r^2$, so a translation aligns all unit frequencies as in Section 2.

### Odd semiprimes

Let $n=pq$ be odd, allowing $p=q$. If $f_1=0$, every unit frequency vanishes. For $p=q$ only the subgroup of order $p$ remains. For distinct primes, the two remaining subgroups have orders $p,q$. By Fourier inversion and the Chinese remainder theorem the word is a sum $U(i\bmod p)+V(i\bmod q)$ of real functions. All pairs of arguments occur. If both functions vary, the sum takes at least three values, impossible in the binary case. Thus only one subgroup is needed, and the same subgroup suffices for the comparison word by equal magnitudes. The prime result applies.

Suppose $f_1\ne0$. As in the prime case align every unit by reflection and translation. If $C$ is nonreal the conclusion already follows from Section 2. Otherwise $\delta=f_1/\bar f_1=\zeta^d$ as in Section 3. Translate both words by the same integer to make $f_1$ real, using invertibility of 2 modulo $n$. Now all unit coefficients are real and nonzero. Each $l$ is a sum of two units $a,b$ by avoiding $0,l$ locally at each odd prime. Thus $T(a,b)$ gives $\operatorname{Re} f_l$. Each remaining gcd orbit agrees either directly or after conjugation, by magnitudes and Galois action. For $p=q$ there is only one nonconstant orbit left and overall reflection suffices. For distinct primes, if both $f_p$ and $f_q$ are nonreal, $p+q$ is a unit and $T(p,q)$ fixes the product of the two nonzero imaginary parts. Thus the choices are tied. If at most one is nonreal, reflection again suffices.

### Twice an odd prime

Let $n=2p$, $p\ge5$ prime. If $f_1=0$ the same argument with two subgroups reduces the binary case to lengths 2 or $p$. Length 2 is immediate from the mean and magnitude. Suppose $f_1\ne0$. Then 3 is a unit. Use $Q(1,1)$ and magnitudes to align $f_1^3\bar f_3$ by a possible reflection. Thus $\sigma_3r=r^3$. Iteration gives finite order, hence order dividing $n$ since $n$ is even. Translate to align all unit frequencies.

First suppose $\delta=f_1/\bar f_1$ is not an $n$th root. Then $f_1^2$ and $f_3\bar f_1$ are linearly independent over the reals. Otherwise $\delta^3=\sigma_3\delta$ would force finite order again. The projections $T(1,1)$ and $T(3,-1)$ align $f_2$, hence the entire orbit of gcd 2. The coefficient $f_p$ is real, so $Q(1,p)$ determines it provided $\operatorname{Re}(f_1^2\bar f_{p+2})\ne0$. Here $p+2$ is a unit. Vanishing of that real part would give $\sigma_{p+2}\delta=-\delta^2$, which forces finite order by iterating the squared relation on $\delta^2$. This proves the case.

Finally suppose $\delta=\zeta^d$. For integer $j$ introduce centred coefficients
$$g_j=e^{-\pi i d j/n} f_j.$$
Use integer lifts consistently in products, so their phases cancel in $T,Q$ even if $g_{j+n}=-g_j$. All units have real nonzero $g_j$ by Galois action on $f_1=\zeta^d\bar f_1$. The transformation $f_j\mapsto\zeta^{dj}\bar f_j$ is a translated reflection acting as conjugation on $g_j$. Whether $g_j$ is real is constant on each gcd orbit because this tests $f_j=\zeta^{dj}\bar f_j$.

Now $T(1,1)$ fixes the real part of $g_2$. Apply that translated reflection if needed to align $g_2$, hence the entire gcd-2 orbit by Galois action on the original coefficients. If $d$ is even, $g_p$ is real and $Q(1,p)$ fixes it since $g_1,g_{p+2}$ are real nonzero. If $d$ is odd, $g_p$ is purely imaginary. When $g_2$ is nonreal so is $g_{p-1}$, and $T(1,p-1)$ fixes $g_p$. When $g_2$ is real, translated reflection can change the sign of $g_p$ while fixing all other coefficients. This completes the proof.


## 5. Why these invariants cannot settle the whole problem

There is an infinite obstruction to reconstructing from the mean, magnitudes, $T$ and $Q$ alone, even for primitive binary words. **This is not a counterexample to spectral uniqueness.** It shows that more information must be extracted for a general proof based on such invariants.

Let $p\ge5$ be prime, $n=p^3$. Put $(s,t)=(1,2)$, or $(s,t)=(2,4)$ when $p\ge11$. Construct two words whose sets of ones are
$$
A\cup B\cup D_\pm,\qquad
A=\{jp: |j|\le(p-1)/2\},\quad
B=\{i:i\bmod p^2\in\{s,p-s\}\},\quad
D_\pm=\{i:i\equiv\pm t\bmod p\}.
$$
All indices are read modulo $n$. The three pieces are disjoint. For the second choice $(2,4)$ there are no consecutive ones, so any extra Fourier channel formed from adjacent products $u_i u_{i+1}$ is identically zero.

Partition the nonconstant frequencies into three layers.

1. At every unit only $A$ contributes. Its contribution is real, nonzero and identical for the two words. Indeed the sum is a centred geometric sum of length $p$ with ratio of order $p^2$.
2. At $j$ divisible by $p$ but not $p^2$, $A$ sums to zero and $D_\pm$ contributes zero. Only $B$ contributes. Since $B$ is invariant under $i\mapsto p-i$, its coefficient is a real number times $\exp(-\pi i p j/n)$. In particular $f_p$ is nonreal and nonzero, since the two phasors from the two classes cannot cancel at odd order.
3. At nonzero multiples of $p^2$, $A$ and $B$ contribute real numbers and $D_\pm$ gives conjugate nonreal contributions. Thus the full coefficient is conjugated between words.

The means agree. The unit at frequency 1 forces full period and rules out any nontrivial translation between the words, even after reflection. The third layer rules out equality and the second layer rules out reflection.

For products with all frequencies multiples of $p$, changing words is equivalent on those coefficients to the translated reflection about $p/2$, namely $f_j\mapsto\zeta^{-pj}\bar f_j$. All real products of total frequency zero are thus preserved on this subgroup. For a product $f_a^k f_b\bar f_{ka+b}$ with $k=1,2$ that includes a unit and a changed third-layer coefficient, the other coefficients are real or themselves in the third layer. In fact if $a$ is a unit, at most one of $b,ka+b$ is a nonunit, since $p$ is odd. If $a$ is a nonunit and the product contains a unit, both $b,ka+b$ are units. Thus taking the real part removes the change. This proves equality of both $T$ and $Q$ everywhere.

A missing fourth-order statistic can be seen explicitly. The real part of
$$f_1 f_{-1-p-p^2} f_p f_{p^2}$$
distinguishes the two words, since the first two factors are real and nonzero and the imaginary parts of the last two are nonzero with exactly one changing sign. The parallelogram lemma does not isolate that general product.

## 6. Checks and limitations

Run `python3 check.py` in this directory with standard Python 3.9 or newer. The output is recorded in `check.txt`. It tests the arithmetic choices in Section 2 for $3\le n\le250$, and checks the paired-mode specialization and the signs and weights of both four-cycle terms by reducing a test profile in a finite field containing the required roots of unity, for every nondegenerate pair at lengths 4 through 25. These tests supplement the proofs. They do not certify a symbolic identity by themselves.

As a separate check the program directly evaluates the antiperiodic scalar at $m=13$, $v=24$, $k=5$, $\lambda=26$, second spring 24, equivalent by common rescaling to the model with second spring 1. Distinct residues modulo $2^{61}-1$ prove distinct rational values. Every binary bracelet through length 15 in the stated range is separated at this setting. So are the two examples in Section 5 at $p=5$, where the residues are $1718490294588444890$ and $139397662303011349$. The same spectral setting also separates the two examples for $p=7$ and the examples with no adjacent ones at $p=11$, of length 1331. These computations demonstrate additional spectral information beyond these particular recovered invariants.

The general unmarked binary question with three or more prime factors counted with multiplicity remains unresolved here. The proof does not provide a stable reconstruction algorithm from a single noisy measurement.


## Related work

[Edidin and Katz](https://arxiv.org/abs/2408.09599) prove a generic recovery theorem for real signals with the reflection-invariant bispectrum. Genericity over a real vector space cannot by itself guarantee recovery on a finite binary cube. [Keleti and Kolountzakis](https://arxiv.org/abs/math/0603415) treat reconstruction of cyclic subsets from their oriented triple correlations and give a random-subset bound. The present data lose orientation and include a specific selection of fourth-order real products. These sources give context and do not establish priority for the arguments here.

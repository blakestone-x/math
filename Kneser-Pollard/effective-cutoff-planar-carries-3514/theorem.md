# An effective cutoff for the exact planar no-carry maximum

**Abstract.** A planar digit system chooses one integer point per residue modulo \(b\mathbb Z^2\). Above a computable threshold in \(b\), the sharp number of ordered additions staying in the same system is
\[
  (21b^4-b^2+8c_b)/36,\qquad
  c_b=\begin{cases}0 & b\equiv0\pmod 3,\\ 1+b & b\equiv1\pmod3,\\1-b & b\equiv2\pmod3.\end{cases}
\]
We give a terminating, certifying algorithm for a valid threshold and the complete extremizer classification above it. The new ingredient is finite harmonic interpolation that preserves selected cubic Fourier correlations on a possibly disconnected compact subgroup with a surjective circle coordinate. A finite coefficient search, whose termination uses a degree-uniform inverse on the circle, replaces subsequence extraction; separate finite geometric and lattice estimates complete the argument.

**Theorem.** There is a specific certifying algorithm returning an integer \(b_0\) such that for every integer \(b\ge b_0\) the count above is the maximum of
\(N(X)=\#\{(x,y)\in X^2:x+y\in X\}\)
over complete planar residue systems \(X\). Equality holds exactly for
\(X=MD_b\), where \(M\) is an integer matrix with \(\gcd(\det M,b)=1\) and
\[
 D_b=\{(x,y)\in\mathbb Z^2:
       -b\le 2x-y<b,\quad -b<2y-x\le b,\quad-b<-x-y\le b\}.
\]
No arbitrary translation is part of the equality classification. The count of \(D_b\) itself is known exactly for every \(b\) from [3461], independent of this upper theorem.

The existence theorem and exact eventual formula were established in [3461]. The contribution here is effectivity: a reproducible algorithm for a cutoff, not a numerical value for \(b_0\), a feasible numerical bound, minimal cutoff, or a classification of small bases. The three-system optimization of [3465] is not included. The ingredients below are organized to locate separately each source of effectivity. The only qualitative stability constant used does not enter the returned cutoff; it proves a finite search terminates.

## Choosing the cutoff and proving the theorem

The appendices are part of the proof. Appendix A gives an effective disk comparison \(B(\epsilon_d)\); B constructs thresholds \(m_1(\epsilon)\), \((m_2(\eta),\varepsilon_2(\eta))\) for cyclic profiles; C makes the character selection effective by combining A and B; D gives an explicit post-character grid inverse; E is the local, finite shell exclusion.

1. Choose the rational \(t=10^{-100}\) and \(\Delta=t^{128}\). Run Appendix B with upper error \(\Delta/100\) and stability target \(\Delta/2\), obtaining \(m_1,m_2,\varepsilon_2\).
2. Choose \(M_*=1+\max\{4\cdot10000^3,m_1,m_2,\lceil t^{-128}\rceil\}\), and set \(\epsilon_d=10^{-6}/M_*^2\), \(\delta=\min(10^{-5},\varepsilon_2/4,\Delta/100)\). Calculate \(B(\epsilon_d)\) by Appendix A using \(M_*\) as the order threshold in Appendix C. Here \(M_*\) is an integer threshold, not a matrix.
3. As a wholly rational conservative choice, return
\[
 b_0=2+\max\{B(\epsilon_d),\,\lceil t^{-128}\rceil,\,10^{30},\,\lceil1/\delta\rceil\}.
\]
Every operation has a finite rational or certified interval implementation. Appendix B enumerates bounded-degree trigonometric coefficient grids with predetermined accuracy at each iteration, not digit systems or original bases. Its proof of strict slack ensures that exact comparisons do not hang: simply use enclosures at the given accuracy, test their bounds, and advance to the next iteration if the entire net is not certified.

For any \(b\ge b_0\), the exact count of a single \(D_b\) gives \(N(D_b)/b^4\ge7/12-b^{-2}\) by direct substitution. A maximizing integer score exists because attainable counts are a nonempty subset of \(\{0,\ldots,b^4\}\). For a maximizing \(X\), \(\delta\ge b^{-2}\) by step 3, so C produces a row profile with \(m>M_*\), all three defects at most \(\Delta\), and exactly the hypotheses of D. That inverse gives a matrix invertible modulo \(b\) with edit count at most \(100t b^2<10^{-30}b^2\). Appendix E forces every maximizer to be an integer invertible-modulo-\(b\) image of \(D_b\). Conversely such matrices are injective in the integer lattice and bijective on residues and preserve exact addition. Substituting [3461, §7] gives the formula.

## Prior work and exact scope

[DSS, §7](https://arxiv.org/pdf/1309.0434v1#page=13) and [Shao, §2.3](https://arxiv.org/pdf/1308.2247#page=6) are the motivating planar problem and additive-energy comparison. The exact public predecessors are [3449](https://github.com/blakestone-x/math/blob/91a0fd43f097cf2837b600c762ce1261d8bbc87a/Kneser-Pollard/sharp-unrestricted-continuous-carries-3449/theorem.md), [3455](https://github.com/blakestone-x/math/blob/3122aee93a7daa414bb3f7bd1fc1b6ff1b034999/Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md), [3460](https://github.com/blakestone-x/math/blob/84d68d13f830d0937eb456e90de13f65994f1949/Kneser-Pollard/asymptotic-rigidity-planar-discrete-carries-3460/theorem.md), and [3461](https://github.com/blakestone-x/math/blob/3aa0141ce231c0f634abd9e2f66e3fb45ba7cd91/Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/theorem.md). Their exact finite identities are used at those versions; none of their unknown asymptotic thresholds is used. The related [3465 theorem](https://github.com/blakestone-x/math/blob/c50481c7ff887a25974cd53909aec0f2bdd8c578/Kneser-Pollard/exact-eventual-mixed-planar-carries-3465/theorem.md) and [3468 continuous stability](https://github.com/blakestone-x/math/blob/d042b4c9150650cd8cd846446be9df11d8bd7fbf/Kneser-Pollard/sharp-quadratic-continuous-carries-stability-3468/theorem.md) are not prerequisites. The latter directly controls a continuous distance, not the unbounded-index integer grid in this theorem. Source and novelty checks: December 17, 2026. No claim of external review or priority beyond the items explicitly proved.


## Appendix A. Effective disk comparison for planar residue systems

**Lemma.** For rational \(0<\epsilon<1\) one can compute \(B(\epsilon)\) such that whenever \(b\ge B(\epsilon)\), \(Y\subset\mathbb Z^2\) has distinct residues modulo \(b\), and \(U,V,W\subset Y\), the number of solutions of \(u+v=w\) is at most
\[
             J(|U|,|V|,|W|)+\epsilon b^4,
\]
where \(J\) is the centered-disk triple integral. The bound here is not evaluated numerically.

### 1. Explicit additive decomposition

Put \(X=U\cup V\cup(-W)\), \(N=|X|\). Any vector arithmetic progression meets \(X\) in at most \(2b\), by distinct residues on each of \(Y,-Y\). If the lemma fails then \(N\ge\sqrt\epsilon\,b^2\) by the trivial triple bound \(N^2\), and \(N\le3b^2\). Put \(e=\epsilon/10\), so the excess exceeds \(e N^2\).

Use the standard energy \(E(A,B)=\sum_x r_{A-B}(x)^2\); the identical value is \(\sum r_{A+B}^2\). Take \(\eta=(e/12)^2\). Whenever the current leftover \(Z\) has \(E(Z,X)>\eta N^3\), Cauchy–Schwarz gives \(E(Z,Z)>\eta^2N^3\), since \(E(X,X)\le N^3\), and \(|Z|\ge\eta N\) since \(E(Z,X)\le |Z|N^2\). Theorem 1.2 of the explicit Reiher–Schoen Balog–Szemerédi–Gowers bound with parameter \(1/4\) and \(K=\eta^{-2}\) gives a block of size at least \(\eta^2N/2\) and difference doubling at most \(K_0=2^{51}\eta^{-8}\). Remove this block and repeat; there are at most \(M=\lceil2/\eta^2\rceil\). Let \(\zeta=(e/(12M^3))^2\). Merge two blocks whenever \(E(A,B)>\zeta|A|^{3/2}|B|^{3/2}\). Indeed some translate of \(B\) meets \(A\) in at least \(\zeta\sqrt{|A||B|}\) points, by the maximum representation count. Ruzsa's triangle inequality against that intersection shows \(|A-B|\le K^2\sqrt{|A||B|}/\zeta\) if both difference doublings are at most \(K\). The merged difference doubling is at most \(K+K^2/\zeta\). Iterate this numerical update \(M\) times when setting an a priori upper bound \(K_*\). The leftover is unchanged, and different final blocks have the stated low energy. All nonempty blocks have size at least \(\eta^2 N/2\).

By Cauchy–Schwarz a triple between three subsets has count at most the square root of the product of the size of one and the cross energy of the other two. In total, triples with at least one leftover slot cost at most \(3\sqrt\eta\,N^2=e N^2/4\); cross-block triples cost at most \(M^3\sqrt\zeta\,N^2=e N^2/12\). The sum of the disk triple integrals of each single-block triple is at most the full-volume disk integral: translate the three disks of each triple by disjoint widely separated vectors whose three shifts sum to zero, and then use the disk rearrangement on the three unions. Hence some nonzero block \(A\) contains a triple with count exceeding its disk benchmark by \(eN^2/(2M)\). It has \(|A|\le N,\ |A-A|\le K_*|A|\). By Plünnecke applied with increments \(-A\), \(|A+A|\le K_*^2|A|\).

### 2. An explicit proper progression containing a small-doubling block

Here and below bounds can be rounded upward to integers. We give a construction of numerical functions \(r(K),F(K)\) such that \(|A+A|\le K|A|\) gives a centered 6-proper progression of rank at most \(r(K)\), size at most \(F(K)|A|\), containing \(A\). Torsion-free groups suffice, and the sets here are in \(\mathbb Z^2\).

We first record a rough discrete convex-box comparison. Given a symmetric full-dimensional convex body \(C\) and a full-rank lattice \(\Lambda\) in dimension \(d\), take a symmetric John ellipsoid and use linear coordinates in which the Euclidean unit ball is inside \(C\) and \(C\) inside the radius-\(\sqrt d\) ball. Take an ordinary \(\delta=3/4\) LLL-reduced basis \(b_i\) of the transformed lattice, writing \(r_i\) for Gram–Schmidt lengths. Size reduction and the Lovász condition give \(r_j\ge 2^{-(j-i)/2} r_i\) for \(j\ge i\) and \(\|b_i\|\le2^d r_i\). Reverse back substitution for \(x=\sum n_i b_i\) of norm at most \(\sqrt d\) yields
\[
 |n_i|\le\sqrt d/r_i+\tfrac12\sum_{j>i}|n_j|
               \le 4^{d-i+1}\sqrt d/r_i .
\]
Thus the coordinate box with widths \(4^d\sqrt d/r_i\) contains \(C\cap\Lambda\). The coordinate box of widths \(1/(d2^d r_i)\) is inside the unit ball by the triangle inequality. The ratios of coordinate counts, after rounding widths down, are at most \(C_d=10\cdot16^d d^2\); e.g. use \((2\lfloor A x\rfloor+1)/(2\lfloor x\rfloor+1)\le2A+1\) for \(A\ge1\). The outer box therefore has size at most \(C_d^d\) times the inner box size, and the inner box at least \(|C\cap\Lambda|/C_d^d\). For dimension zero use comparison factor one. This uses only the elementary LLL basis properties, so no qualitative lattice balancing constant is left.

For the preliminary model use an integer Freiman 16 embedding of \(A\) by a sufficiently large linear coefficient, preserving all required finite relations. By Plünnecke, \(|16A-16A|\le K^{32}|A|\). Choose a prime \(p>4|16A-16A|\), at most \(8|16A-16A|+2\). There is a subset of \(A\) of size at least \(|A|/17\) Freiman 16-isomorphic to a subset \(D\) of \(\mathbb Z/p\). Here is the Ruzsa modeling argument with numerical bounds. Choose a gigantic prime \(q\) so reduction from the embedded finite signed sums is injective, with \(q>10p\). For a uniform nonzero multiplier modulo \(q\), the probability a fixed nonzero signed sum maps to the residue of a *nonzero* multiple of \(p\) in \((-q,q)\) is at most \(2q/(p(q-1))\). A union bound over \(|16A-16A|-1\) sums leaves some multiplier avoiding all such residues. In the least-nonnegative representatives partition the interval of length \(q\) into 17 subintervals and retain the most populated one. A difference of two 16-sums of retained representatives lies in \((-q,q)\); it is zero if the original difference was zero by reduction modulo \(q\), and cannot become nonzero multiple of \(p\) if the original difference was nonzero. This gives the claimed two-way preservation.

Write \(\alpha=|D|/p\). For a lower bound use \(\alpha_0=1/(200 K^{32})\). The set \(2D-2D\) contains the Bohr set of radius \(1/6\) for the nonzero Fourier coefficients of \(1_D\) of magnitude at least \(\alpha^{3/2}/4\): in the convolution \(1_D*1_D*1_{-D}*1_{-D}\), whose Fourier coefficients are fourth powers, the large terms have positive cosine on this Bohr set; the total absolute small-coefficient contribution is at most \(\alpha^4/16\) by Parseval, less than the constant coefficient \(\alpha^4\). The number of large nonzero frequencies is at most \(16/\alpha_0^2\), say \(d_0=\lceil16/\alpha_0^2\rceil\).

If at least one such frequency exists, the map \(x\mapsto(k_i x/p)_i\bmod1\) is injective, since \(p\) is prime. In the full-rank lattice consisting of its lifts (including \(\mathbb Z^d\)), the cube \(C=[-1/6,1/6]^d\) contains precisely the Bohr lifts, one per residue. There are at least \(p/6^d\): partition the ambient torus into \(6^d\) boxes and translate a most populated one by a group point. The inner box from the convex-box comparison is a proper progression in the Bohr set (distinct lattice points of this cube never differ by an integer vector), of size at least \(p/(6^d C_d^d)\). If there are no frequencies, take the symmetric interval of radius \(\lfloor p/6\rfloor\) in the cyclic group, using rank one and size at least \(p/6\). Set \(D_0=6^{d_0+1}C_{d_0+1}^{d_0+1}\) uniformly.

The inverse Freiman map extends to \(2D-2D\), well-defined by preservation of equalities of four-term positive sums, and preserves all two-sum relations there by preservation of eight-term sums. It sends zero to zero. Thus the inner progression pulls back to a centered proper progression \(P\subset 2A-2A\) of rank at most \(d_0+1\) and size at least \(|A|/D_0\). The progression assertion follows inductively by adding each basis step while staying in the symmetric coefficient box and applying the inverse map to the corresponding two-sum relation, including zero. Take a maximal disjoint list of \(a_i+P\), \(a_i\in A\). Its length is at most \(K^5D_0\) since \(|A+P|\le |3A-2A|\le K^5|A|\). Every \(a\in A\) is therefore in an \(a_i+P-P\). Using those \(a_i\) as extra centered GAP generators yields a centered, possibly nonproper GAP with nominal box size at most
\[
               F_0=3^{\lceil K^5D_0\rceil}2^{d_0+1}(10K^{32})
\]
times \(|A|\), and rank \(r(K)=d_0+1+\lceil K^5D_0\rceil\).

For properization write the centered progression as the image of an integer box \(B_0\) of positive widths \(N_i\) under its generator map. Remove zero-width directions. If it is not 6-proper, there is a nonzero kernel vector \(w\) with \(|w_i|\le12N_i\). Divide by its coordinate gcd, retaining membership in the kernel because the target is torsion-free. Quotient \(\mathbb Z^d\) by the primitive line \(\mathbb Zw\); the quotient is a lattice of rank \(d-1\) and inherits the map. Let \(C\) be the real image of the box. Every quotient lattice point in \(C\) has an integer lift in \(7 B_0\): choose an integer lift, translate by a real multiple of \(w\) to the real box, and round the multiple, changing coordinates by at most \(6N_i\). Thus \(|C\cap\Lambda|\le7^d |B_0\cap\mathbb Z^d|\). Apply the convex-box outer comparison to \(C\), compose its basis map, and replace the old GAP by a lower-rank centered GAP with nominal size enlarged by at most \(7^d C_d^d\). Repeat until 6-proper. A safe numerical size factor is
\[
                F(K)= F_0 [\,7 C_{r(K)}\,]^{r(K)^2}.
\]
A centered progression keeps exact zero-sum relations in its coordinates when 6-proper. This is why the covering step used the \(a_i\) as extra generators instead of silently translating the entire block to the origin.

### 3. Bounding the short direction

Apply the preceding functions with \(K=K_*^2\) to the structured block \(A\). If its rank is zero or one it already lies in a single vector progression. Otherwise sort its positive widths \(N_1\ge\cdots\ge N_d\), and keep the first coordinate while folding coordinates \(2,\ldots,d\) into one coordinate by mixed radices \(8N_i+1\). This preserves exact zero sums of triples: in any difference or sum at most three entries from the box, each digit has magnitude at most \(3N_i\), too small to conceal a carry in the radix test, recursively. The resulting two-dimensional containing box \(P\) has widths \(N_1,N'_2\) and cardinality at most
\[
                    V_0N,\qquad V_0=10^{r(K)}F(K).
\]
The second side count \(2N'_2+1\) is at least \(\prod_{i\ge2}(2N_i+1)\) by injectivity; both side widths are at least one. All images of the three input sets lie in this box.

For a box \(P\) of positive widths \(n_1,n_2\), arbitrary lattice sets therein have triple count at most the disk benchmark for their original sizes plus \(10^4 |P|^2/\min(n_1,n_2)\). To see this without any hidden remainder, compress all fibers in the first coordinate to centered odd-length intervals (append at most one point to each nonempty even-size fiber). The exact chain bound used in [3455] shows such intervals maximize the one-coordinate triple count for these enlarged odd sizes. For each fixed triple of second coordinates summing to zero, apply this and sum. Repeat in the second direction. Length monotonicity of the compressed fibers makes the resulting sets coordinate-wise downsets, inside the box with both widths increased by at most one. Each set gained at most \((2n_2+1)+(2n_1+3)\) points. Each coordinate unit shift removes at most the number of corresponding nonempty lines (each is an interval), so shifting by any \(\{-1,0,1\}^2\) loses at most \(2n_1+3+2n_2+3\) points. Smear now using centered unit squares: the continuous triple integral of the three unions is a convex combination of the discrete triple counts with target shifted by vectors in \(\{-1,0,1\}^2\), obtained by integrating the two independent input cell offsets: their sum reduces into a unique target unit square outside a null boundary, giving the common shift. Each lost target point costs at most the cardinality of the enlarged box in discrete pairs. Disk rearrangement bounds this continuous integral by the disk benchmark for the enlarged set sizes, and changing those sizes back costs at most their increases times three enlarged box cardinalities: a partial derivative of the disk benchmark is bounded by the smaller of the two other cardinalities, by fixing first input and intersecting the other two translated disks. Enlarging the box by one multiplies cardinality by less than three. Adding these bounds gives the stated \(10^4\) remainder, since \((2n_1+2n_2+6)\min(n_1,n_2)\) is at most a fixed single-digit multiple of \(|P|\).

The observed excess \(eN^2/(2M)\) therefore forces
\[
       \min(N_1,N'_2)\le L_0=\left\lceil 10^5 V_0^2M/e\right\rceil .
\]
If \(N_1\le L_0\), all original widths are at most \(L_0\). If \(N'_2\le L_0\), the second side cardinality already bounds the entire original tail product. In either case the original box is a union of at most \((2L_0+1)^{r(K)}\) one-dimensional slices. Some progression slice meets \(A\) in at least \(\eta^2 N/[2(2L_0+1)^{r(K)}]\), because the block has size \(\ge\eta^2 N/2\). Since \(N\ge\sqrt\epsilon\,b^2\), this is larger than \(2b\) as soon as
\[
        b> 4(2L_0+1)^{r(K)} /(\eta^2\sqrt\epsilon).
\]
This contradicts the residue bound. Take \(B(\epsilon)=1+\lceil4(2L_0+1)^{r(K)}/(\eta^2\epsilon)\rceil\), completing the effective disk comparison.

### Inputs

* [3455](https://github.com/blakestone-x/math/blob/3122aee93a7daa414bb3f7bd1fc1b6ff1b034999/Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md), the interval clipping matrix bound and the asymptotic use of the disk comparison.
* [Shao, Large values of the additive energy in \(\mathbb R^d\) and \(\mathbb Z^d\)](https://arxiv.org/pdf/1308.2247), Prop. 2.3 for disk rearrangement and the motivating structural proof. Its implicit inverse constants are not an input.
* [Reiher–Schoen, Note on the Theorem of Balog, Szemerédi, and Gowers](https://link.springer.com/article/10.1007/s00493-024-00092-5), Theorem 1.2 with the displayed \(2^{33}\epsilon^{-9}K^4\) difference constant.
* Standard John ellipsoid theorem, LLL-reduced basis inequalities, Plünnecke and Ruzsa triangle. The elementary finite modeling and Bogolyubov steps are explicitly given above for effectivity.

## Appendix B. Finite circle transfer and rigidity for cyclic carry profiles

Let \(\psi(a,d,c)\) be the continuous interval triple integral from [3449] (lengths of the two inputs and the target). For even \(m\), write
\[
 L_m(A)=m^{-2}\sum_{i,j\in\mathbb Z/m}\psi(A_i,A_j,A_{i+j}),
 \qquad 0\le A_j\le2,\quad A_j+A_{j+m/2}=2.
\]
Put \(h(t)=2\min(1,(2-6\|t\|_{\mathbb T})_+)\), the ideal row profile. On the circle let \(L_\mathbb T(a)=\int_{\mathbb T^2}\psi(a(t),a(s),a(t+s))\,dt\,ds\).

**Theorem.** For any positive rational \(\varepsilon\) there is a reproducibly computable integer \(m_1(\varepsilon)\) with \(L_m(A)\le7/12+\varepsilon\) whenever \(m\ge m_1(\varepsilon)\) and \(|\widehat A(1)|\ge0.535\). For any positive rational \(\eta\) there is a terminating, certified finite algorithm returning \((m_2,\varepsilon_2)>0\) such that, when \(m\ge m_2\), the same Fourier condition and \(L_m(A)\ge7/12-\varepsilon_2\) imply
\[
                 m^{-1}\sum_j |A_j-h(j/m)|<\eta .
\]
The integers are not numerically evaluated here. The algorithm searches coefficient grids for bounded degree real circle profiles, not the digit systems or all finite bases. It does not use an effective numerical version of Christ–Iliopoulou stability. The compact connected-circle inverse is used to prove termination.

### 1. Exact finite smoothing

Fix a small rational \(0<\epsilon\le1/1000\). For an arbitrary requested upper error, use its minimum with \(1/1000\) and set \(m_1=1+(2Rd_*)^{d_*}\) using the resulting transfer parameters. Because \(\psi\) is uniformly Lipschitz on \([0,2]^3\) (each partial slope is bounded by two), a rational tensor Bernstein polynomial \(P(a,d,c)=\sum_\alpha p_\alpha a^{\alpha_1}d^{\alpha_2}c^{\alpha_3}\) uniformly approximates it there within \(\epsilon/4\) at computable degree. For example the variance bound for binomial sampling at each scaled coordinate gives uniform error at most \(6/\sqrt n\) at common Bernstein degree \(n\); exact values at the rational grid are given by the interval clipping formula in [3449]. Put \(S=\sum_\alpha |p_\alpha|2^{|\alpha|}\), increasing it to at least one.

Choose \(K\) with \(2S/\sqrt K\le\epsilon/4\). Select the top \(K\) frequencies (or all frequencies if \(m<K\)) of every needed power \(A^p\), with normalized Fourier coefficients; include both signs, 0 and 1. Call the resulting distinct frequency list \(k_1=1,k_2,\ldots,k_d\). Its length is bounded in terms of the degree and \(K\) alone; all size choices below can use this uniform bound \(d_*\).

Choose positive integer \(R\) below. Let \(\Lambda'\subset\mathbb Z^d\) be the integer span of all \(\ell\in[-2R,2R]^d\cap\mathbb Z^d\) with \(\ell\cdot k=0\bmod m\), and let \(G'\subset\mathbb T^d\) be its annihilator. It contains the finite cyclic image \(\Phi(j)=(k_i j/m)_i\). The first projection \(\pi:G'\to\mathbb T\) is surjective if \(m>(2Rd)^d\), including when \(G'\) is disconnected. Indeed, if \(e_1\) were in the real span of the short relations, an independent list of them and a nonzero rank-size column minor would express \(e_1\) as a rational combination. Clearing with that minor gives \(q e_1\in\Lambda'\) with \(0<|q|\le(2Rd)^d\), by Cramer's rule and Hadamard. But \(m\mid q k_1=q\), impossible. Thus there is a real \(v\) orthogonal to \(\Lambda'\) with \(v_1=1\). Its line projects into \(G'\) and covers the entire first circle; Haar first marginal is uniform. This avoids any saturation assumption on \(\Lambda'\); torsion in the dual is immaterial.

On \(G'\) take the nonnegative trigonometric kernel
\[
        W(x)=\frac{\prod_{i=1}^d\cos^{2R}(\pi x_i)}
                    {\int_{G'}\prod_{i=1}^d\cos^{2R}(\pi y_i)\,dy}.
\]
It has support in the dual image of \([-R,R]^d\), including possible coincidences of ambient frequencies. Its Fourier coefficients have modulus at most one. The denominator is positive. In fact every closed subgroup of \(\mathbb T^d\) gives mass at least \((2R)^{-d}\) to the \(\ell^\infty\) torus ball of radius \(1/R\): partition the ambient torus into \(R^d\) cubes of side \(1/R\), take one with mass at least \(R^{-d}\), and translate its intersecting part by one of its points. For \(R\ge 20d\) the cosine product on this ball is at least \(1/4\) (use \(\cos(\pi t)\ge1-\pi^2t^2/2\), then Bernoulli for the \(2Rd\) factors). For \(0<t_0\le1/4\), on the complement of the radius-\(t_0\) ball one squared factor is at most \(1-4t_0^2\), using \(\sin(\pi t)\ge2t\) on \([0,1/2]\). Hence the \(W\)-mass there is at most \(4(2R)^d e^{-4R t_0^2}\). It follows, uniformly over the group and \(i\le d\), that
\[
 |1-\widehat W(e_i)|\le 2\pi^2 t_0^2+8(2R)^d e^{-4R t_0^2}.
\]
The kernel is even, so there is no imaginary contribution. Also \(\mathbb E_W \|\pi(x)\|_\mathbb T\le t_0+2(2R)^d e^{-4Rt_0^2}\). Thus one may choose \(t_0\) rational and then \(R\) by increasing integer search so the first bound is at most \(\epsilon/(12S)\) and the latter expectation is as small as required, for all \(d\le d_*\). The strict comparisons can be certified by rational upper bounds on \(\pi\) and \(e^{-x}\).

Now put
\[
    \nu_x=\frac1m\sum_{j\in\mathbb Z/m} W(x-\Phi(j))\delta_{A_j}.
\]
This is exactly a probability measure for each \(x\). Indeed the averaged shifts of \(W\) are constant one: a supported mode represented by \(\ell\in[-R,R]^d\) survives shift averaging only when \(\ell\cdot k\equiv0\); then it is trivial on \(G'\). If two supported modes represented by \(\ell,\ell'\) evaluate to the same finite frequency, their difference lies in the defining relation list of radius \(2R\), so they agree as characters of \(G'\). This injectivity on the represented support is needed for the Fourier tail estimate; it does not assert that all dual characters inject into \(\mathbb Z/m\).

Write \(f_p(x)=\int u^p\,d\nu_x(u)\). For a supported mode \(\ell\) we have
\[
       \widehat f_p(\ell)=\widehat W(\ell)\widehat{A^p}(\ell\cdot k),
\]
and all other modes vanish. For \(a^\alpha d^\beta c^\gamma\), compare the average of the monomial at \((A_i,A_j,A_{i+j})\) with its conditional integral on \(G'^2\) using independent \(\nu_x,\nu_y,\nu_{x+y}\). In the triple Fourier expansion retain the top \(K\) frequencies for \(A^\alpha\), represented by \(e_i\); the signs were included in the list. There their product factor is \(\widehat W(e_i)^3\), within \(3\epsilon/(12S)\) of one. Absolute sums on retained modes are at most \(2^{\alpha+\beta+\gamma}\) by one maximum norm and two \(L^2\) norms. On either discarded sum the maximum first coefficient is at most \(2^\alpha/\sqrt K\); Parseval on the other factors or the support injection and counting Parseval give the total tail \(\le2^{\alpha+\beta+\gamma}/\sqrt K\). Summing the weighted monomials and adding the two polynomial approximation errors establishes
\[
  \left|L_m(A)-
  \int_{G'^2}\int\psi(a,d,c)\,d\nu_x(a)d\nu_y(d)d\nu_{x+y}(c)\,dx\,dy\right|
                       \le \epsilon.                             \tag{1}
\]

### 2. Passing to the first circle

Let \(A_0(t)=\mathbb E_{x\in\pi^{-1}(t)} f_1(x)\), with translated Haar on the fiber. The shift by \(\Phi(m/2)\) takes \(\nu_x\) to the reflection \(u\mapsto2-u\) of \(\nu_x\), from the exact antipodal input rule; on the first coordinate it adds \(1/2\). Hence \(A_0(t)+A_0(t+1/2)=2\), and \(\widehat A_0(1)=\widehat W(e_1)\widehat A(1)\). Take \(\epsilon\le1/1000\), so \(|\widehat A_0(1)|\ge0.534\).

The conditional integral of (1) on fixed first coordinates \(t,s\) is bounded above by \(\psi(A_0(t),A_0(s),A_0(t+s))\). Use exactly the Satomi argument of [3455, §5] on \(\ker\pi\times\mathbb T^2\times\mathbb R\): independent quantile randomizers for the two inputs and target are the first coordinate of one input circle pair, the first coordinate of the other input pair, and the sum of their second circle coordinates. Every open subgroup contains the real factor, even if the kernel is disconnected, so the positive-part rearrangement applies to integrable bounded functions and yields the centered real-interval comparison. Consequently \(L_m(A)\le L_\mathbb T(A_0)+\epsilon\le7/12+\epsilon\) by [3449, §§3–5]. We have thus made the upper transfer effective.

There is also a useful finite-dimensional property. The projection-averaging leaves only characters lying in the cyclic dual subgroup generated by \(e_1\). Choose \(v\) as above by solving independent short relations with \(v_1=1\), taking a nonzero rank-size column minor excluding column 1, setting the other free entries zero, and solving by Cramer's rule. Such a minor exists because \(e_1\) is not in the row span. Then \(|v_i|\le(2Rd)^d\), since the denominator is a nonzero integer and the numerator is a short minor. If a supported \(\ell\in[-R,R]^d\) represents \(n e_1\) on \(G'\), it is identical after evaluation against \(v\), so \(|n|=|\ell\cdot v|\le Rd(2Rd)^d\). Thus \(A_0\) is a trigonometric polynomial of degree at most the computable \(D=R d_*(2R d_*)^{d_*}\). Positivity and the antipodal rule are exact. The Fourier coefficient transfer need not bound the degree of the whole auxiliary group profile.

### 3. Finite certification of the first-circle inverse

We first record the uniform qualitative implication used for termination:
\[
 \begin{gathered}
 0\le a_i\le2,\quad a_i(t)+a_i(t+1/2)=2,\quad |\widehat a_i(1)|\ge.531,\quad
 L_\mathbb T(a_i)\longrightarrow7/12\\
                     \Longrightarrow\quad \|a_i-h\|_1\longrightarrow0.      \tag{2}
 \end{gathered}
\]
Here the input functions are arbitrary measurable circle functions, not degree-bounded. The details are as follows. In the notation of [3449, §5], completing the same square but retaining its remainder gives
\[
 7/12-J\ge v^2/10+\tfrac14\int(D_{\rm prof}-4U)^2 .
\]
The symbols on the right are those of that source and not the trigonometric degree. Thus the rearranged profile tends to \(h\) in \(L^1\), and the rearrangement deficit tends to zero. By layer cake the actual superlevel lengths of \(E_u=\{a_i>2u\}\) differ from \((2-u)/3\) in averaged absolute difference tending to zero. The same layer-cake proof of circle rearrangement expresses its deficit as the integral of nonnegative three-set deficits on the signed height triangles with target levels \(u+v\) and \(u-v\). This is the quantitative-in-measure version of the exact equalities used in [3460, §2].

Here is why those deficits undo the rearrangement uniformly. Fix \(0<\theta<1/100\). For all but a vanishing measure of levels in \([\theta,1-\theta]\), their lengths are within \(\theta/100\) of \((2-u)/3\). For all but a vanishing measure of admissible pairs with all three levels in this interval, their circle deficits tend to zero uniformly outside the exceptional pairs, by Markov and the linear target-level maps. The length triples remain uniformly strictly admissible and bounded away from sum two at fixed \(\theta\). Christ–Iliopoulou Theorem 1.4 therefore approximates those level triples by compatibly centered parallel Bohr arcs, with an error tending to zero uniformly on the good pairs.

Average the plus pairs against \(v\in[\theta,2\theta]\) and \(u\in[3\theta,1-3\theta]\), choosing an anchor \(v\) good against all but vanishingly many \(u\) in the latter interval. Two distinct positive Bohr frequencies with lengths in a compact subset of \((0,1)\) cannot both approximate that same anchor level with vanishing error: at the smaller frequency \(n\), the approximating arc-preimage of frequency \(n\) has Fourier modulus \(\sin(\pi |E_v|)/\pi\) bounded below, and the larger frequency has coefficient zero. Thus all anchored approximations of the \(u\)-levels have the same positive frequency. It is one, since otherwise the layer-cake Fourier integral at frequency one would be at most \(12\theta+o(1)<.531\). Use the Fourier phase to choose measurable canonical centers for these approximately ordinary arcs; any other approximating arc of the same length has a center differing by \(o(1)\). In particular good plus and minus triples whose levels are in this range give the corresponding center equations with a uniform \(o(1)\) error. For most \(v\in[6\theta,1-12\theta]\), choose \(u\) with \(u-v,u\in[3\theta,1-3\theta]\) for which both the plus pair \((u-v,v)\) and minus pair \((u,v)\) are good; the allowable interval for \(u\) has a fixed positive length. The two equations give \(2c(v)=o(1)\) modulo one. Such centers all lie near the same one of \(0,1/2\): nested arcs of lengths bounded between \(0.30\) and \(0.70\) cannot be approximately nested with opposite centers (the smaller arc has a fixed length outside the larger). One further good plus triple with both inputs in \([1/6,1/4]\) and target their sum excludes \(1/2\); the good triples in this box have asymptotically full measure. The lost level widths are \(O(\theta)\), while the lengths match in mean, so the limiting \(L^1\) error is \(O(\theta)\). Letting \(\theta\) decrease proves (2). None of the constants here is claimed effective; only the uniform implication is needed for a terminating finite search.

Given any rational target \(\kappa>0\), loop over \(\epsilon=2^{-j}\le1/1000\). For each epsilon construct the transfer parameters of §§1–2 with moment \(\mathbb E_W\|\pi(x)\|\) also at most epsilon. Enumerate a sufficiently fine rational coefficient net for all real trigonometric polynomials of degree \(\le D\), constant coefficient one, and only odd nonconstant frequencies. All their relevant coefficients are in \([-4,4]\) for [0,2] profiles. Clip each enumerated polynomial to \([0,2]\); this preserves the antipodal rule and cannot increase the sup error relative to a true [0,2] polynomial. A mesh at most \(\epsilon/[10^4(D+1)]\) per coefficient ensures sup norm error \(\le\epsilon/100\). For each clipped polynomial \(p\), calculate enclosures of \(|\widehat p(1)|,\ L_\mathbb T(p),\ \|p-h\|_1\) to radius \(\epsilon/100\), by product Riemann sums with known Lipschitz constants: the derivative of the original trig polynomial is bounded by \(2\pi\) times the sum of absolute coefficient times frequency, clipping is 1-Lipschitz, and \(\psi,h\) have fixed Lipschitz bounds. Trigonometric values can be enclosed by rational Taylor bounds.

For each net point require at least one of these strict checks: upper Fourier bound \(<.533\); upper score bound \(<7/12-3\epsilon\); or upper distance bound \(<\kappa\). If all points pass, every feasible \(A_0\) with Fourier modulus \(\ge.534\) and score \(\ge7/12-2\epsilon\) has \(\|A_0-h\|_1<\kappa+\epsilon/100\): a nearest point cannot pass either of the first two alternatives by the net and Lipschitz errors. Require also \(\epsilon<\kappa\). This finite test must eventually pass: when its first two strict checks fail the actual net point has modulus \(\ge.531\) and score \(\ge7/12-4\epsilon\) for all sufficiently small epsilon. The uniform implication (2) then bounds its actual distance by \(\kappa/2\), ensuring the last strict check despite numerical error. Increasing degree is harmless precisely because (2) is degree-uniform. The integer search never needs to observe an actual maximizing large-base digit set.

### 4. Recovering individual row values

Call \(Q_\nu\) the auxiliary triple integral in (1), and let
\[
       V(t)=\mathbb E[(a-A_0(t))^2\mid \pi(x)=t,\ a\sim\nu_x].
\]
The unconditional \(a\) distribution here is exactly the mixture generated by taking \(j\) uniform and then \(x=\Phi(j)+W\)-noise. For \(\|t\|<1/3-s\), the intersection \(I_t=\{\|r\|<1/6,\ \|t+r\|<1/6\}\) has measure at least \(s\). Replace the two row heights over \(r,t+r\) by 2 in both the conditional triple integral and its Satomi bound. The total error on \(I_t\), after integrating in \(t\), is at most \(8\|A_0-h\|_1\) by the coordinate Lipschitz estimate and the common ideal plateau. Since \(\psi(a,2,2)=2a-a^2/4\), the conditional gap is now \(V(t)/4\). The original conditional gaps are nonnegative everywhere. Thus
\[
 \frac{s}{4}\int_{\|t\|\le1/3-s}V(t)\,dt
       \le 7/12-Q_\nu+8\|A_0-h\|_1 .
\]
On \(\|t\|\ge1/3\), the ideal is zero and \(\mathbb E a^2\le2 A_0(t)\). The omitted strip has measure \(2s\) and squared errors bounded by four. Combining with \((A_0-h)^2\le2|A_0-h|\), we obtain
\[
 \mathbb E|a-h(\pi(x))|^2
 \le \frac{4}{s}(7/12-Q_\nu+8\|A_0-h\|_1)
                     +8s+2\|A_0-h\|_1.                             \tag{3}
\]
Here any rational \(0<s<1/6\) may be used. As \(h\) has Lipschitz constant 12, the difference between the desired discrete \(L^1\) row error and the \(L^1\) error on this joint auxiliary space is at most \(12\epsilon\). For explicit choices, reduce the requested target to \(\eta\le1/100\), put \(s=\eta^2/1000\), \(\kappa=s\eta^2/10^5\), and demand \(\epsilon<\min(\kappa,\eta/100)\) in the net loop. Then (3), with \(7/12-Q_\nu\le2\epsilon\) and \(\|A_0-h\|_1<\kappa+\epsilon/100\), is less than \(\eta^2/16\), and \(12\epsilon<\eta/4\). If \(L_m(A)\ge7/12-\epsilon\), then \(Q_\nu\ge7/12-2\epsilon\); the search gives the requisite bound on \(\|A_0-h\|_1\), and Cauchy–Schwarz in (3) proves the stated row error. Set \(\varepsilon_2=\epsilon,\ m_2=1+\lceil(2R d_*)^{d_*}\rceil\) for the parameters from the terminating search.

### Sources and limited conclusion

* [3455, §5](https://github.com/blakestone-x/math/blob/3122aee93a7daa414bb3f7bd1fc1b6ff1b034999/Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md), the qualitative compactification and Satomi conditional averaging replaced or used here.
* [3449, §§3–5](https://github.com/blakestone-x/math/blob/91a0fd43f097cf2837b600c762ce1261d8bbc87a/Kneser-Pollard/sharp-unrestricted-continuous-carries-3449/theorem.md), exact continuous profile and score estimate.
* [3460, §2](https://github.com/blakestone-x/math/blob/84d68d13f830d0937eb456e90de13f65994f1949/Kneser-Pollard/asymptotic-rigidity-planar-discrete-carries-3460/theorem.md), qualitative inverse framework and eventual rank recovery.
* Christ–Iliopoulou, [Inequalities of Riesz–Sobolev type for compact connected Abelian groups](https://arxiv.org/pdf/1808.08368), Theorem 1.4, only nonnumerical as needed for termination.
* Satomi, [An inequality for the compositions of convex functions with convolutions](https://arxiv.org/pdf/2204.00742), Theorem 1.2.

## Appendix C. Finite Fourier character selection and row defects

For any rational \(0<\Delta<10^{-5}\) an algorithm computes a base threshold and a positive \(\delta\) such that if \(N(X)/b^4\ge7/12-\delta\), the terminal index-two descended set \(Y\) of [3455] has at most \(\Delta b^2\) discarded points and has a character of even order \(m\mid2b\) with
\[
 \begin{split}
  N_0&=2b^2/m,\qquad r_j=|Y_j|/N_0,\qquad
   m^{-1}\sum_j|r_j-h(j/m)/2|\le\Delta,\\
  &m^{-2}N_0^{-2}\sum_{i,j}
   \big(\psi(|Y_i|,|Y_j|,|Y_{i+j}|)+1/4
       -\#\{(y,z)\in Y_i\times Y_j:y+z\in Y_{i+j}\}\big)\le\Delta .
 \end{split}                                                       \tag{1}
\]
The descent matrices are invertible modulo \(b\), by the same parity argument as [3460]. The sum in (1) is of individually nonnegative discrepancies.

Here are finite margins. Take the cyclic stability algorithm with target \(\Delta/2\), yielding \(m_2,\varepsilon_2\); take the cyclic upper threshold \(m_1(\Delta/100)\). Put \(D=10000\), and let \(M\) be any positive integer strictly greater than \(4D^3\) and these two thresholds. Apply the effective disk comparison at \(\epsilon_d=10^{-6}/M^2\). Set \(\delta=\min(10^{-5},\,\varepsilon_2/4,\,\Delta/100)\), and impose \(b^{-2}\le\min(\varepsilon_2/4,\Delta/100)\) in addition to the disk threshold. Every choice is numerical and computable without enumerating bases.

The fixed exterior-disk comparison during descent now has error \(\epsilon_d\) and retains the strict first-crossing margin: for \(0.01\le s\le0.04\),
\[
 7/12-.09s-.59(1-s)^2>.004,
\]
so the input deficit \(\delta\) and the disk error do not allow such \(s\). At the terminal set \(\rho=|Y|/b^2=.99\) or larger and \(N(Y)/|Y|^2\ge7/12-2\delta\). For a character of order at most \(M\), the sum of at most \(M^2\) disk-comparison errors gives the Hellinger inequality of [3455] (4) with
\[
 r^2(1-\operatorname{Re}z)\le
 4\left(1-\frac{7/12-2\delta-2M^2\epsilon_d}{.59}\right)<.046 .
\]
Consequently a parity Fourier coefficient of modulus at least .30 would need \(r=|z|>.94\) as in [3455]. Order above two contradicts \(r\le 1/\sqrt{2\rho}\) from the nontrivial descendent squared character; order two implies \(z>.94\) and a .97 kernel, contradicting termination. Thus all bounded-order parity coefficients are \(<.30\).

The parity cubic identity and the score retention and completion estimates of [3455] give a parity function with \(T(a)\ge4/9-4\delta/3\). A maximal real coefficient \(u\) is at least this, by Parseval, so its frequency \(k\) has order \(>M\). We need the following **finite** two-frequency estimate: for \(l\ne\pm k\) also of order \(>M\), the sum of their real coefficients is at most .85. As in [3455], this sum is bounded by \(2\mathbb E f(U)f(V)\) for \(f(t)=|\cos\pi t|\), \(U=k+l,V=k-l\) evaluated on the ambient finite group. Truncate the Fourier series of \(f\) at \(|j|\le D\), with \(L^1\) coefficient tail \(2/(\pi(2D+1))\), and full \(L^1\) coefficient norm \(4/\pi<1.3\). The truncation error in the doubled product is at most \(6\) times that tail.

If either \(U,V\) has order at most \(2D^2\), no short relation can involve the other with nonzero coefficient: e.g. if \(rU+sV=0,\ 0<|s|\le D\), multiplication by the order of \(U\) kills \(sV\) and thus \(2s\operatorname{ord}(U)k\), contradicting \(\operatorname{ord}(k)>4D^3\). Therefore the truncated expectation is the finite first average times the constant coefficient of the second, with one more Fourier-tail error to restore the first. The finite nontrivial \(f\)-average is at most \(2/3\), by the same exact cosine summation in [3455]. If both orders exceed \(2D^2\), two independent short relation vectors would bound each by the absolute determinant \(2D^2\); the short relation lattice is thus rank at most one. A nonzero short relation has both indices nonzero and distinct absolute values (else it kills \(2r k\) or \(2r l\)). The absolute contribution is bounded by taking the full line with coefficient magnitudes at indices \(1,2\), since they decrease with index. That sum including the constant term is at most twice the mean of \(|\sin\pi t\sin2\pi t|\), namely \(8/(3\pi)\); shifting each Fourier coefficient to the sine version makes the relevant products of nonzero coefficients positive. In both cases the total with tails is less than .85, using \(D=10000,\ \pi>3.1415\).

If \(r=|\widehat a(k)|\le.535\), every other real coefficient outside the conjugate pair is at most \(.85-u\); the bounded-order bound .30 also suffices since \(u\le r\). By Parseval and positivity of \(.85-u\), the cubic score is at most
\[
 2r^2 u+(1-2r^2)(.85-u)\le
 2(.535)^3+(1-2(.535)^2)(.85-.535)=.440939.
\]
The function increases with \(r\) while \(u>.444\), and after replacing \(r\) its upper bound increases with \(u\le.535\). This contradicts \(T(a)\ge4/9-4\delta/3\). Thus the large-order character meets the precise \(.535\) condition for the finite cyclic transfer.

Apply the row estimates (11)–(12) of [3455] to the profiles \(A,B\), with \(\mathbb E(A-B)=s\), the discarded fraction. Put \(\lambda=\delta+\Delta/100+b^{-2}\). The effective cyclic bound gives \(L_m(A)\le7/12+\Delta/100\), so
\[
 s\bigl(\rho/2-2s-.09\bigr)\le\lambda,\qquad s\le3\lambda.
\]
Also \(L_m(A)\ge7/12-\delta-b^{-2}\), so the effective cyclic stability theorem controls \(\mathbb E|A-h|<\Delta/2\). The normalized row length is \(B_j/2\), and its \(L^1\) error is at most \((\Delta/2+s)/2<\Delta\). Since \(m^2N_0^2=4b^4\), the normalized sum of nonnegative row-pair errors is exactly \(\tfrac14(L_m(B)+m^2/(4b^4)-N(Y)/b^4)\), at most \((\lambda+.09s)/4<\Delta\). This proves (1). No choice of \(m\) relative to \(b\) stronger than \(m\le2b\) was used here; one still has to recover \(m=2b\) at the lattice-recovery step.

Main source: [3455](https://github.com/blakestone-x/math/blob/3122aee93a7daa414bb3f7bd1fc1b6ff1b034999/Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md), §§2–5. Its descent, row completion and parity identities are used at finite precision. The effective disk and cyclic input modules are Appendices A and B.

## Appendix D. Effective common-grid recovery

Write \(N_0=2b^2/m\ge b\) and \(g(j)=h(j/m)/2\). Call a row bad if its normalized size is farther than \(t^{64}\) from \(g\), and a pair bad if its normalized nonnegative interval deficit is greater than \(t^{64}\). Markov gives at most \(t^{64}m\) bad rows and \(t^{64}m^2\) bad pairs. When good rows \(i,j,i+j\) are in the plateau \(|j|\le m/6\), their sizes differ from \(N_0\) by at most \(t^{64}N_0\). The interval score at a good pair is at least \((3/4-10t^{64})N_0^2\), by the interval formula and its coordinate slope at most \(N_0\) on these rows.

### 1. Quantified plateau inverse

For any such three rows, trim to common size \(k\) equal to their smallest size. Their remaining count is at least \((3/4-100t^{64})k^2\), because trimming costs at most \(6t^{64}N_0^2\). Order the two inputs lexicographically and use the random chains of [3460, §3], uniform on each rank with diagonal length \(\ell_r\). If \(p_r\) is the success fraction on that rank, \(\sum p_r\le k\). The gap from \(k^2/2+\sum(\ell_r-k/2)_+\le3k^2/4+k\) is at most \(101t^{64}k^2\). Its nonnegative decomposition contains \((\ell_r-k/2)(1-p_r)\) when \(\ell_r\ge k/2\). Among middle-half input pairs off the ranks within \(t^{31}k+3\) of \(k/2\), the number missing is at most \(101t^{33}k^2\). The exceptional rank strips account for at most \(10t^{31}k^2+20k\) cells. Thus in the product of the middle halves, each of size \(l=k/2+O(1)\), the missing fraction is below \(t^{30}\).

Use the integer encoding in [3460, §3], injective on signed sums of at most \(20k\) entries, and apply Shao–Xu Theorem 1.1 with \(\epsilon=t^{30}\) to these middle halves. Its exact size premise \(l\ge 2t^{-15}\) holds since \(k\ge b/2\). The restricted sumset has size at most \(k\le2l+3\), which is strictly below \((1+(1+\sqrt5)/2-11t^{15})l\). The two same-step progressions contain all but \(t^{15}l\) points of the respective halves and have lengths between \((1-t^{15})l\) and \((1+6t^{15})l+3\). Consequently at most \(50t^{15}l^2\) pairs of progression points miss the target: take the good original pairs among both common parts and bound all remaining new points by the stated length excess. Their sum progression's representation weights increase from one at rate one, plateau if needed, and decrease symmetrically; removing \(d\) terms costs at least \(d^2/8\) for \(d\le l\), and if \(d>l\) already costs at least \(l^2/8\). Thus at most \(20t^{15/2}l\) sum-progression terms are absent. Its length is \(2l+O(20t^{15}l+10)\), so the target differs in fewer than \(t^7 N_0\) points from it after restoring the trim. Two consecutive terms survive. Lift the step via their original vector difference and every remaining progression term via its relation to the first in fewer than \(4k\) steps. The chosen encoding supports these exact lifts. Adjust length to exactly \(N_0\) (an integer since \(m\mid2b\), changing no more than the preceding length/trim bounds). Total target symmetric difference is \(<t^6N_0\) to a vector progression of that length. This bound includes all rounding errors since \(1/b\le t^{128}\).

There is at least one good plateau triple, since the central subinterval of radius \(\lfloor m/24\rfloor\) has all sums in the plateau, far more than the bad row/pair contributions. Its progression must meet \(Y\) in more than \(N_0/2\) points, and every vector progression meets \(Y\) in at most \(b\) by reduction modulo \(b\). Since \(N_0=b (2b/m)\) with the second factor a positive integer, this forces \(m=2b\).

### 2. One common step and accurate row centers

Write \(P=\lfloor b/3\rfloor,\ I=[-P,P]\cap\mathbb Z\). Distances \(d_v(a,b)\) equal \(|n|\) if \(a-b=nv\), and \(+\infty\) otherwise. Every plateau target in \(I\) has at least \(b/4\) plateau representations. Combining the count of bad rows and pairs with this representation count shows that all but \(t^{60}b\) targets admit the preceding \(t^6 b\)-accurate length-\(b\) progression. For example there are at most \(20t^{64}b^2\) excluded plateau pairs including all row failures, so not more than \(80t^{64}b<t^{60}b\) targets lose all pairs. Let \(R_j\) denote those progressions. At most \(t^{59}b^2\) plateau pairs fail the good-pair, good-size or progression conditions, after multiplying the count of exceptional rows by \(6b\).

In every remaining triple all steps agree up to sign. Replacing all three rows by their length-\(b\) progressions loses at most \(3t^6 b^2\) successes. Two incompatible steps have pairwise translated/reflected intersection at most \(b/2+1\): nonparallel lines intersect at most once, and parallel steps are multiples of a common primitive step, so the larger least-common-multiple ratio is at least two. Fix the third point; this contradicts the retained score \(>(.74)b^2\). In \(|j|\le P/4\) all input pairs have sums in \(I\), so the dominant step class misses at most \(50t^{59}b<t^{58}b\) rows, using \(\sum |C_i|^2\le(\max |C_i|)\sum |C_i|\). Every plateau row has at least \(b/40\) partners in that central interval whose sums stay in \(I\). Excluding the central wrong-step rows and bad pairs leaves this common step on all but \(t^{57}b\) plateau rows. Thus at most \(t^{56}b^2\) plateau pairs are now unavailable. Orient the common vector step \(v\) consistently and let \(c_j\) be the middle vector of \(R_j\), assigning arbitrary integer vectors on exceptions.

For an available pair \(i,j\), its three progression sum lines have compatible cosets, since otherwise there would be no successes. The progression pair has triangular representation weights \(b-|k|\) on its sum-line indices \(|k|<b\), and zero elsewhere, with the peak within one step of \(c_i+c_j\). A central interval of the target cardinality maximizes the retained weight. We use the following elementary deficit fact: if a target of size \(k\le b\) misses \(d\) entries of a central maximizing interval, its count loses at least \(d\lfloor d/2\rfloor\), by pairing its lowest possible missing weights with the largest possible added weights. Indeed the decreasing weight list is \(\max(b-\lfloor j/2\rfloor,0)\) with \(j=1,2,\ldots\); the comparison of ranks \(k-d+q\) and \(k+q\) has gap at least \(\lfloor d/2\rfloor\) for \(1\le q\le d\). This includes off-line targets as zero weights. The good-pair score and replacement cost now give
\[
             d_v(c_i+c_j,c_{i+j})\le t^2 b,                        \tag{2}
\]
since the loss is at most \(20t^6b^2\), a displacement of an interval of length \(b\) changes a corresponding number of entries up to two center ties, and \(20t^3b+3<t^2b\).

For clarity the center rectification uses the following finite error counts, as in [3460, §4]. Let \(R=\lfloor P/8\rfloor\ge b/30\). For each \(|j|\le2R\), among \(x,y\in[-2R,2R]\) all but \(2t^{56}b^2\) pairs satisfy (2) for both \((x+j,y)\) and \((x,y+j)\), by injection into the bad-pair set. Choose a reference \(y\) by averaging. There is an integer vector \(g_j\) within \(2t^2 b\) of \(c_{x+j}-c_x\) for all but \(t^{55}b\) indices \(x\) in that interval. Telescoping on \(|i|,|j|,|i+j|\le R\) with a single well-chosen \(x\in[-R,R]\) gives uniform error at most \(6t^2 b\) for \(g_i+g_j-g_{i+j}\) in \(d_v\). For all but \(t^{54}b\) of \(|j|\le R\), comparing to (2) for a good \(x,j\) also gives \(d_v(c_j,g_j)\le3t^2b\).

Modulo \(\mathbb Z v\) the uniform relation is exact. Put \(p=g_1\), write \(g_j=jp+h_jv\), and set \(\sigma=h_R/R\). Subtract \(\sigma j\) to have zero residual at \(R\). The residuals on \(0,\ldots,R-1\) satisfy an additive error at most \(18t^2b\) on sums modulo \(R\) by splitting the wrap using \(R\); averaging in the second index bounds each residual by \(18t^2b\). The negative indices cost at most another \(12t^2b\). Thus the actual centers are in the coset \(jp+\mathbb Zv\), and within \(40t^2b\) of slope \(\sigma j\), on the stated good inner range. Expand the inner interval at most six times by a factor \(3/2\) to fill \(I\). Each new index has at least \(b/60-2\) old representations by two previous indices. At every expansion discard targets lacking two good centers and a good pair; even after six such steps at most \(10^{18}t^{54}b<t^{53}b\) total targets are lost (each step multiplies an earlier exceptional-row contribution by at most 500 and the bad-pair one by no more). The center error can be bounded by \(4000t^2b<t b/100\), by doubling the previous error and adding \(t^2b\) each time. All counts allow floors at the stated base size.

The step \(v\) has character zero since an approximating progression contains consecutive actual row points. Two consecutive good indexed centers now give \(\chi(p)=1\) by their exact cosets. The order of \(v\) modulo \(b\) is at least \((1-t^6)b\) from one good progression and divides \(b\), hence equals \(b\). The vectors \(p,v\) thus give an invertible basis modulo the base. (The kernel of the surjective character reduced modulo \(b\) has size \(b\).)

### 3. The outer rows and the half-period shear

For \(|j|\le(2/3-t)b\) outside \(I\), there are at least \(tb-2\) representations by plateau indices. Except for \(t^{50}b\) such targets, in addition to the previously failed rows, one can find a pair with controlled plateau centers and good score. This follows by dividing the total failed pairs (including a bad target-size or plateau-center index) by \(tb-2\). Replace the two inputs by their progressions, costing at most \(2t^6 b^2\). The good-pair interval bound and coordinate Lipschitz control for the two near-size-\(b\) inputs imply score within \(20t^6 b^2\) of the central optimum of the triangular weights for the actual target cardinality \(k\le b\). A central length-\(k\) interval gives the continuous \(\psi(b,b,k)\) to within \(1/4\), by clipping. The missing-weight bound above controls target symmetric difference from that interval by \(20t^3 b\) up to harmless absolute rounding. Its center differs from \(jp+\sigma jv\) along \(v\) by at most \(2t b/100+2\), and its length differs from \(b g(j)\) by at most \(t^{64}b\) for a good-size row.

It follows that the predicted interval
\[
              T_j=\{jp+kv: k\in\mathbb Z,\ |k-\sigma j|\le b\,g(j)/2\}
\]
has row error at most \(tb\) on all good targets in the retained support. Define \(T_j\) empty outside \(|j|\le2b/3\). There the total actual size is at most \(2t^{128}b^2\) by the initial size errors. The omitted edge bands contain at most \(2tb+4\) rows, each actual size at most \(b\) and each predicted size at most \(b+2\). The exceptional row counts contribute less than \(10t^{50}b^2\). Altogether the global symmetric difference before shear correction is at most \(20t b^2\).

Choose \(j\in[.45b,.55b]\) whose two rows \(j,j-b\) are good, possible by the exceptional count. Their predicted intervals reduce to arcs on the same cyclic line in direction \(v\), with the sum of their cardinalities differing from \(b\) by at most four and both lengths at least \(.34b\). Their centers are separated by phase \(\sigma\bmod1\) after scaling that line by \(1/b\). Their overlap has size at most \(2tb\) plus endpoint rounding, since the original residues on the two rows are disjoint. Two arcs of exactly complementary lengths overlap by the smaller of the distance of their centers from being antipodal and the smaller arc length (in normalized circles this follows by comparing to the complement arc with the same length). Therefore \(\|\sigma-1/2\|_{\mathbb T}\le3t\) at the stated base. Absorb an integer part into \(p\); replacing the remainder by \(1/2\) costs at most \(8tb\) per row, at most \(16t b^2\). The model is now the centered hexagon in the basis \([p\ v]\), up to \(O(b)\) boundary points (at most \(12b\)). Restoring the discarded points and inverse descent maps, the total error is at most \(100t b^2\), as claimed.

Dependencies: the explicit [Shao–Xu, Thm. 1.1](https://arxiv.org/pdf/1711.11060v3) and the chain and center construction of [3460](https://github.com/blakestone-x/math/blob/84d68d13f830d0937eb456e90de13f65994f1949/Kneser-Pollard/asymptotic-rigidity-planar-discrete-carries-3460/theorem.md). This gives a deliberately weak finite margin adequate for the one-system shell gate, not an optimized stability rate.

## Appendix E. Explicit local shell gate

**Lemma.** Let \(b\ge10^{30}\), and let \(X\) be a maximizing complete planar digit system modulo \(b\). If for an integer \(M\) invertible modulo \(b\) one has \(|X\triangle MD_b|\le10^{-30}b^2\), then \(X=M' D_b\) for an allowed integer matrix \(M'\). In particular its score is the exact formula in [3461]. All perimeter, overlap and boundary coordinates below refer to [3461] §§2–6.

Put \(e=10^{-30}\). We use the following deliberately large uniform bounds.

1. The rough overlap error on \(\Gamma\) satisfies \(|\rho(z)-G(z)|\le 10^4 b\). The same constant, or \(2\cdot10^4 b\), suffices replacing \(\rho(z)\) by the \(D_b\)-pair overlap. Indeed the difference is confined to unit lattice squares that meet the at most 12 supporting segments of \(H_b\cap(z-H_b)\), together with the lattice boundary ties. In original \((x,y)\) coordinates all relevant squares lie in \([-b-2,b+2]^2\); for each primitive integer normal from \(\pm(2,-1),\pm(-1,2),\pm(1,1)\), fixing the other integer coordinate gives fewer than 20 possible centers within distance two of that supporting line. Thus the boundary square count is at most \(12\cdot20(2b+5)\). Half-open versus even reference weights have at most \(6(b+1)\) exceptional boundary points, and alter a fixed overlap by at most twice that count. The estimate covers degenerate intersection too.
2. If \(K\le b/100\) and \(|q(z)-b|\le K\), the refined error of [3461] (4) can be taken \(10^7(K+1)\). To bound the half-plane cancellation error numerically, opposite parallel supporting lines are separated in original Euclidean coordinates by at least \((b-K)/\sqrt5\), and distinct nonparallel angles have sine at least \(3/5\). Unit square centers within distance two of two nonparallel lines are therefore within Euclidean distance ten of their intersection, at most \(441\) centers per pair. Endpoint discrepancies of a supporting segment occur only in another such intersection neighborhood, conservatively increasing the radius to twenty, hence at most \(1681\cdot66\) centers overall. Along each remaining side the normal-offset integer layers outside \(|j|\le4\) have zero square discrepancy, and the projection count on each layer differs from side length divided by primitive-line spacing by at most two. Odd layer cancellation costs less than \(12\cdot9\cdot4\) units, aside from the already bounded endpoints. Weighted product versus the half-weight polygon adds bounded vertex and transverse intersection discrepancies and at most \(12(K+2)\) coincident-edge discrepancies by the literal overlap length \((b-q)_+\). These estimates fit \(10^7(K+1)\).
3. The point substitution Taylor error in [3461] (1) is at most \(64\): each higher monomial has at least two points from the two-element changed set, and specifying their slots and values fixes the remaining point. The derivative Lipschitz bound with factor six is exact by expanding convolutions.

Any digit outside \(M\mathbb Z^2\) can be replaced with its same-residue element of \(MD_b\). There are at most \(e b^2\) outside digits; every lost triple containing the changed digit has another outside digit. Summing over the three choices of the changed slot and the two other slots bounds the loss by \(6e b^2\). The new output by itself gives at least \(b^2/3-2\cdot10^4 b-2e b^2\) gains, from the two unchanged common input slots and the rough overlap bound. This is a strict net improvement. Thus pull back by \(M\) without losing any digit; the resulting maximizing \(Y\) has \(|Y\triangle D_b|\le e b^2\).

Write \(L,S,K\) as in [3461] §4. The even weight \(B\) differs in \(\ell^1\) from \(1_Y\) by at most \(2L+12b\), since each exterior point may be replaced by a closed representative and then only the boundary differs. For one exterior point, compare its score with a closed partner. By the rough overlap, the comparisons just bounded exclude \(q\ge2b\), since the score gain there is at least \(b^2-6\cdot10^4 b-12(2L+12b)-64>0\). At remaining depth \(k\), [3461] (3) gives real derivative gain at least \(bk\), so
\[
                 bk\le24L+(6\cdot10^4+144)b+64 .
\]
In particular \(K+1\le 2K_0(1+L/b)\) for \(K_0=10^6\), and \(K\le b/100\).

The collective estimate [3461] (9) has a remainder bounded by \(C_2 L(K+1)^2\) with \(C_2=10^9\) using these constants. Here are sufficient literal counts. The refined overlap in each of the two partner endpoints gives at most \(6\cdot10^7(K+1)\) error per moved point; the squared term is at most \(2K^2\). For a fixed exterior pair, the bad parameter windows (10) have at most \(4(40(K+1)+3)\) integers per layer. Including six facings with at most \(2K+1\) layers gives fewer than \(4000(K+1)^2\) second pairs, counting boundary and exterior pairs, and at most six vertex terms. A quadratic coefficient has absolute value at most twelve before replacing it by \(2\) or \(-1\), so both orders cost under \(120000(K+1)^2\) per exterior pair. For the cubic difference, telescope the three slots one at a time; the changed point has two choices per exterior pair and either other endpoint is covered by the same bad-pair windows. Off the windows the third point cannot lie in the common shell. That point is uniquely determined and has weight at most one in the remaining perturbation. Even including vertices and both second endpoints costs less than \(10^6(K+1)^2\) per moved pair. These generously fit \(C_2\).

Use [3461] (6) with capacity \(A=(b+K)/3+1\) and side count \(m\le b/3+1\). Since \(K/b\le1/100\), we have \(6A\le2.05b\), \(3A\ge b\), and \(4m\le1.35b\) at the stated base. The main bound is
\[
 -3bS+4mL+6A(S-L/2)\le-.95 bS+.35bL\le-.60bS .
\]
Also \(S\ge L/2+L^2/(12A)\ge L(1+L/b)/12\), because \(A\le b\). Thus for \(L>0\) the relative remainder is bounded by
\[
       \frac{C_2L(K+1)^2}{bS}
       \le 48 C_2K_0^2(1/b+e)<.01 .
\]
The simultaneous substitution to the closed partners strictly improves the score if \(L>0\), impossible. Therefore \(Y\subset H_b\). The exact closed-choice comparison of [3461] §6 holds whenever \(m>0\), and at that point proves the claimed classification. No asymptotic-to-finite approximation is used for the last boundary comparison.

Dependency: [exact eventual planar discrete carries 3461](https://github.com/blakestone-x/math/blob/3aa0141ce231c0f634abd9e2f66e3fb45ba7cd91/Kneser-Pollard/exact-eventual-planar-discrete-carries-3461/theorem.md), exact SHA-256 32a80a78e1ab7b511aa91e59c186fe52ed04367f4b4699ada537a2dc5359e294.

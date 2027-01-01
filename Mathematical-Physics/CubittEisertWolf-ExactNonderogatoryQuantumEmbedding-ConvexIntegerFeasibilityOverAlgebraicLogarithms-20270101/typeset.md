# Exact integer feasibility over algebraic logarithms and the exact nonderogatory quantum-channel embedding problem

Blake Stone — 1 January 2027

## Abstract

Cubitt, Eisert and Wolf's quantum-channel Markovianity problem has a precision-sensitive integer semidefinite formulation, with exact feasibility at the logarithm branches distinguished from its experimentally robust finite-precision version. We prove an exact decision algorithm for every finite algebraic nonderogatory quantum channel (including nonsemisimple channels having one Jordan block per eigenvalue), conditional on Schanuel's conjecture. No a priori cutoff on Hamiltonian windings is used. The key general theorem is a decision algorithm for integer feasibility of any convex semialgebraic set whose finite coefficient list is algebraic over a field of logarithms and arguments of algebraic numbers. Under Schanuel, the required real field and its real closure have exact computational presentations; rational affine relations among their algebraic elements are computable. The full-dimensional integer search uses a dovetail with flatness separation, while the lower-dimensional case uses exact affine-hull equations over that field, expanded into rational equations, and integer Smith normal form. This applies to open, closed, mixed, bounded and unbounded convex regions. For diagonalizable nonderogatory channels whose eigenvalue moduli are rational powers of a single positive algebraic number and whose phases are roots of unity, the same exact quantum algorithm is unconditional by the Gelfond–Schneider theorem. The result does not cover general derogatory channels or assert a polynomial complexity bound.

## 1. Actual source and exact scope

Let a quantum channel be a complex-linear completely positive trace-preserving map \(\Phi:M_d(\mathbb C)\to M_d(\mathbb C)\). We ask whether there is a time-independent GKSL generator \(L\) with \(\Phi=e^L\). This is the exact embedding question, not whether \(\Phi\) has some time-dependent Markovian implementation or whether it lies within a prescribed positive tolerance of Markovian channels. Time is normalized to one, with arbitrary time rescaled into L. The input is a finite matrix of algebraic complex numbers, specified by exact isolating data, defining \(\Phi\) in the usual matrix-unit basis. We may check the CPTP condition by algebraic arithmetic first. The term nonderogatory means minimal polynomial equals characteristic polynomial, equivalently each distinct eigenvalue has exactly one Jordan block. It includes every simple-spectrum channel and some nondiagonalizable channels. No assertion for general repeated eigenspaces is made.

Cubitt, Eisert and Wolf [CEW12] give the integer semidefinite formulation of the channel-logarithm problem, prove NP-hardness and give practical precision-sensitive algorithms. Their actual preprint arXiv:0908.2128, equations (5), (9)–(10), and §5, Algorithm 26 and Theorem 29, explicitly uses finite-precision coefficients \(\widetilde L_0,\widetilde A_c\), to which the Khachiyan–Porkolab integer semidefinite algorithm is applied. The bound on the absolute integer windings in their displayed (66)–(67) on printed pp.41–42 depends on the precision parameter; their theorem is a robust problem with positive prescribed tolerance. In particular this does not provide an exact integer-feasibility decision for the possibly transcendental entries of the actual logarithm. We use their same conditional complete positivity and integer branch mechanism, crediting it directly, not claiming either the first integer SDP or the first Markovianity algorithm. We instead close the exact decision gap for the nonderogatory domain and the stated unconditional subclass.

Khachiyan–Porkolab [KP00] give much stronger quantitative results for integer polynomial coefficients and fixed dimensions. We do not replace those algorithms or claim a new classical rational-coefficient result. Hosseinian–Schaefer [HS26, Theorem 3 and Eq. (8)] give exact coefficient splitting for polynomial equality systems at integer inputs involving roots of integers and certain algebraic/exponential coefficients. This is a direct antecedent to the rational-relation reduction. We extend that equality idea to full algebraic-function coefficient extensions and combine it with affine hull computation and convex flatness to decide arbitrary strict/nonstrict convex feasibility. Our mechanism only targets exact logarithmic coefficients, where a precision-based replacement is not generally equivalent to exact feasibility and a lower-dimensional affine hull can contain irrational equations.

We assume the precise classical Schanuel conjecture: if \(z_1,\ldots,z_m\) are linearly independent over \(\mathbb Q\), then the transcendence degree of \(\mathbb Q(z_1,\ldots,z_m,e^{z_1},\ldots,e^{z_m})\) is at least m. Any later report of its proof is a separate foundational issue; the algorithm here is conditional and does not require accepting an announcement as independently verified.

## 2. The exact coefficient field

We first formulate the algorithmic property needed by the integer geometric argument.

An effective real field F is represented by finite symbolic data with exact arithmetic and a terminating order/equality test, together with real approximations to its represented numbers. Require in addition the following property:

**Rational relation property (R).** For any finite list \(a_0,\ldots,a_n\) of elements algebraic over F, given by effective real algebraic extension data, one can compute a finite rational homogeneous linear system on \((q_0,\ldots,q_n)\in\mathbb Q^{n+1}\) defining exactly
\[
                    \sum_{j=0}^n q_j a_j=0.
                    \tag{1}
\]
The algorithm can use any effective presentation of the real closure of F; its output may involve many rational equations. This property is stronger than simply deciding the sign of each proposed rational linear form: we must produce all rational relations at once.

### 2.1. A logarithmic coefficient presentation under Schanuel

Fix a finite list of complex logarithms \(w_j\) of nonzero algebraic complex numbers \(\alpha_j\), with specified branches (e.g. principal values, conjugates, and integer shifts), so \(e^{w_j}=\alpha_j\). The branches can be approximated with certified error, and their conjugates can be appended if absent. We include \(i\pi\), a logarithm of -1, if required, and its conjugate. There is an effective computation of the rational linear relation space among the \(w_j\), without Schanuel:

1. Compute the integral multiplicative relation lattice \(M=\{v\in\mathbb Z^m:\prod_j\alpha_j^{v_j}=1\}\) using standard effective multiplicative-dependence algorithms for algebraic numbers (all numbers lie in an explicitly computed finite number field; use ideals and the finite-rank unit group). This includes torsion in the output relations, not merely equality modulo roots of unity.
2. On each integral basis vector v of M, the sum \(\sum_jv_jw_j\) must be \(2\pi i\) times an integer. Determine that integer exactly by approximation with error in its ratio to \(2\pi i\) less than 1/3. This terminates since the branch values and \(\pi\) are computable and the sum is known a priori to have integer winding. This defines an integral homomorphism \(M\to\mathbb Z\).
3. The kernel is exactly all integral additive relations. Rational relations are its rational span (clear denominators). Thus Gaussian elimination yields a rational basis of the finite-dimensional \(\mathbb Q\)-span V of the \(w_j\).

The list is conjugation-stable, so complex conjugation is a rational linear involution on V computable from this relation matrix. Choose rational bases of its +1 and -1 eigenspaces. Elements of the +1 space are real; elements of the -1 space are purely imaginary, and multiplication by \(-i\) makes them real. The resulting real numbers \(t_1,\ldots,t_s\) are algebraic-linear invertible transformations of a rational basis of V. Every element of that rational basis is a rational linear combination of algebraic logarithms, so its exponential is algebraic (choose a common integer denominator). Schanuel makes the rationally independent basis algebraically independent over \(\overline{\mathbb Q}\). The invertible algebraic transformation preserves independence. Therefore the real t's are algebraically independent and all the real and imaginary parts of the original logarithms, including the real number \(\pi\), lie in
\[
      F=\overline{\mathbb Q}\cap\mathbb R\;(t_1,\ldots,t_s).
      \tag{2}
\]
Here and below the notation means the rational function field over the real algebraic numbers, evaluated at the indicated real tuple. If s=0 it is simply the real algebraic numbers.

This is an effective ordered field. A nonzero rational function has a nonzero value by algebraic independence; equality is formal rational-function equality with algebraic coefficients. Its nonzero sign is computed by increasingly accurate numerical intervals until zero is excluded. We know independently that this loop halts. The real closure of F is computable by standard effective algebraic extension and real-root isolation procedures, or equivalently by representing real algebraic elements using defining polynomials and rational isolating intervals and using the exact ordered-field operations. The embedding is into the ordinary reals: rational isolating endpoints exist for every finite collection of distinct real roots. The usual Sturm algorithms over the effective ordered field and exact sign computations identify them. Quantifier elimination and semialgebraic sample point procedures over this field are consequently effective.

We record why property (R) holds, including the potentially nonrational affine equations that arise later. Each finite list of algebraic-over-F elements is contained in a finite algebraic extension of a field
\[
                 K_0(T_1,\ldots,T_s),
                 \tag{3}
\]
where \(K_0\) is an explicitly computable real number field containing the finitely many algebraic coefficients used in the defining data. It suffices to take a compositum of their number fields; formal variables T are identified with t. Real algebraic extension computations can be carried out over this smaller field, with the same exact order by approximation. We may present the finite extension by a tower of fields generated by the chosen real roots, each minimal polynomial found by effective factorization over the preceding finitely generated field and root isolation with the chosen embedding. Factorization and finite extension arithmetic over finitely generated characteristic-zero number/function fields are standard exact algebraic algorithms. Alternatively combine the tower into a primitive element by the standard separability construction. In either presentation we obtain a basis \(v_1,\ldots,v_D\) over (3) and exact expressions
\[
        a_j=\sum_{k=1}^D v_k r_{jk}(T),\qquad
        r_{jk}(T)\in K_0(T_1,\ldots,T_s).
        \tag{4}
\]
For rational q, equation (1) is equivalent to \(\sum_jq_j r_{jk}(T)=0\) in the rational function field for every k, by independence of the field basis. Clear denominators separately in each equation. Algebraic independence of T makes these polynomial equations equivalent to the vanishing of every coefficient. Expand each coefficient in a rational basis of the number field \(K_0\); the resulting equations on q are rational linear equations. This proves (R), with a terminating algorithm. In particular it remains valid for elements produced by sample-point algorithms, not just for the original logarithmic entries.

We make no complexity claim for this field presentation. Both primitive-element arithmetic and exact sign determination may be expensive. The crucial point is termination, not complexity.

### 2.2. An unconditional special coefficient field

If the needed coefficient field is the real algebraic numbers evaluated at a single **known transcendental** real number t with certified approximations, the same arguments give all properties unconditionally. Algebraic independence for one variable is precisely transcendence. For every positive algebraic \(a\ne1\),
\[
                       t=\frac{\log a}{\pi}
                       \tag{5}
\]
is transcendental unconditionally: if t were algebraic, then \(-it\) is an algebraic irrational number, and the value \(e^{i\pi(-it)}=a\) of \((-1)^{-it}\) would be transcendental by Gelfond–Schneider, a contradiction. This argument uses the particular logarithm \(i\pi\) of -1, and Gelfond–Schneider applies to every value. Thus (5) has the required effective field presentation. The case requiring no transcendental parameter is simply algebraic arithmetic.

A second unconditional family, relevant to [HS26], is the field generated by exponentials of any given finite list of real algebraic exponents. Choose a rational basis of their rational span by number-field linear algebra. For rationally independent real algebraic basis exponents \(b_1,\ldots,b_m\), the numbers \(e^{b_i}\) are algebraically independent over the algebraic numbers: any nonzero polynomial relation would give a nontrivial algebraic linear combination of exponentials of the distinct algebraic numbers \(\sum_i n_i b_i\), contrary to Lindemann–Weierstrass. The exponentials of the original exponents are algebraic over that field (rational power products with positive real roots). Thus the same exact ordered-field and rational relation algorithms apply unconditionally to their algebraic closure inside the reals. Theorem 1 below covers these coefficients, beyond equality-only splitting.

## 3. General exact convex integer feasibility

**Theorem 1.** Let F be an effectively ordered subfield of \(\mathbb R\) with the effective real closure and rational relation property (R) established above. Given a finite semialgebraic formula (with arbitrary real quantifiers allowed) over that real closure defining a convex set \(C\subseteq\mathbb R^n\), one can decide whether \(C\cap\mathbb Z^n\) is empty, and return an integer point if it is not. This includes lower-dimensional C, unbounded C, and sets defined by strict or nonstrict conditions. In particular, under Schanuel it applies to all finite algebraic-logarithmic coefficient lists of §2.1.

We assume convexity as a promise; it could also be checked by quantifier elimination, writing the universal line segment property. The real closure is elementary in the real closed field of reals, so its quantifier elimination and samples describe the same nonemptiness and universal properties for the actual real set C.

We prove the theorem by induction on n. For n=0 just test the defining formula; the unique 0-dimensional integer vector is feasible precisely when it holds. For n>0 test emptiness by real quantifier elimination. If empty, return no. Otherwise compute the affine hull over the effective real closure as follows. Obtain one sample point. At each step test by QE whether there is a point of C outside the affine span of the sample points already obtained and, if so, obtain one by semialgebraic sampling. At most n more points suffice; the final affine span is exactly the real affine hull of C, since the search ends only after its containment condition has been certified over the reals. Gaussian elimination finds finite normal equations
\[
                         A x=b
                         \tag{6}
\]
over the real closure defining that span. Write its dimension as r.

### 3.1. Lower-dimensional affine hull

If r<n, equation (6) has at least one nonzero row coefficient. Apply property (R) to each row, taking \(a_0=-b_i\), \(a_j=A_{ij}\). Setting \(q_0=1\), \(q_j=x_j\) yields finitely many rational affine equations exactly equivalent to that row on rational vectors. Collect the equations over all rows and clear denominators, giving an integer system \(Gx=h\) on \(\mathbb Z^n\). Its integer solutions are exactly the integer points of the affine hull, not just approximations or a rational relaxation of (6).

Compute Smith normal form over the integers. If no solution exists, return no. Otherwise it gives a particular integer solution \(x_0\) and an integer matrix B with independent columns forming a lattice basis of the integral homogeneous solutions, so all integer solutions are exactly
\[
                         x=x_0+Bz,\quad z\in\mathbb Z^k .
                         \tag{7}
\]
Here k<n: because (6) has a nonzero coefficient row, its restriction to rational unknowns cannot be the identity equation for all \(x\in\mathbb Q^n\). If all coefficient equations in G had zero variable part, then every \(A_{ij}\) would vanish by the rational-function coefficient reconstruction, contradiction. In the soluble case at least one genuinely nonzero rational coefficient row remains. Thus rank G is positive. Substitute (7) into the original formula. The resulting set in \(\mathbb R^k\) is convex and semialgebraic over the same field. Apply the induction hypothesis, returning the image of an integer witness if found. This handles irrational affine hulls exactly, even when their intersection with the rational points is a single point or empty.

### 3.2. Full-dimensional case, including unbounded sets

Suppose r=n. We use only the qualitative classical flatness theorem [KL88]: for each n there is a finite constant f(n) such that every full-dimensional **compact convex body** disjoint from \(\mathbb Z^n\) has a nonzero integral direction a with width at most f(n). No effective numerical value of f(n) is needed. We first derive the corresponding existence of a finite-width direction for a possibly nonclosed, unbounded, full-dimensional convex set C without integer points.

Since C is convex and full-dimensional, it has nonempty interior (take n+1 affinely independent points and their simplex). Choose one closed ball B of positive radius r_0 contained in its interior. The interior of C exhausts by nested compact convex sets containing B. Explicitly, let \(O=\operatorname{int} C\), and for increasing R let
\[
 C_R=\{x:\|x\|\le R,\ \operatorname{dist}(x,\mathbb R^n\setminus O)\ge 1/R\}.
 \tag{8}
\]
If O is all space, use the ball alone. Each is closed, bounded and convex: the distance condition is equivalent to the open ball of radius 1/R about x lying in O, an intersection of translates of the convex set, and its closedness follows from continuity of the distance. For sufficiently large R it contains B, it is increasing with R, and its union is O. Because C has no integer point, neither does any C_R. Flatness for C_R gives nonzero integral a_R with width at most f(n). Since every C_R contains B, its width is at least \(2r_0\|a_R\|\). Therefore only finitely many integer vectors can occur. One fixed nonzero a occurs along an unbounded subsequence of R. For any x,y in O, eventually both lie in C_R, which proves \(|a\cdot(x-y)|\le f(n)\). Since a full-dimensional convex set is contained in the closure of its interior (move a point a short distance toward an interior point), this bound holds on C. In particular \(a\cdot C\) is bounded. This reasoning also applies to open sets approaching boundary lattice points, as required; we never assume the closure is lattice-free.

Our actual algorithm does not need to construct (8), the ball B or the flatness bound. Dovetail the following two terminating-per-candidate searches:
- Enumerate all \(z\in\mathbb Z^n\), test the formula for z by real QE, and halt yes on a feasible z.
- Enumerate all \(a\in\mathbb Z^n\setminus\{0\}\) and all positive integers M, test by QE the universal statement \(C\subseteq\{x: -M\le a\cdot x\le M\}\), and halt this search at the first certified pair.

If C has an integer point, the first search eventually succeeds unless the second finishes sooner. If C has no integer point, the flatness argument proves that the second search eventually succeeds. Therefore the dovetail always terminates at one of these two outcomes. If it is a positive witness, return it. If it is a certified finite-width direction, branch over the finitely many integers j with \(-M\le j\le M\). For each solve the rational integer equation \(a\cdot x=j\) by Smith normal form, skipping empty integer slices. Each soluble slice has an integral affine parametrization in n−1 variables (a nonzero integer row has rational rank one). Substitute it into C's formula and use induction, which terminates on every slice. At least one slice has a witness if and only if C has one, because \(a\cdot z\) must be integral for integer z. Thus the search is complete, and the finite recursion tree proves termination even in unbounded regions.

This proof avoids any unsupported finite integer bound calculated from approximate transcendental coefficients. It also does not mistake rational feasibility of a lower-dimensional hull for integer feasibility.

### 3.3. Integer optimization, when a minimum is attained

One immediate reusable corollary is exact **integer objective threshold decision** for every convex semialgebraic instance over this coefficient field with a semialgebraic objective whose given threshold sublevel set is convex (in particular a convex objective). Intersect C with that sublevel formula and apply Theorem 1. If the objective is an integral affine form and a feasible point and finite lower bound exist, the minimum is attained among integer objective values, and one can find it without any bound supplied in advance: find a feasible point; search integer thresholds downward until an infeasible threshold is found, then binary search or take the last feasible one. No claim of exact general real-valued objective minimization without additional assumptions is made.

## 4. Exact quantum embedding

A Hermitian basis of \(M_d(\mathbb C)\), for instance the matrix-unit diagonal basis together with symmetric and imaginary antisymmetric pairs, has algebraic coordinates. With that basis, a Hermiticity-preserving complex-linear map corresponds to a real matrix of size n=d², and its algebraic coefficients are real algebraic numbers when the input has algebraic complex coefficients. A linear map in these coordinates corresponds to a valid potential quantum generator if it maps Hermitians to Hermitians, is trace annihilating and is conditionally completely positive. The last condition is
\[
    \Pi J(L)\Pi\succeq0,\qquad
    J(L)=\sum_{i,j=1}^d E_{ij}\otimes L(E_{ij}),\quad
    \Pi=I-\frac{|\Omega\rangle\langle\Omega|}{d},
    \quad |\Omega\rangle=\sum_{i=1}^d e_i\otimes e_i .
    \tag{9}
\]
These are exactly the standard finite-dimensional GKSL characterization [GKS76,L76,CEW12]. Here J(L) is Hermitian for Hermiticity-preserving L; the condition means positivity on the perpendicular complement of \(|\Omega\rangle\). For algebraic-logarithmic entries, Hermitian positive semidefiniteness is a finite semialgebraic condition on real and imaginary parts (all principal minors nonnegative). Thus the set of L satisfying these conditions is convex and semialgebraic in real matrix coordinates. No finite precision replacement is involved.

**Theorem 2.** Conditional on Schanuel's conjecture, there is an exact terminating decision algorithm for whether an arbitrary algebraic nonderogatory CPTP map \(\Phi:M_d(\mathbb C)\to M_d(\mathbb C)\) has a time-independent GKSL logarithm. If yes the algorithm outputs one exactly, by algebraic data, specified algebraic logarithms and integer windings. The algorithm does not require simple spectrum.

Here is the logarithm classification in precisely that domain. Compute the matrix of \(\Phi\) in the Hermitian basis, and its algebraic Jordan decomposition. If \(\Phi\) is singular there is no logarithm at all, since a matrix exponential is invertible. Henceforth it is invertible. For a distinct eigenvalue \(\lambda\), let \(P_\lambda\) denote the primary spectral projection and \(N_\lambda=(\Phi-\lambda I)P_\lambda\) the nilpotent part, with block size m_λ. These are algebraic matrices computable by primary decomposition or Hermite interpolation.

For any (not necessarily Hermiticity-preserving) logarithm L of \(\Phi\), L commutes with its exponential, hence preserves the primary spaces. On the primary space of λ, the commutant of a single Jordan block consists exactly of polynomials in its nilpotent Jordan matrix. This follows directly by comparing entries with the standard Jordan shift, which gives upper triangular Toeplitz form. Thus \(L\) on that block equals \(cI+Q(N)\) with Q nilpotent and no constant term. The equation \(e^L=\lambda I+N\) forces \(e^c=\lambda\), and the exponential and logarithm finite polynomials on nilpotent matrices are inverse to each other (the scalar formal power series identities reduce modulo the nilpotence degree). Hence every possible logarithm is precisely
\[
  L=\sum_{\lambda}\left[
  (w_\lambda+2\pi i k_\lambda)P_\lambda+
  \sum_{j=1}^{m_\lambda-1}\frac{(-1)^{j+1}}{j\lambda^j}N_\lambda^j
  \right],\quad k_\lambda\in\mathbb Z,
  \tag{10}
\]
where \(w_\lambda\) is any fixed logarithm of λ. Conversely all choices in (10) exponentiate exactly to \(\Phi\), because the primary blocks are mutually orthogonal algebraically (their products vanish) and the nilpotent logarithm formula is exact. Repeated eigenspaces with several Jordan blocks would allow extra branch projections and possibly nonconvex continuous choices; the single-block assumption is exactly what excludes this issue.

Hermiticity preservation means reality of L in the Hermitian basis. Complex conjugation pairs the primary projections and nilpotent parts of conjugate eigenvalues since \(\Phi\) is real. For a positive real λ, its primary block is defined over the reals, and the unique allowed real logarithm scalar is \(\log\lambda\) (so k=0 for this chosen branch). For negative real λ no real block logarithm can exist with one Jordan block: its scalar part in the polynomial representation must be real, whose exponential cannot be negative. In that case immediately return no. For each nonreal conjugate pair choose a branch w on one member and its conjugate on the other; reality then forces opposite windings, with no other restriction. All allowable real logs therefore form an exact lattice-affine family
\[
                          L(k)=L_0+2\pi\sum_{c=1}^s k_c A_c ,
                          \quad k\in\mathbb Z^s,
                          \tag{11}
\]
where the fixed real algebraic matrices \(A_c=i(P_{\lambda_c}-P_{\bar\lambda_c})\) are computed from the selected representatives and \(L_0\) is the branch-zero real logarithm including all nilpotent terms. On a positive real primary block the chosen log is real; on nonreal pairs the formulas are conjugate, so (11) is real for every real k, not just integer k. Its exponentiation identity is asserted only for integer k.

Impose on (11) the linear trace-annihilating constraints and semidefinite condition (9), using real/imaginary part coordinates. These give a convex semialgebraic set \(C\subseteq\mathbb R^s\), all coefficients algebraic over the field of real and imaginary parts of the chosen logarithms, along with \(\pi\). By §2.1 under Schanuel, this is exactly an instance of Theorem 1. Decide \(C\cap\mathbb Z^s\). A yes witness k gives a GKSL L(k) whose exponential equals the input \(\Phi\), and any GKSL logarithm must arise this way by (10)–(11). Thus both directions are exact. The s=0 case uses ordinary real QE as part of the theorem. The algorithm covers arbitrary dimension and no full-Choi-rank hypothesis is imposed. If the input is merely a numerical approximation rather than exact algebraic data, the exact problem has not been specified; the theorem does not supersede the physical precision formulation [CEW12].

The set of integer windings need not be bounded: a Hamiltonian direction can be added without changing the dissipative trace or the channel after a full turn. Unlike the classical finite stochastic generator, quantum trace dissipation cannot in general bound every Hamiltonian matrix coefficient. This is why an argument based only on a finite branch cutoff is not used here.

## 5. Unconditional class of diagonalizable channels

**Theorem 3.** Suppose the input algebraic CPTP map is nonderogatory and diagonalizable (thus has distinct eigenvalues), and each nonzero eigenvalue has the form
\[
                       \lambda=a^{r_\lambda}\zeta_\lambda,
                       \quad r_\lambda\in\mathbb Q,
                       \tag{12}
\]
for a common positive real algebraic a≠1 and a root of unity \(\zeta_\lambda\). Then the exact decision and output of Theorem 2 hold unconditionally. The degenerate class in which every eigenvalue has modulus one is also covered unconditionally. The representation (12) can be supplied, or recognized and constructed effectively.

For recognition, compute each algebraic positive modulus \(b_\lambda=|\lambda|\) and the phase \(\lambda/b_\lambda\). Root-of-unity recognition and its order are effective for algebraic numbers, e.g. by computing the torsion subgroup of the finite number field containing them. If all b's are one, it is the modulus-one case. Otherwise find a nontrivial b_λ and take it as a. Effective multiplicative relation computation verifies whether each other modulus is a rational power of a (find nonzero integer relation \(b_\mu^v=a^u\) with \(v\ne0\)). Positivity gives the intended real rational power, not another complex root. This is equivalent to the existence of a common a as in (12). Check all nonzero eigenvalues; singular channels already return no.

Every root-of-unity phase can be written exactly as \(e^{i\pi s_\lambda}\) with rational \(s_\lambda\), using its order and comparing algebraic powers with the given phase, or by isolating the argument and selecting the congruent integer. Choose branches conjugately and use real positive logs on the real positive eigenvalues, rejecting negative real ones as before. The diagonalizability assumption removes all nilpotent terms in (10). It follows that the real matrices in (11) can be written
\[
                     L(k)= (\log a)D+\pi\left(E+2\sum_c k_c A_c\right)
                     \tag{13}
\]
with real algebraic D,E,A_c. If all moduli are one take D=0. Since the GKSL conditions are homogeneous under positive scalar multiplication, \(L(k)\) is GKSL if and only if
\[
                       L(k)/\pi = t D+E+2\sum_c k_c A_c
                       \tag{14}
\]
is GKSL, where t is (5). In the nontrivial modulus case this has all coefficients in the effective ordered field of §2.2; Gelfond–Schneider proves the independence required by that section with no Schanuel assumption. In the modulus-one case the normalized LMI is wholly algebraic. Theorem 1 therefore decides integer feasibility unconditionally, proving Theorem 3. Importantly, we return the original L(k), not the normalized L(k)/π, since (14) was only used to test membership in the generator cone and its exponential need not equal the input.

For a nondiagonalizable channel, the nilpotent polynomial terms give additional algebraic coefficients in (10) which, upon division by π, require an additional parameter 1/π; we do not extend the unconditional argument (14) to that case. The conditional theorem remains valid for nonderogatory Jordan blocks.

## 6. All algebraic channels with a prescribed generator-norm bound

There is a further exact finite-branch result for entirely arbitrary Jordan multiplicities, conditional on Schanuel, when the physical generator-norm bound is supplied in the input. This is distinct from the unbounded-winding conclusion of Theorem 2.

**Theorem 4.** Given any algebraic CPTP map, not necessarily nonderogatory, and a nonnegative rational \(M\), one can decide exactly under Schanuel whether some GKSL logarithm L has Frobenius norm at most M in an orthonormal Hermitian operator basis. If yes, one can output exact algebraic-over-the-logarithmic-field data for a witness generator. There is no promise of complete positivity with a strictly positive margin. Without a supplied finite norm bound this theorem does not decide all derogatory channels.

To prove this, use an orthonormal Hermitian basis with algebraic entries (normalize the symmetric and antisymmetric matrix-unit pairs by \(\sqrt2\)). Reject singular inputs. Compute algebraic primary projections \(P_\lambda\) and nilpotent parts \(N_\lambda\), now allowing arbitrarily many Jordan blocks in each primary space; let \(m_\lambda\) be the largest block size there. Fix the complex primary logarithm
\[
 L_0=\sum_\lambda\left[w_\lambda P_\lambda+
  \sum_{j=1}^{m_\lambda-1}\frac{(-1)^{j+1}}{j\lambda^j}N_\lambda^j\right]
 \tag{15}
\]
using principal arguments of absolute value at most \(\pi\). It is a polynomial in \(\Phi\) with coefficients in the complex algebraic-logarithmic field, and exponentiates to \(\Phi\). For any matrix logarithm L, L commutes with \(\Phi\) and hence with \(L_0\), even in the derogatory case. Consequently \(S=L-L_0\) satisfies \(e^S=I\). Every complex matrix with exponential identity is diagonalizable, with eigenvalues in \(2\pi i\mathbb Z\): in its Jordan form, the scalar exponential is one and any nilpotent block would satisfy \(e^N=I\), hence N=0 by the inverse finite nilpotent logarithm polynomial. The spectral projections of S commute with \(\Phi\). Taking products with the primary projections of \(\Phi\) gives a decomposition into commuting branch subspaces with projections \(Q_{\lambda,k}\) such that
\[
  L=L_0+2\pi i\sum_{\lambda,k} kQ_{\lambda,k}.
 \tag{16}
\]
For each λ, the \(Q_{\lambda,k}\) are pairwise annihilating idempotents, sum to \(P_\lambda\), and commute with \(\Phi\); they may have rank zero. They are not required to be orthogonal in the Hilbert space sense.

Every nonzero branch subspace has eigenvalue \(w_\lambda+2\pi i k\) for L, because on that subspace the other term in (15) is nilpotent. Since every eigenvalue has modulus bounded by the Frobenius norm, \(|2\pi k|\le M+\pi\). In particular \(|k|\le B=\lceil M\rceil+1\) is a valid explicit finite bound. Introduce variables for all complex entries of every \(Q_{\lambda,k}\) in this finite range. Impose polynomial equations for their idempotence, both orders of pairwise annihilation, commutation with \(\Phi\), and their sum; also constrain \(P_\lambda Q_{\lambda,k}=Q_{\lambda,k}P_\lambda=Q_{\lambda,k}\), so products between different primary spaces vanish. Conversely any such family gives (16) with \(e^L=\Phi\), because the idempotent sum makes S diagonalizable with the specified integer eigenvalues commuting with \(L_0\). Thus it includes all continuous projector choices and not just a finite list of canonical Jordan bases.

Finally impose reality of (16) in the Hermitian basis, the trace-annihilation and positivity conditions (9), and \(\sum_{ij}|L_{ij}|^2\le M^2\). These are finite polynomial conditions on real and imaginary parts of the variables over the effective field of §2.1. Real quantifier elimination decides them, and semialgebraic samples give an exact witness. This procedure does not invoke convex integer feasibility, since the finite branch decomposition has removed the integer search and the projector constraints themselves need not be convex. It is analogous to the exact finite branch and projector mechanism for algebraic stochastic matrices in [S27]; it is not a new classification of unrestricted quantum generator logarithms.

## 7. Exact elementary test instances

The integer geometric argument is not only a bounded-body method. For instance in R² the convex unbounded strip
\[
                 1/3<x<2/3,\qquad y\in\mathbb R
\]
has no integer points, and the direction (1,0) certifies finite branching. The affine line \(y=\sqrt2 x+1/2\) has no integer point: expansion in the number-field basis \(1,\sqrt2\) forces x=0 and y=1/2. For a transcendental t of §2, the line \(y=t x+1\) has exactly one rational or integer point, (0,1), by formal coefficient comparison. The strip \(0<y-tx<1/10\) with irrational t has integer points by density of the fractional parts; an algorithm need not find a finite-width direction because enumerating a witness eventually succeeds. These checks illustrate why replacing an exact affine equation by a small interval cannot be used as an exact feasibility test.

For a quantum simple-spectrum example, take the qubit Pauli channel diagonal in the Hermitian Pauli basis with eigenvalues \(1,\lambda_1,\lambda_2,\lambda_3\), with each \(\lambda_j\) distinct and positive. In that basis (10) gives the sole real logarithm with entries \(0,\log\lambda_1,\log\lambda_2,\log\lambda_3\). A Pauli generator \(L(\rho)=\sum_{i=1}^3\gamma_i(\sigma_i\rho\sigma_i-\rho)\) has action \(-2(\gamma_j+\gamma_k)\) on the remaining Pauli direction, so the rates are \(\gamma_i=(\log\lambda_i-\log\lambda_j-\log\lambda_k)/4\). The exact condition is \(\lambda_i\ge\lambda_j\lambda_k\) for all i. As a check of necessity, these rates are precisely the diagonal entries of the compressed Choi form in the Bell basis up to positive normalization, so no different representation can evade nonnegativity. This also follows directly by Pauli symmetry and the conditional positivity characterization.

Choose \((\lambda_1,\lambda_2,\lambda_3)=(1/2,1/4,1/8)\). The Pauli mixture weights \((1+\lambda_1+\lambda_2+\lambda_3,\,1+\lambda_1-\lambda_2-\lambda_3,\,1-\lambda_1+\lambda_2-\lambda_3,\,1-\lambda_1-\lambda_2+\lambda_3)/4\) are nonnegative, giving CPTP input. The third rate is exactly zero; the other two are positive. This is a positive boundary example, not a strictly feasible generator. For \((1/2,1/4,1/16)\), all mixture weights are again positive but \(1/16<(1/2)(1/4)\), so the third rate is negative. No other real branch exists, and the latter is exactly nonembeddable despite its simple spectrum. Both examples lie in the unconditional class with a=1/2. Perturbing the third eigenvalue to either side of 1/8 near the first example changes the exact answer, so no fixed positive precision tolerance suffices to decide all exact inputs. The examples are checks, not a new qubit embedding classification.

## 8. Scope and references

The new mathematical mechanism is the exact effective affine relation reduction for algebraic-logarithmic coefficients, combined with a nonquantitative but terminating integer flatness search. It yields a generally reusable conditional decision theorem for convex semialgebraic integer programs, including exact mixed-integer convex problems by existential projection of real auxiliary variables when the projection is convex. The quantum problem translates into that theorem through the established branch SDP formulation. The exact nonderogatory restriction is essential; we do not assert an algorithm for all algebraic CPTP maps with repeated Jordan blocks without a supplied finite norm bound, for arbitrary input real oracles, for full quantum infinite-divisibility spectra, or for time-dependent generators. The general logarithmic coefficient theorem is explicitly conditional. The one-transcendental-ratio subclass is unconditional. There is no asserted polynomial-time or elementary-time bound. The classical rational-coefficient integer-feasibility and precision-dependent quantum results are prior.

[CEW12] T. S. Cubitt, J. Eisert and M. M. Wolf, *The Complexity of Relating Quantum Channels to Master Equations*, Communications in Mathematical Physics 310 (2012), 383–418, arXiv:0908.2128, actual full preprint https://arxiv.org/pdf/0908.2128 . Equations (5), (9)–(10) give the prior logarithm and conditional positivity integer SDP; Algorithm 26, formulas (66)–(67), Theorem 29 establish the precision-dependent algorithm. Its integer SDP coefficients are explicitly approximated rational data on printed pp.41–42.

[KP00] L. Khachiyan and L. Porkolab, *Integer Optimization on Convex Semialgebraic Sets*, Discrete & Computational Geometry 23 (2000), 207–224, DOI 10.1007/PL00009496. Prior quantitative algorithm for polynomial feasible sets with integer coefficients, including fixed-dimensional integer SDP.

[S27] Blake Stone, *Elfving–Casanellas–Baake: Markov embedding for algebraic inputs, full Schanuel decision and rank-one unconditional case*, January 1, 2027, https://github.com/blakestone-x/math/blob/0359577a3b38ef2f6807013414430f83bab1bdec/Probability/Elfving-CasanellasBaake-MarkovEmbedding-AlgebraicInputs-FullSchanuelDecision-RankOneUnconditional-20270101/paper.md . Previous finite branch/projector exact logarithm method for stochastic matrices, where the generator trace and nonnegative off-diagonals imply a bound automatically. Quantum Hamiltonian modes do not admit that argument.

[HS26] S. Hosseinian and A. J. Schaefer, *On integer programs with irrational data*, Mathematical Programming, published 10 September 2026, DOI 10.1007/s10107-026-02421-6, https://link.springer.com/article/10.1007/s10107-026-02421-6 . Actual Theorem 3 and §3 Eq.(8) establish rational coefficient splitting for equality systems with specified classes of irrational algebraic and exponential coefficients. Direct prior for that mechanism; not an exact general convex logarithmic feasibility theorem.

[KL88] R. Kannan and L. Lovász, *Covering minima and lattice-point-free convex bodies*, Annals of Mathematics 128 (1988), 577–602, DOI 10.2307/1971438. Classical dimension-dependent lattice-width flatness result; see also W. Banaszczyk, A. Litvak, A. Pajor and S. Szarek, *The Flatness Theorem for Nonsymmetric Convex Bodies via the Local Theory of Banach Spaces*, Mathematics of Operations Research 24 (1999), 728–750. We use only qualitative finite flatness for bounded convex bodies, and prove the extension required for possibly open and unbounded sets.

[GKS76] V. Gorini, A. Kossakowski and E. C. G. Sudarshan, *Completely positive dynamical semigroups of N-level systems*, Journal of Mathematical Physics 17 (1976), 821–825, DOI 10.1063/1.522979.

[L76] G. Lindblad, *On the generators of quantum dynamical semigroups*, Communications in Mathematical Physics 48 (1976), 119–130, DOI 10.1007/BF01608499.

[GSch] Gelfond–Schneider theorem (1934), and Lindemann–Weierstrass in its algebraic linear independence form: algebraic base not 0 or 1 raised to an algebraic irrational exponent has transcendental values. We use the direct ratio consequence (5) and the algebraic independence of exponentials of rationally independent algebraic exponents in §2.2.

[BPR06] S. Basu, R. Pollack and M.-F. Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer, 2006. Exact real closed field elimination, sign determination, and semialgebraic samples over effectively ordered coefficient fields. Standard exact algebraic-number multiplicative relations via ideal and unit arithmetic, factorization over finite extensions of characteristic-zero rational function fields, and Smith normal form are used as prior computational algebra tools.

Independent cold mathematical reconstruction passed the core and its unconditional field classes. The exact logarithmic-coefficient integer feasibility and nonderogatory CPTP decision scope was checked against current primary sources and raw WRS (14,045 entries) and AIRR (5,180 entries) catalogs; no matching exact theorem was found, and the closest CEW, KP and HS antecedents are explicitly credited. Broad own repository searches on quantum embedding, Lindblad embeddability, Markovian channel decidability, convex integer feasibility, Cubitt–Eisert–Wolf and Lindblad logarithms found no exact matching theorem; the separate existing quantum divisibility papers are not this exact logarithm-feasibility decision.

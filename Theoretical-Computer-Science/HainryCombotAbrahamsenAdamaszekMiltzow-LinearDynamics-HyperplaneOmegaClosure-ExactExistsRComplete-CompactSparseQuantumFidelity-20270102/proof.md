# The exact complexity jump from points to one hyperplane in orbit closures of rational linear systems

January 2, 2027. Candidate complete companion to the rational point-orbit closure theorem.

## 1. Statements

The companion [P] gives deterministic polynomial-time exact rational **point** membership in the Euclidean closure and the omega-limit set of either a rational discrete linear system or a rational continuous linear system. Its Theorem 2 also computes in polynomial time a polynomial-size existential semialgebraic description of the entire omega-limit set, using Combot's polynomial-time additive and multiplicative algebraic-relation algorithms [C]. This paper identifies a sharp complexity change on passing from a point to a target of codimension one.

All matrices, initial vectors and target data below are given explicitly in binary rational encoding, with no succinct matrix representation. Let
\[
 \omega_D(A,x)=\bigcap_{N\ge0}\overline{\{A^n x:n\ge N\}},
 \qquad
 \omega_C(B,x)=\bigcap_{T\ge0}\overline{\{e^{tB}x:t\ge T\}}.
\]
Closures are ordinary Euclidean closures over the real numbers. Write \(H_c=\{y:c^T y=0\}\) for \(c\ne0\).

**Theorem 1.** Deciding whether \(\omega_D(A,x)\cap H_c\ne\varnothing\), respectively \(\omega_C(B,x)\cap H_c\ne\varnothing\), is \(\exists\mathbb R\)-complete under deterministic polynomial-time many-one reductions. Hardness already holds under each separate restriction:

(i) \(A\) is rational orthogonal, block diagonal with all blocks of size at most \(16\);

(ii) \(B\) is integer skew-symmetric, block diagonal with all blocks of size at most \(81\).

In both restricted constructions \(x\ne0\) is a zero-one vector, \(c\ne0\) is an integer vector whose entries are bounded in absolute value by an absolute constant, and the observed scalar \(c^T A^n x\), respectively \(c^T e^{tB}x\), is nonnegative at all times. The total state dimension is linear in the number of constraints of the particular bounded real-algebraic feasibility problem reduced below. In each of the restricted orthogonal/skew-symmetric classes the full Euclidean orbit closure coincides with the omega-limit set, so the same exact complexity classification holds for full closure intersection. We do not claim an existential-real upper bound for the full orbit closure of arbitrary nonreversible rational systems intersected with a hyperplane: in that case its transient part includes exact finite-time Skolem targets.

**Theorem 2 (quantum consequences).** Given rational orthogonal \(U\) as a real unitary gate, or Gaussian-integer Hermitian \(K\) as a Hamiltonian, and two explicit pure density matrices \(P,Q\) with Gaussian-rational entries, deciding whether
\[
 \inf_{n\ge0}\operatorname{Tr}(Q U^n P(U^*)^n)=0,
 \qquad\text{respectively}\qquad
 \inf_{t\ge0}\operatorname{Tr}(Q e^{-itK}P e^{itK})=0
\]
is \(\exists\mathbb R\)-complete. Hardness holds for real rational pure initial and target densities, and for exactly the restricted sparse block matrices of Theorem 1 in the orthogonal case, or \(K=iB\) in the Hamiltonian case. This is zero **infimum** of fidelity, or arbitrarily close approach to orthogonality. It is not the exact finite-time orthogonality question. It contrasts with the polynomial-time point orbit closure result and the known polynomial-time pretty-good state transfer (unit supremum of pure-state fidelity) algorithm of Ma--Pan [MP]. The upper bound also applies to arbitrary Gaussian-rational unitary gates and Gaussian-rational Hermitian Hamiltonians with rational pure or mixed input and observation densities.

**Theorem 3 (a fixed-radius distance threshold).** Deciding whether a rational unit-radius closed Euclidean ball intersects the omega-limit set of an arbitrary rational discrete or continuous linear system is \(\exists\mathbb R\)-complete. Hardness holds with the same rational orthogonal or integer skew-symmetric dynamics as Theorem 1, with one extra stationary coordinate and rational initial state and center. Thus it also holds for intersection of the full Euclidean closure with that unit ball in these compact reversible classes. In fact the hard instances have distance to the center at least one, and the decision is whether this minimum equals one. This is an exact closed-ball limit-contact problem, not exact finite-time reachability or the ordinary open-ball orbit problem.

Here \(\exists\mathbb R\) is the ordinary complexity class of the existential theory of the real numbers over rational polynomial predicates. The theorem does not assume \(\mathsf P\ne\exists\mathbb R\). It is an exact completeness statement. One could regard Theorem 1 as a limit-point version of the Skolem question, whose finite-time decision problem is different and not being solved here.

## 2. The upper bound

By [P, Theorem 2], for any rational \(A,x\) we may construct in deterministic polynomial time a polynomial-size existential system of rational polynomial equations and inequalities with target-coordinate variables \(y\) and auxiliary real variables, whose projection onto \(y\) is exactly the appropriate omega-limit set. Empty omega-limit sets are recognized and represented by an inconsistent formula. All arithmetic gates can be encoded by equations of degree at most two, so this result refers to polynomial-size ordinary ETR input, not a compressed expression requiring exponential expansion. Append the single linear equation \(c^Ty=0\) and existentially quantify \(y\) as well. This proves membership in \(\exists\mathbb R\) for both unrestricted omega-limit problems.

More generally omega-limit intersection with any explicitly rational semialgebraic target given by a polynomial-size arithmetic-circuit representation and Boolean combination of signs is in \(\exists\mathbb R\): append the representation of this target with fresh arithmetic-gate variables. This observation and the lower bound of Theorem 1 also yield completeness for the general semialgebraic-target omega-limit problem.

For an orthogonal matrix \(A\), all powers belong to the compact orthogonal group; for a skew-symmetric matrix \(B\), all \(e^{tB}\) likewise. The closure of a cyclic subgroup, respectively one-parameter subgroup, is compact. Every point reached at a finite nonnegative time belongs also to the omega-limit set. Indeed compactness provides arbitrarily late returns arbitrarily close to the identity, by taking positive time differences between members of a convergent sequence with times increasing and gaps tending to infinity. Multiplying each such group element by the element at the specified time gives the desired late approximation. The omega-limit set is closed, hence contains the full forward orbit closure, while the reverse containment is automatic. This proves the full-closure upper bound under the stated reversibility restrictions. The same argument applies to any unitary orbit under conjugation.

## 3. Exact bounded feasibility and a nonnegative cosine polynomial

Use the actual theorem of Abrahamsen, Adamaszek and Miltzow [AAM, Definition 5 and Theorem 7, arXiv version p.11, §3] that the following bounded decision problem, called ETR-INV, is \(\exists\mathbb R\)-complete. Its variables \(u_1,\ldots,u_m\) belong to \([1/2,2]\), and each constraint has one of the forms
\[
                    u_i=1,\qquad u_i+u_j=u_k,\qquad u_i u_j=1.
\]
Indices may coincide. The input is an explicit conjunction of these constraints. Delete variables occurring in none of them. We may suppose at least one constraint, since the empty conjunction is trivially feasible and may be replaced by the fixed feasible instance \(u_1=1\).

Introduce independent real variables \(z_i\in[-1,1]\) by
\[
                          u_i=(5+3z_i)/4 .
\]
For each constraint take its residual after substitution and multiply by \(16\), obtaining an integer polynomial \(g_j(z)\) of total degree at most two. Each such residual has at most a constant number of monomials and coefficients bounded by an absolute constant; these assertions include coincident indices. Define
\[
                         F(z)=\sum_j g_j(z)^2 .                 \tag{1}
\]
This is nonnegative everywhere on the real cube, and its zero set in that cube is nonempty if and only if the ETR-INV instance is feasible. The polynomial has total degree at most four. We may keep the expansion as a list of monomial terms rather than merging identical monomials across different constraints; then its number of terms \(L\) is linear in the number of constraints, and every coefficient is an integer whose absolute value is bounded by a fixed constant independent of the input. Omit terms of zero coefficient. We have \(L\ge1\): each constraint residual is not the zero polynomial (for repeated indices \(u_i+u_j-u_k\) still has nonzero total linear coefficient, and \(u_i u_j-1\) has a nonzero quadratic coefficient). A nonzero residual square cannot cancel others identically on the cube because these squares are all nonnegative there.

Thus our input reduces to:
\[
 \text{does there exist }\theta\in\mathbb R^m
       \text{ such that }F(\cos\theta_1,\ldots,\cos\theta_m)=0?
                                                                  \tag{2}
\]
Each independent cosine ranges over the entire interval \([-1,1]\). Crucially no changing dynamics, nonlinear state equation or time-varying input will be needed to encode (2). All of the dependence on the constraints is a direct sum of constant-size linear tensor blocks and one observable.

## 4. Rational orthogonal discrete dynamics

Choose \(m\) distinct rational primes \(p_j\equiv1\pmod4\) and positive integers \(a_j,b_j\) with \(a_j^2+b_j^2=p_j\). This is deterministic polynomial-time construction: the prime number theorem for the fixed progression \(1\bmod4\) ensures that the first \(m\) such primes are bounded by a fixed polynomial in \(m+1\), so elementary trial division until enough primes are obtained uses polynomial time; Fermat's two-square theorem guarantees the representations, which can be found by testing \(a=1,\ldots,\lfloor\sqrt p\rfloor\) and checking whether \(p-a^2\) is a positive square. No algorithmic hypothesis about primes in changing progressions is involved.

Set
\[
 \zeta_j={a_j+i b_j\over a_j-i b_j},\qquad
 R_j=\begin{pmatrix}
 (a_j^2-b_j^2)/p_j&-2a_jb_j/p_j\\
 2a_jb_j/p_j&(a_j^2-b_j^2)/p_j
 \end{pmatrix}.
\]
Then \(R_j\) is an exactly rational orthogonal matrix implementing multiplication by \(\zeta_j\) on \(\mathbb C=\mathbb R^2\). In particular \((R_j^n e_1)_1=\operatorname{Re}(\zeta_j^n)\).

The phases \(\zeta_1,\ldots,\zeta_m\) have no nonzero integer multiplicative relation. In the Gaussian integer unique factorization domain \(\mathbb Z[i]\), \(a_j+i b_j\) and \(a_j-i b_j\) are conjugate nonassociate Gaussian primes with norm \(p_j\): association by \(1,-1,i,-i\) would force a zero coordinate or \(a_j=\pm b_j\), impossible for these odd rational primes. For different \(j\), norms differ. In an equation \(\prod_j\zeta_j^{v_j}=1\), take the valuation at \(a_j+i b_j\) in \(\mathbb Q(i)\); it gives \(v_j=0\), for each \(j\). Kronecker's compact torus character theorem therefore gives
\[
 \overline{\{(\zeta_1^n,\ldots,\zeta_m^n):n\ge0\}}=\mathbb T^m.
                                                                  \tag{3}
\]
All torus points are approached along arbitrarily late times by compact recurrence as in §2.

Write the monomial list from (1) as
\[
 F(z)=\sum_{\ell=1}^L c_\ell \prod_{r=1}^{d_\ell}z_{j(\ell,r)},
 \qquad 0\le d_\ell\le4.
\]
The empty product represents the constant monomial. Form the block diagonal matrix \(A\) with one block
\[
                    A_\ell=\bigotimes_{r=1}^{d_\ell}R_{j(\ell,r)}
\]
per term (for \(d_\ell=0\), use the one-dimensional identity). Each is rational orthogonal, real dimension \(2^{d_\ell}\le16\). Set \(x\) on each block to the first standard basis vector, the tensor product of the first standard basis vectors of its factors. Set \(c\) on the same block to \(c_\ell x_\ell\). As some coefficient \(c_\ell\ne0\), both \(x,c\) are nonzero. The entries of \(x\) are all zero or one; \(c\) has precisely the asserted bounded integer entries. Repeated occurrences of a phase in a monomial use repeated copies of the same factor, not independent clocks. By the tensor multiplication rule,
\[
 c^T A^n x
   =\sum_\ell c_\ell\prod_r (R_{j(\ell,r)}^n e_1)_1
   =F(\operatorname{Re}\zeta_1^n,\ldots,\operatorname{Re}\zeta_m^n).
                                                                  \tag{4}
\]
Equation (3) makes the closure of this scalar trajectory exactly the compact range \(F([-1,1]^m)\). The state trajectory itself lies on a compact sphere, so scalar limit zero along some late sequence is equivalent to the existence, by subsequence compactness, of an actual state omega-limit point \(y\) with \(c^Ty=0\). Conversely such a point yields scalar limit zero by continuity. In view of (2), this proves the exact discrete reduction. It does not assert that the actual trajectory attains its minimum.

All matrix entries have polynomial binary length (at most four products of small rational rotation entries), dimensions \(O(L)\), and constructing the explicit whole matrix, including zeros if desired, uses polynomial time. The entire observable, not simply its infimum, is nonnegative by (1).

## 5. Integer skew-symmetric continuous dynamics

Use the same small distinct primes and their two-square representations, now with
\[
 B_j=\begin{pmatrix}
  0&-a_j&-b_j\\ a_j&0&0\\ b_j&0&0
 \end{pmatrix},\qquad B_j^2 e_1=-p_j e_1 .
\]
The generator is integer skew-symmetric. Even powers on \(e_1\) are \((-p_j)^k e_1\) and odd powers are multiples of \(B_j e_1\), whose first component is zero. Consequently the exponential series gives exactly
\[
                       (e^{tB_j}e_1)_1=\cos(\sqrt{p_j}\,t).       \tag{5}
\]

The positive square roots of distinct rational primes are linearly independent over \(\mathbb Q\). One elementary proof is the standard multiquadratic basis theorem: the independent square classes of \(p_1,\ldots,p_m\) in \(\mathbb Q^\times/(\mathbb Q^\times)^2\) give degree \(2^m\) in the field adjoining their square roots, with the products of distinct square roots as a rational basis. Equivalently the independent sign-changing automorphisms exist, and subtraction of a sign-changed vanishing relation isolates any specified term. The square-class independence here follows by rational prime valuations. This field argument is only a proof of independence; no exponentially large algebraic field is constructed by the reduction. By the continuous torus character theorem, the orbit
\[
  (e^{i\sqrt{p_1}t},\ldots,e^{i\sqrt{p_m}t})
\]
is dense in the full torus, with arbitrarily late approximation as before. Notice that continuous-time torus density requires rational linear independence of frequencies, not any assertion about their relations with \(2\pi\). Even imposing observation at integer \(t=n\) gives the same result: a nonzero sum of the square roots is an algebraic real number and cannot be an integral nonzero multiple of the transcendental number \(2\pi\).

For term \(\ell\), form the Kronecker sum
\[
 B_\ell=\sum_{r=1}^{d_\ell}
  I_3^{\otimes(r-1)}\otimes B_{j(\ell,r)}\otimes
                          I_3^{\otimes(d_\ell-r)} .
\]
For \(d_\ell=0\), the block is the one-dimensional zero matrix. This is an integer skew-symmetric matrix of size \(3^{d_\ell}\le81\); repeated indices cause no problem. Its summands commute because different tensor factors act independently. Thus \(e^{t B_\ell}=\bigotimes_r e^{t B_{j(\ell,r)}}\). Take the block diagonal matrix \(B\) and the same initial and observation prescription as in §4 using the appropriate dimensions. By (5) the equality (4) becomes
\[
                    c^T e^{tB}x=F(\cos(\sqrt{p_1}t),\ldots,
                                           \cos(\sqrt{p_m}t)).
\]
The full torus density and bounded state compactness now give precisely the same limiting zero feasibility equivalence. This matrix is integer even without clearing denominators. Entries are polynomially bounded in the number of variables, and each row has at most eight nonzero entries since at most four summands each have at most two. All dimensions and encoding time are polynomial as above. This proves the continuous assertion and even its integer-sampled version. Combining §§2–5 establishes Theorem 1.

## 6. Quantum reformulation and upper bound

For nonzero real rational vectors \(x,c\), define pure density matrices \(P_x=xx^T/(x^Tx)\) and \(P_c=cc^T/(c^Tc)\). These are exactly rational, positive semidefinite, rank one, trace one; one need not represent their normalized state vectors with radicals. For any real orthogonal matrix \(V\),
\[
        \operatorname{Tr}(P_c V P_x V^T)
                  ={(c^T Vx)^2\over(c^Tc)(x^Tx)}.                 \tag{6}
\]
Thus the infimum of this fidelity is zero if and only if the infimum of \(|c^T Vx|\) is zero. In our hard instances the latter observable is always nonnegative, and the criterion is exactly the one in Theorem 1. For continuous dynamics use \(K=iB\). This is Gaussian-integer Hermitian because \(B^T=-B\) and \((iB)^*=(-i)B^T=iB\); its unitary propagator is exactly \(e^{-itK}=e^{tB}\), real orthogonal. The density matrices are explicitly produced with polynomial bit lengths. Equation (6) proves the two hardness claims.

For upper bounds, any Gaussian-rational unitary gate \(U\) acts linearly on Hermitian matrices by \(M\mapsto UMU^*\). Using real diagonal entries and the real and imaginary parts of strict upper-triangle entries identifies this with a real rational discrete linear system of dimension \(d^2\). A Gaussian-rational Hermitian \(K\) similarly induces the real rational continuous linear system \(M'=-i[K,M]\). The initial and target fidelity data are rational in these coordinates, and \(\operatorname{Tr}(QM)\) is a rational real linear functional of the Hermitian state \(M\). These state trajectories are bounded and recurrent as in §2, because unitary conjugation is a continuous group action of a compact subgroup of the unitary group. The fidelity is nonnegative for density matrices, including all limit points (the cone and trace condition are closed). Thus infimum zero is equivalent to the omega-limit set meeting the hyperplane \(\operatorname{Tr}(QM)=0\). Apply §2 to obtain the existential-real upper bound, proving Theorem 2. No approximation threshold or finite-time reachability conclusion follows, and the problem of fidelity supremum one for pure states is a different, polynomial-time limit-point membership question.

## 6.1. Exact fixed positive-radius threshold

For the upper bound, append \(\sum_i(y_i-b_i)^2\le1\), with \(b\) the rational ball center, to the polynomial-size existential omega-limit description in §2. The reversible full-closure upper bound follows as before.

For the lower bound use the nonnegative observable instances of Theorem 1. Write \(v(t)=A^t x\) in discrete time (integer \(t\)) or \(v(t)=e^{tB}x\) in continuous time. Norm preservation gives, for the rational number \(S=x^Tx+c^Tc>0\),
\[
  \|v(t)-(-c)\|^2=S+2c^T v(t)\ge S.
\]
Adjoin one stationary coordinate to the state (one-dimensional identity matrix in discrete time, zero generator in continuous time), with value \(z=(S-1)/2\), and give the ball center zero in the added coordinate. Define \(R=(S+1)/2>0\), so \(S+z^2=R^2\) exactly. Scale both initial state and center by \(1/R\), leaving the dynamics unchanged. Then
\[
 \left\|\frac{(v(t),z)}{R}-\frac{(-c,0)}{R}\right\|^2
          =1+\frac{2c^Tv(t)}{R^2}\ge1.
\]
Compact recurrence and continuity imply that the rescaled orbit limit set meets the **closed** unit ball centered at \((-c,0)/R\) if and only if the original orbit limit set meets \(H_c\). The new coordinates and center are rational of polynomial bit length; the additional stationary block has dimension one and retains the claimed matrix restrictions. This proves Theorem 3. The instances need not actually reach the bounding sphere at a finite time. Since they all have distance at least one, they do not prove hardness for the open unit ball.

Chen--Sun--Yu [CSY, 2013] explicitly study the open-ball approximate orbit problem and identify exact equality between the prescribed radius and the distance to the limit set as an exceptional regime in the general discrete problem. Here the exact distance-threshold comparison with the limit set is completely classified in the stated complexity sense, even in the compact reversible restriction. This does not settle their general exceptional finite-time case.

## 7. Exact antecedents and scope

[P] Companion *Exact polynomial-time point membership in Euclidean orbit closures of rational linear dynamical systems*, January 2, 2027, Theorem 2, with its exact proof of polynomial-size existential semialgebraic omega-limit descriptions. Immutable public main commit `22dd3e2aaac7fe7a78f9137431dcbe23c7ff1941`, proof blob `c498a64e11942bf1f1b5adf4be54fc17d40fee14`, PDF blob `658751d966260e309954013af9f821b5f9096dbc` at https://github.com/blakestone-x/math/blob/22dd3e2aaac7fe7a78f9137431dcbe23c7ff1941/Theoretical-Computer-Science/HainryCombotChenYuHanKannanLipton-RationalLinearDynamics-PolynomialTimeEuclideanOrbitClosureOmegaLimit-SuccinctTorusHybridSynchronization-20270102/proof.md . We use precisely that already independently audited representation result as our upper-bound input, not a general finite-time reachability oracle.

[C] Thierry Combot, *Computing linear relations between algebraic numbers*, Math. Comp. 95 (2026), 999–1022 (online 2025), DOI https://doi.org/10.1090/mcom/4081 , Theorem 1, provides the key polynomial-time additive and multiplicative relation algorithms already credited by [P]. Hainry, 2008, DOI 10.1007/978-3-540-85194-3_9, gave exact computability and semialgebraicity of continuous omega-limit sets. Their qualitative conclusions and classical torus character descriptions are not novelty claims here.

[AAM] Mikkel Abrahamsen, Anna Adamaszek, Tillmann Miltzow, *The Art Gallery Problem is \(\exists\mathbb R\)-complete*, J. ACM 69 (2022), no. 1, actual author's version https://arxiv.org/pdf/1704.06969 , §3 Definition 5 and Theorem 7, arXiv PDF p.11. Precisely establishes completeness of the constraints and the bounded domain used in §3. We neither assume nor need an unbounded-to-bounded reduction of our own.

[MP] Ruitong Ma and Shengyong Pan, *Perfect and pretty good state transfer under matching perturbations*, actual https://hexagonmath.org/pdf/2612.12779v1 , Theorem 6.2 and Remark 6.4 pp.17–19. Exact polynomial-time PGST including arbitrary symmetric integer matrices is prior, explicitly credited; our fidelity problem is the zero-infimum rather than unit-supremum question.

[CSY] Taolue Chen, Xiaoming Sun, Nengkun Yu, *Orbit Problem Revisited*, actual arXiv:1302.0566v2 (September 2013), https://arxiv.org/pdf/1302.0566v2 , §§2.2–2.3. The exact Euclidean open-ball approximate orbit problem is formulated there; the limit-set distance is approximated by epsilon nets, and the theorem has a radius-not-equal-to-limit-distance condition. The present compact reversible **closed-ball limit intersection** result and promise equality comparison are distinct from that actual finite-time open-ball problem and do not purport to solve its remaining general case.

The ordinary finite-time Skolem NP-hardness of Blondel--Portier (2002) and related continuous finite-time Skolem-Pisot and nonnegativity work are different questions. Also the real orbit-closure containment complexity of Bläser--Ikenmeyer--Lysikov--Pandey--Schreyer concerns algebraic multi-parameter matrix group actions on tensors, not a given single linear time trajectory. We make no first claim for ordinary general group-action orbit closure complexity, qualitative omega-limit characterization, finite-time orbit to hyperplane, or fixed finite-time quantum orthogonality.

Exact own canonical gate: personally retrieved current actual main 69b9aa62c795e5fe20fe19abac506c400920538a and all complete nontruncated relevant recursive trees Algebra 4559, Algorithms 38, Analysis 4284, Archive 20, Arithmetic-Dynamics 11, Complexity-Theory 94, Complexity 20, Computer-Science 567, Control-Theory 41, Dynamical-Systems 224, Dynamics 29, Linear-Algebra 871, Logic 37, Number-Theory 3485, Papers 160, Theoretical-Computer-Science 1831, notes 3236, papers 89. Broad aliases Orbit/Closure/Hyperplane/Hardness/Skolem/Linear Dynamical/Hainry/Combot/Kannan--Lipton/Ouaknine identified only the previously read own Almagor--Ouaknine--Worrell--Kelmendi semialgebraic orbit symbolic-window and conditional finite reachability theorem; its scope is distinct. The same immutable tree was checked in full for the quantum specialization: Quantum-Information 777, Mathematical-Physics 3755, Math-Physics 162, Information-Theory 247, Spectral-Theory 88, Matrix-Theory 14, Optimization 886, Numerical-Linear-Algebra 179, and Differential-Equations 19 paths, all nontruncated. No exact quantum fidelity/orthogonality/orbit-limit aliases found. At 16:54 UTC the independent double-ranked native current gate (AIRR complete 5,340 cached snapshot after live HTTP503; WRS complete 14,045 cached) and targeted direct current/Hexagon searches found only ordinary finite-time Skolem/Pisot, pseudo-reachability, algebraic tensor orbit-closure containment, orthogonal matrix support and unrelated analytic orbital limits; no exact single-trajectory real Euclidean limit hyperplane complexity result. At 16:56 UTC the narrowed quantum zero-infimum fidelity/approximate orthogonality query was likewise negative as to this exact result; nearest actual results concern externally controlled sequences or distance estimation promises, rather than one gate or Hamiltonian. These prior gates are scoped, not claims of absolute priority. Both independent mathematical auditors reconstructed the entire 21,050-byte manuscript and recorded HARD: exact bounded ETR-INV normalization, Gaussian prime independence, multiquadratic continuous frequencies, tensor products/sums and repeated clocks, compact recurrence, semialgebraic upper, pure density and fidelity identities. The director independently reconstructed the exact integrated 22,899-byte version and recorded HARD on all algebraic, compactness, circuit, and fidelity arguments. The director also checked the rational stationary-coordinate unit-ball reduction. Both independent reviewers confirmed HARD on the exact 26,572-byte version including the ball contact delta. The 17:10 UTC independent native double-ranked refreshed scope (AIRR 5,406 live/WRS 14,045 cached) for closed-ball threshold found only algebraic matrix orbit closure and unrelated automata or mixing results, no exact counterpart; the direct [CSY] source is acknowledged above. The fresh own actual main a6b2f16e73f86bdc41d33eade5c679da531a6a0b complete nontruncated relevant trees (TCS 1,834, Dynamical-Systems 224, Linear-Algebra 871, Control-Theory 41, Quantum-Information 777, Computer-Science 567 and Complexity-Theory/Complexity 94/20) checked expanded approximate-orbit, Chen--Sun--Yu, distance/ball/limit and fidelity aliases, with only the already credited published orbit parent. All proof and scoped prior gates complete; no machine-formalization or external peer-review claim.

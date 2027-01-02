# Typically Wigner-negative bound magic: a Haar-induced random-state phase window from two-copy mixing positivity

January 2, 2027.

## Abstract

We establish a large-ensemble operational bound-magic phase in the standard odd-prime multiqudit discrete Wigner representation. Let d=p^n tend to infinity at fixed odd prime p, and let rho be Haar-induced by an environment of dimension k. Whenever k/(d sqrt(log d))→∞, with probability tending to one rho passes the nonphysical two-copy Wigner-mixing positivity certificate (u,v)→(2u−v,v). Every passing input is undistillable to each fixed pure nonstabilizer target by finite stabilizer protocols, uniformly over copy counts and arbitrary positive postselection, with exponential fidelity bounds for repeated pure targets. Combining with the exact Wigner-positivity transition at 4d log d, the entire window d sqrt(log d)≪k≤(1−epsilon)4d log d consists typically of Wigner-negative bound magic, not merely isolated constructed examples. At the exact Wigner critical window the limiting fraction of negative bound-magic states is 1−exp(−e^−x). The proof is an operator-norm estimate for a reshuffled Wishart tensor square: an exact Wigner-frame variance identity enables random-split decoupling of the off-diagonal column terms into a matrix Gaussian series; a two-copy Clifford commutant controls the independent diagonal terms. Every state in the convex hull of passing states has support spanned by pure stabilizer vectors; hence Haar-induced states with k<d lie outside even this convex hull almost surely. This exclusion does not assert distillability. We make no claim that this sufficient certificate threshold is sharp, or about arbitrary non-Haar amplitude laws or resources beyond stabilizer operations.

## 1. Statement and antecedents

Work on H=(C^p)^{⊗n}, d=p^n, phase space V=F_p^{2n}, fixed p odd. Let the centered Weyl operators be T_u, with T_u T_v=chi([u,v]/2)T_{u+v}, and A_u the displaced parities. As usual,
\[
 {\rm Tr}(A_uA_v)=d\delta_{uv},\quad A_u^*=A_u,\quad A_u^2=I,\quad
 w_X(u)=d^{-1}{\rm Tr}(A_u X),\quad X=\sum_u w_X(u) A_u.
\]
The nonphysical certificate map on two-copy operators is
\[
              {\cal L}(A_u\otimes A_v)=A_{2u-v}\otimes A_v.               (1)
\]
It is a trace-preserving, complex-linear, adjoint-preserving Hilbert–Schmidt isometry. The factor 2 is invertible. A state passes if Y_rho={\cal L}(rho⊗rho) is positive semidefinite. The map itself is not asserted to be positive or implemented by any protocol.

Our deterministic companion [P] proves the following exact operational facts (all dimensions considered here):
* The convex hull of passing states is compact, closed under tensor products and all finite stabilizer protocols, including conditional outputs of arbitrarily small but positive success probability.
* The pure passing states are precisely pure stabilizer states. For every fixed pure nonstabilizer target Q on m qudits the constant
\[
 c_Q=\|{\cal L}(Q\otimes Q)\|_\infty^{1/2}<1
\]
gives the squared fidelity bound Tr(σ Q^{⊗r})≤c_Q^r for every convexified passing state σ on rm qudits. Here rearrangement of tensor factors pairs the two copies as usual.

For clarity these facts follow from elementary properties of (1), summarized in Section 6 below; no random estimate is used in them. The existence of Wigner-negative bound magic was already established by Luo [L] and de Silva–Zurel [DSZ], with a recent stronger qutrit parity family result by Hexagon [H]. The new question here is typicality in a standard random ensemble and the role of a logarithmically wide scale before the exact sign transition.

Let Z be a d-by-k matrix with independent complex standard normal entries, each having E|Z_ij|²=1. Let W=ZZ*, ρ=W/Tr W, the usual induced state. In what follows log is natural. 

Theorem 1 (random test positivity). For any sequence of positive integer k with
\[
                              \frac{k}{d\sqrt{\log d}}\to\infty,         (2)
\]
one has
\[
             \|{\cal L}((W/k)\otimes(W/k))-I\otimes I\|_\infty
                      \ \xrightarrow{\Pr}\ 0.                          (3)
\]
In particular ρ passes with probability tending to one. There is no upper restriction on k in (2).

Corollary 2 (typical negative bound magic). Fix epsilon∈(0,1). Whenever (2) holds and k≤(1−epsilon)4d log d, the probability tends to one that ρ is Wigner-negative and that none of its tensor powers permits distillation of any fixed pure nonstabilizer target by finite stabilizer operations and positive-probability postselection. For each passing realized ρ the operational exclusion holds simultaneously for every fixed target, not merely with high probability after selecting a target.

At the critical scale
\[
              k/d=4\log d-\log\log d-\log(8\pi)+2x+o(1),                (4)
\]
the probability of Wigner-negative bound magic tends to 1−exp(−e^−x). The limiting negative-count and mana laws at (4) remain those of the Haar Wigner parent [W]; the additional conclusion is that, with probability tending to one, even these negative states pass an exact operational obstruction. Above (1+epsilon)4d log d the states are typically Wigner-positive, and passing also holds in that regime. We do not claim the threshold where states first become bound magic, do not characterize all states below (2), and do not assert distillability of any random state in a different regime.

Proof of Corollary 2 given Theorem 1. The direct Haar Wigner parent [W] proves that the probability of a negative Wigner coordinate tends to one below (1−epsilon)4d log d, and at (4) its probability tends to 1−exp(−e^−x). Both regimes under consideration satisfy (2). The event of failing the certificate then has probability tending to zero, so intersecting with the indicated negativity events does not change their limiting probabilities. By [P] or Section 6, passing implies the stated uniform pure-target obstruction. A negative Wigner coordinate certifies nonstabilizerness since every stabilizer mixture has nonnegative Wigner coefficients. This is the meaning of Wigner-negative bound magic here. QED.

## 2. Three exact frame identities

For Hermitian H on H set F_H(B)={\cal L}(B⊗H) for arbitrary complex matrices B. Write B_u=A_u/√d. These form an orthonormal basis of the complex Hilbert space of matrices with the Hilbert–Schmidt norm and are Hermitian. We claim the two variance identities
\[
 \sum_u F_H(B_u)F_H(B_u)^*
 =\sum_u F_H(B_u)^*F_H(B_u)
 =({\rm Tr}H^2) I_{d^2}.                                               (5)
\]
Indeed F_H(B_u) is Hermitian, and in the Wigner expansion equals
\[
 d^{-1/2}\sum_v w_H(v) A_{2u-v}\otimes A_v.
\]
For any v,w, direct Weyl multiplication A_x=T_{2x}A and A T_a A=T_{-a} gives
\[
 \sum_u A_{2u-v}A_{2u-w}=d^2 \delta_{vw} I_d.                          (6)
\]
To check the cancellation, the product is T_{2(w−v)} times a phase whose u-dependent part is chi(4[u,w−v]); the other part is fixed in u. If v≠w the nondegenerate alternating form and the invertibility of 4 imply a nontrivial character sum zero; if v=w each product is I. Squaring the expansion and applying (6) gives d sum_v w_H(v)^2 I=Tr H² I, as claimed. Both sums in (5) have the same value for any Hilbert–Schmidt orthonormal basis, even non-Hermitian ones: a unitary change of coefficient basis cancels in the two coefficient contractions. In particular for matrix units E_{ij},
\[
 \sum_{i,j} F_H(E_{ij})F_H(E_{ij})^*
 =\sum_{i,j} F_H(E_{ij})^*F_H(E_{ij})
 =({\rm Tr}H^2)I_{d^2}.                                               (7)
\]

The second identity describes the linear pieces of (3). One has L(I⊗B)=I⊗B by summing the transformed first-coordinate parities. Also, for a fixed unitary permutation D on H⊗H,
\[
                     D\,{\cal L}(B\otimes I)D^*=\Phi(B)\otimes I,       (8)
\]
where Φ is a unital adjoint-preserving Hilbert–Schmidt isometry of the d-by-d matrices. To see this exactly, express the map in the Weyl basis:
\[
                  {\cal L}(T_a\otimes T_b)=T_{a/2}\otimes T_{b+a/2}.   (9)
\]
In fact the expansion of T_a in the phase-point basis has coefficient d^-1 chi([a,u]); substituting u=(x+v)/2 gives [a/2,x]+[b+a/2,v], with no order or scalar issue. Setting b=0 gives the first part of (8). For the centered convention T_{q,z}|x>=chi(z·(x+q/2))|x+q>, use the basis permutation
\[
                         D |x,y\rangle = |x+y,x-y\rangle.
\]
It is unitary because 2 is invertible. Applying T_{a/2}⊗T_{a/2} shifts the sum coordinate by q and leaves the difference unchanged; the product phase is chi((z/2)·(x+y+q/2)). Therefore the conjugated operator is T_{q,z/2}⊗I. This defines Φ(T_{q,z})=T_{q,z/2}, which is unital, preserves adjoints, and is an isometry because it permutes the orthogonal Weyl basis. This proves (8). The map Φ need not be positive.

The third identity controls a Clifford-invariant quadratic expectation. Any operator C on H⊗H commuting with U⊗U for every Clifford U is a linear combination of I and swap S. Indeed expand C in the Weyl tensor basis. Commutation with identical Weyl conjugations annihilates every coefficient T_a⊗T_b except b=−a, by summing characters of [u,a+b]. Under identical symplectic Clifford conjugations the phases for opposite labels cancel (or use the centered implementation), and the symplectic group acts transitively on all nonzero labels. Thus the nonzero coefficients for a≠0 are all equal. Since Σ_a T_a⊗T_{−a}=dS by Hilbert–Schmidt basis orthogonality, the asserted commutant follows. This direct argument needs no design theorem. In particular, any *positive* operator C with this invariance satisfies
\[
                 \|C\|_\infty\le\frac{2{\rm Tr} C}{d(d-1)},             (10)
\]
because its eigenvalues are scalar nonnegative numbers on the symmetric and antisymmetric swap eigenspaces, the smaller dimension being d(d−1)/2.

## 3. Linear fluctuations

Write U_j=X_j X_j^*−I for the iid columns X_j of Z, and
\[
                           \Delta=W/k-I=k^{-1}\sum_{j=1}^k U_j.
\]
For deterministic Hermitian H with ||H||_2≤1 (HS norm), write its eigenvalues h_i, so |h_i|≤1. By unitary invariance of a complex standard Gaussian column and the centered Gamma(1,1) mgf,
\[
 \log E e^{t\,{\rm Tr}(HU_j)}
    =\sum_i[-t h_i-\log(1-t h_i)]\le C t^2\sum_i h_i^2
    \le Ct^2\quad (|t|\le1/2).                                       (11)
\]
Both signs of t are allowed. Chernoff for a sum of k iid columns gives
\[
 \Pr(|{\rm Tr}(H\Delta)|>s)\le 2e^{-c k\min(s^2,s)}.                   (12)
\]
For any unit vector ψ, H=Φ^*(|ψ><ψ|) is Hermitian and HS norm one by (8). Thus (12) bounds each quadratic form of Φ(Δ). A fixed-radius 1/4-net of the complex d-dimensional unit sphere has at most 9^{2d} points, and every Hermitian operator norm is at most twice the maximum of its absolute quadratic form over the net (expand x^*B x−y^*B y and use ||x−y||≤1/4). A union bound with s=C_0 sqrt(d/k) for sufficiently large fixed C_0 therefore yields
\[
           \|\Phi(\Delta)\|_\infty=O_{\Pr}(\sqrt{d/k}),\qquad
           \|\Delta\|_\infty=O_{\Pr}(\sqrt{d/k}),                       (13)
\]
provided k/d→∞. The second is the same argument with Φ=identity. More explicitly the probability that either exceeds a suitable fixed multiple of sqrt(d/k) is at most 4 exp(−c_0 d) for large d. By (8), both L(Δ⊗I) and L(I⊗Δ) have these same vanishing bounds under (2). No matrix net of dimension d² is used here.

## 4. Off-diagonal two-copy fluctuations

We use two standard matrix concentration estimates, stated precisely here. For a rectangular or square matrix Gaussian series Σ g_i M_i with iid complex standard normals, its expected operator norm is at most
\[
 C\sqrt{\log(d_1+d_2+1)}
    \max\{\|\sum_i M_i M_i^*\|_\infty^{1/2},
           \|\sum_i M_i^* M_i\|_\infty^{1/2}\},                         (14)
\]
for d_1-by-d_2 coefficients. This follows from the real selfadjoint matrix Gaussian series bound by separating real/imaginary parts and taking selfadjoint dilation. The two variance blocks are the displayed sums. We cite J. A. Tropp [T], actual Theorem 4.1.1 and §4.1.2 of the monograph; constants are absolute and unimportant here. The bounded independent Hermitian matrix Bernstein estimate from the same source, Theorem 6.1.1, is used in Section 5.

Lemma 3 (decoupled linear estimate). For any fixed Hermitian H and independent complex standard Gaussian d-by-a matrix X, with a nonnegative integer, 
\[
 E_X\| F_H(XX^*-aI)\|_\infty
 \le C\sqrt{\log(d+1)}(\sqrt a+\sqrt d)\|H\|_2.                         (15)
\]
Proof. The case a=0 is immediate. By introducing an independent copy X' and Jensen convexity of the norm,
\[
 E\| F_H(XX^*-aI)\|\le E\| F_H(XX^*-X'X'^*)\|.
\]
Set P=(X+X')/√2, Q=(X−X')/√2. They are independent standard complex Gaussian matrices, and XX*−X'X'^*=PQ*+QP*. Since F_H preserves adjoints, the last expected norm is at most 2 E||F_H(PQ*)||. Condition on P, with columns p_j, and write
\[
                  F_H(PQ^*)=\sum_{j=1}^a\sum_{l=1}^d
                             \overline{Q_{lj}}F_H(p_j e_l^*).
\]
This is a centered matrix Gaussian series with independent coefficients. For its row variance, using PP*≤||P||_∞² I and summing first over the column j yields
\[
 \sum_{j,l} F_H(p_j e_l^*)F_H(p_j e_l^*)^*
 \ \preceq\ \|P\|_\infty^2
                 \sum_{i,l} F_H(E_{il})F_H(E_{il})^*
 =\|P\|_\infty^2({\rm Tr}H^2)I.                                      (16)
\]
For a detailed check of the Loewner comparison, for each fixed l write F_H(p_j e_l^*)=Σ_i P_{ij}F_H(E_{il}); then test the sum against a vector. The Gram matrix of the coefficients P_{ij} is PP*, and is bounded by ||P||² times the identity, giving (16). The reverse-order variance has the same estimate, with conjugate Gram, by (7). Applying (14) in dimension d² conditional on P gives C sqrt(log(d+1))||P||∞||H||_2. Finally E||P||∞≤C(√a+√d): this standard elementary Gaussian norm estimate also follows by taking fixed-radius nets of both unit spheres with sizes exponential in a+d, bounding each scalar bilinear form by exp(−t²), and integrating the resulting tail above a fixed multiple of sqrt(a+d). This proves (15) without requiring Gaussian approximation of Wishart itself. QED.

Now split the off-diagonal terms as
\[
 O=\frac1{k^2}\sum_{i\ne j}{\cal L}(U_i\otimes U_j).
\]
Independently assign each column a fair random bit, forming disjoint sets A,B. Each ordered pair of distinct labels has probability 1/4 to lie in A×B. By linearity and convexity, for every realization of U,
\[
 \|O\|_\infty\le\frac4{k^2} E_{\rm split}
        \|{\cal L}(S_A\otimes S_B)\|_\infty,\qquad
 S_A=\sum_{i\in A}U_i,\ S_B=\sum_{j\in B}U_j.                           (17)
\]
Conditional on the split, the two sums are independent and S_A has law XX*−aI where a=|A|. Set H=S_B, Hermitian, and use (15). Directly E U_j=0 and
\[
 E\|U_j\|_2^2=d^2
\]
because Tr U_j²=||X_j||⁴−2||X_j||²+d and the squared Gaussian norm is Gamma(d,1). Independence and centering give E||S_B||_2²=b d², b=|B|, hence E||S_B||_2≤d√b. Taking all expectations in (17), bounding a,b≤k, gives
\[
 E\|O\|_\infty
 \le \frac{C\sqrt{\log(d+1)}}{k^2}(\sqrt k+\sqrt d)d\sqrt k
 \le \frac{C' d\sqrt{\log(d+1)}}{k}\quad (k\ge d).                     (18)
\]
Under (2) this tends to zero. Markov proves O=o_P(1). Note that the exact variance (5) is what permits the d sqrt(log d)/k scale, rather than a Hilbert–Schmidt estimate on the full tensor matrix.

## 5. Diagonal fluctuations and completion

The remaining part of L(Δ⊗Δ) is
\[
                      D_k=\frac1{k^2}\sum_{j=1}^k M_j,\qquad
                      M_j={\cal L}(U_j\otimes U_j).
\]
Each M_j is Hermitian. Direct fourth moments for independent standard complex Gaussian coordinates give E(X X*⊗X X*)=I⊗I+S, so E(U⊗U)=S. By (1), S=(1/d)Σ_v A_v⊗A_v is fixed by L. Thus
\[
                            E M_j=S.                                 (19)
\]
We must not use a crude Hilbert–Schmidt norm of the centered sum: it is too large on the desired scale. Instead truncate the Gaussian squared norm at Cd for a sufficiently large fixed C (for example 4), and put
\[
             M_j'=M_j\,1_{\|X_j\|^2\le Cd}.
\]
The event depends only on the Euclidean norm. Since L is a Hilbert–Schmidt isometry,
\[
 \|M_j'\|_\infty\le\|U_j\otimes U_j\|_2
                     =\|U_j\|_2^2\le C_1 d^2.
\]
Also E||U_j||_2^4≤C_2d^4, by the exact Gamma(d,1) fourth moment of ||X_j||² and the elementary formula for Tr U². Consequently
\[
         {\rm Tr}\,E(M_j')^2=E\|M_j'\|_2^2
                             \le E\|U_j\|_2^4\le C_2 d^4.             (20)
\]
The distribution of M_j' is invariant under conjugation by every identical Clifford U⊗U: the column law is invariant under U and the certificate commutes with this conjugation, as proved in [P] and directly checked from (1). The truncation event is also invariant. Hence E(M_j')² is positive and in the two-copy commutant of Section 2. Equation (10) with (20) yields the strong variance estimate
\[
                       \|E(M_j')^2\|_\infty\le C_3 d^2.               (21)
\]
After centering, E(M_j'−EM_j')²=E(M_j')²−(EM_j')²≤E(M_j')², and the centered norm bound is at most 2C_1d².

For independent centered Hermitian matrices of dimension D and common norm bound R, the matrix Bernstein inequality [T] states
\[
 {\Pr}(\|\sum_j B_j\|_\infty\ge s)
 \le 2D\exp\left(-\frac{s^2}{2(v+Rs/3)}\right),
 \quad v=\|\sum_j E B_j^2\|_\infty .
\]
Set D=d², R=O(d²), v=O(kd²) from (21), and apply to B_j=M_j'−EM_j'. Choosing s a sufficiently large fixed multiple of d sqrt(k log d)+d² log d gives
\[
 \left\|\frac1{k^2}\sum_{j=1}^k(M_j'-EM_j')\right\|_\infty
       =O_{\Pr}\left(\frac{d\sqrt{\log d}}{k^{3/2}}
                         +\frac{d^2\log d}{k^2}\right).              (22)
\]
Both terms vanish under (2). The mean contribution vanishes as well: by (19), EM_j=S of norm one, and
\[
 \|EM_j'-S\|_\infty
 \le E[\|U_j\|_2^2 1_{\|X_j\|^2>Cd}]
 \le (E\|U_j\|_2^4)^{1/2}
        \Pr(\|X_j\|^2>Cd)^{1/2}
 \le C d^2 e^{-c d}.
\]
The exponential probability follows from the scalar Gamma mgf, taking any constant threshold C>1. Hence ||(1/k)EM_j'||∞=o(1).

For k≤d³, the union bound k e^-cd→0 ensures all original M_j equal their truncations with probability tending to one. We obtain D_k=o_P(1) uniformly in this range subject to (2). If k>d³, no truncation is needed: direct HS isometry and independence give
\[
  E\|{\cal L}(\Delta\otimes\Delta)\|_\infty
 \le E\|\Delta\otimes\Delta\|_2=E\|\Delta\|_2^2=d^2/k\le1/d.
\]
This also tends to zero and handles all larger k, even superpolynomial. Combining (18) and (22) proves L(Δ⊗Δ)=o_P(1) in the complete range (2).

Finally expand the unnormalized square exactly:
\[
 {\cal L}((W/k)\otimes(W/k))
  =I\otimes I+{\cal L}(\Delta\otimes I)
                   +I\otimes\Delta+{\cal L}(\Delta\otimes\Delta).
\]
Each perturbation vanishes in probability in operator norm, by (13), (18), and Section 5. This proves (3); with probability tending to one the Hermitian operator is in fact strictly positive (its norm distance from I is less than 1). Since W has positive trace almost surely, scaling both factors to ρ multiplies by a strictly positive scalar and preserves positivity. Theorem 1 is complete.

## 6. Operational certificate, summarized independently of random matrix arguments

For a Clifford C the phase-points transform by u↦Mu+c, so (1) commutes with identical C on both copies, including the translation. A computational-basis projection with removal of one qudit sends A_(q,z;rest) to 1_{q=j} A_rest. In the two copies after (1), 2q−q'=j and q'=j if and only if q=q'=j. Thus this projection intertwines the two L maps, and the same holds for any full Pauli-measurement branch by Clifford conjugation. Pure stabilizer ancillas pass because their uniform Wigner coefficient support is an affine Lagrangian, whose Cartesian square is preserved by (1). Tensor products regroup exactly; refine discards by measuring and forgetting the outcome. It follows that passing states and their compact convex hulls obey the operational closure asserted in Section 1, also after successful branch mixing with positive renormalization.

For a pure P, the second marginal of Y_P is P, so positivity would force Y_P=R⊗P. Its joint Weyl characteristic after mixing is chi_P(2a)chi_P(b−a). Hence if chi_P(2a)≠0 factorization with b=a gives |chi_P(a)|=1. Iterating a→a/2 around its finite cycle proves every nonzero characteristic coefficient has unit modulus. Equality in unitary Cauchy–Schwarz gives a common Weyl eigenvector on this support. The support is a subgroup, isotropic by the commutator, of cardinality d by purity, hence maximal isotropic over the prime field. This means P is pure stabilizer. Conversely those states pass as explained. Thus for a pure nonstabilizer Q, Y_Q has trace one, HS norm one, and is not positive; its operator norm is strictly less than one (norm one would force rank one and the sole eigenvalue +1). For passing σ, 
\[
 ({\rm Tr}\sigma Q^{\otimes r})^2=
 {\rm Tr}[{\cal L}(\sigma\otimes\sigma)\,{\cal L}(Q\otimes Q)^{\otimes r}]
 \le \|{\cal L}(Q\otimes Q)\|_\infty^r .
\]
Linearity after taking roots gives the same fidelity bound for convexified passing states. This is the exact claimed operational obstruction, with no physical implementation of L. No statement about consumable nonstabilizer ancillary resources, arbitrary catalytic changes, or protocols outside the stabilizer model is made.

## 7. References, scope and source pins

[P] Deterministic parity-mixing companion, *A dimension-independent exact two-copy Wigner-mixing threshold for parity-biased states*, January 2, 2027. Immutable manuscript: https://github.com/blakestone-x/math/blob/08ec9b6aefc598466d1252ed6e3eb01bf8467bc1/Mathematical-Physics/DeSilvaZurel-Luo-Hexagon-UniversalOddPrimeParityMagic-ExactTwoCopyMixingThreshold-BoundMagicAndParityFidelity-20270102/proof.md . Sections 1 and 6 of this manuscript give the operational certificate directly; the random proof does not depend on the parity-family threshold itself.

[W] White–Wilson–Gross, *Wigner positivity in Haar-induced states: exact threshold, Poisson critical window and compound-Poisson mana*, January 2027, immutable repository commit 1c651ce8a266c60903431087c903e254dae79d7a, Mathematical-Physics/WhiteWilson-Gross-WignerPositivity-HaarInducedStates-ExactThresholdPoissonCriticalWindow-CompoundPoissonMana-20270102/proof.md. The exact threshold and critical sign probability used in Corollary 2 are taken from that independently audited theorem. White and Wilson's arXiv:2011.13937 provides exact one-coordinate Haar-induced Wigner and mean mana antecedents.

[DSZ] de Silva and Zurel, *Contextuality is not sufficient for magic state distillation*, arXiv:2612.01428. Actual Lemma 3.8 and Eq. (3.9) construct explicit Wigner-negative bound-magic parity inputs for all their odd dimensions; their sum/difference test differs from (1). 

[L] Luo, *Wigner-Negative Bound Magic States Exist*, arXiv:2611.41046v4, actual Theorem 3. Explicit existence in single odd prime dimensions at least five via PPT Weyl-channel output construction and a qutrit case via a Werner-state correspondence. 

[H] *Bounding the distillation threshold for the qutrit Strange state by Wigner reflection*, Hexagon 2612.11807v1, actual Theorem 1.1. Establishes the qutrit reflection certificate and exact improved parity threshold, exponential fidelity obstruction, and additional rigidity/optimality/catalysis results. The present L is the same map in F3. No first existence, first qutrit bound, or extension of their catalytic theorem is asserted here.

[T] Joel A. Tropp, *An introduction to matrix concentration inequalities*, arXiv:1501.01571; Foundations and Trends in Machine Learning 8 (2015), 1–230. Actual Theorem 4.1.1 and §4.1 give the matrix Gaussian series norm bound, and Theorem 6.1.1 the matrix Bernstein bound used here. These are standard imported inequalities; all problem-specific frame/decoupling/variance identities are proved in Sections 2–5.

The random positivity threshold (2) is sufficient only. Establishing the exact minimal scale for the certificate and whether typical states below that scale are distillable remain open in this work. The adjective "bound" here refers to the fixed pure-target impossibility under arbitrary finite stabilizer protocols with postselection, exactly the operational setting of [DSZ,L,H], not a statement about computation with extra Wigner-positive but nonstabilizer ancillas.



## 8. Exact rank-deficient lower boundary via a stabilizer-span support theorem

The previous sufficient scale can be complemented by a structural obstruction at every deficient rank. Unlike a direct polynomial test of generic rank-k passing, this applies even to the complete convex hull of passing states.

Theorem 3 (support structure). For the same odd-prime multiqudit mixing map (1), the support of every passing state is spanned by pure stabilizer vectors. The support of every convexified passing state in B_n is also spanned by pure stabilizer vectors (not necessarily an orthogonal basis in the latter convexified case).

Consequently, for a Haar-induced state with any integer 1≤k<d, the probability that ρ belongs to B_n is exactly zero. In particular it fails the direct passing test almost surely. This is a lower boundary for this certificate, NOT a statement that such rank-deficient states are distillable or that they are outside every possible bound-magic family.

Proof. Let ρ pass and S_0=ran ρ. Write Y={\cal L}(ρ⊗ρ). Its second marginal is ρ, by (5) of [P] or directly summing phase-point coefficients. Positivity gives
\[
                Y=(I\otimes P_{S_0})Y(I\otimes P_{S_0}).               (23)
\]
Indeed the expectation against I⊗(I−P_{S_0}) is zero; since Y is positive, this projection annihilates the range of Y by the same square-root argument used for a pure marginal. For any a∈V define the operator-valued Weyl coefficient
\[
                   C_a={\rm Tr}_1[(T_a\otimes I)Y].
\]
Then C_a=P_{S_0} C_a P_{S_0} by (23), because the first-register multiplier commutes with the second projection.

The characteristic transform of (1), as in Section 6, is
\[
          {\rm Tr}(C_a T_b)=\chi_\rho(2a)\chi_\rho(b-a).
\]
There is an exact operator identity
\[
                       C_a=\chi_\rho(2a)\, T_{-a/2}\rho T_{-a/2}.     (24)
\]
Both Weyl factors on the right are the SAME operator, not adjoints of one another. To verify (24), cyclically move the left factor to the right within its trace against T_b:
\[
 {\rm Tr}(T_{-a/2}\rho T_{-a/2} T_b)
          ={\rm Tr}(\rho T_{-a/2}T_b T_{-a/2})
          ={\rm Tr}(\rho T_{b-a}).
\]
The centered Weyl cocycle phases cancel, as [−a/2,b]+[b−a/2,−a/2]=0. Thus the two operators have the same traces against every orthogonal Weyl basis matrix and are equal.

If χρ(2a)≠0, right multiplication by the unitary T_{−a/2} does not change the range of ρ; (24) therefore has range T_{−a/2} S_0. By (23) that range is contained in S_0; equal dimensions give equality. Consequently S_0 is invariant under T_{−a/2}. For u=2a this is T_{−u/4}. Taking powers yields invariance under T_u: choose integer exponent congruent to −4 modulo p, and note the alternating cocycle of parallel labels vanishes. Hence S_0 is invariant under every T_u with χρ(u)≠0.

Let H_0 be the linear span over F_p of the support of χρ, and let \(\mathcal A_{H_0}\) be the unital Weyl algebra spanned over C by {T_h:h∈H_0}. This is a finite dimensional *-algebra by the Weyl multiplication and adjoint relation. It contains ρ, since the orthogonal Weyl expansion of ρ has coefficients χρ(u) at T_{−u}, and H_0 is a subspace. S_0 is invariant under every T_h in this algebra, since those h are sums of scalar multiples of the characteristic support and the associated Weyl operators are products of the corresponding powers up to scalar phase. Their inverses also preserve S_0, so the orthogonal support projection P_{S_0} commutes with every T_h. At the same time P_{S_0} is a polynomial in ρ (interpolate 0 at the zero eigenvalue, if present, and 1 at every distinct positive eigenvalue), hence belongs to \(\mathcal A_{H_0}\). Thus P_{S_0} lies in the center of that algebra.

The center is exactly the span of the Weyl operators on the radical R=H_0∩H_0^⊥ of the restricted alternating form. To see this, write a central operator in the orthogonal expansion Σ_{u∈H_0} c_u T_u. Conjugation by any T_h with h∈H_0 multiplies each T_u by chi([h,u]), so commutation forces c_u=0 unless [h,u]=0 for all h; conversely those radical-label Weyls commute with the whole algebra. R is isotropic by construction. Extend an F_p-basis of R to a Lagrangian subspace L_0 of V by ordinary symplectic linear algebra. The Weyls T_l, l∈L_0, have a simultaneous orthonormal eigenbasis of pure stabilizer vectors (as before, symplectic basis extension and Clifford conjugation to computational Z prove this). Every linear combination of T_u with u∈R⊂L_0, including P_{S_0}, is diagonal in this basis. Its range therefore has an orthonormal pure stabilizer basis, proving the first claim.

A convex combination of positive matrices has support equal to the span of their supports: its kernel is the intersection of their kernels, as follows by testing each nonnegative quadratic form of the weighted sum. The convex hull B_n consists of finite convex combinations of passing states (and is compact by the finite-dimensional convex-hull property). Thus the asserted support span extends to B_n.

Now let 1≤k<d and ρ=ZZ*/Tr ZZ* with iid complex standard Gaussian entries. Z has full column rank k almost surely. Its range contains no pure stabilizer vector almost surely. There are finitely many stabilizer rays at fixed p and n (finitely many affine labels and isotropic subspaces). For any fixed ray ψ the event ψ∈ran Z is contained in the polynomial zero set of all (k+1)-minors of [Z,ψ]. Not all these minors vanish identically, since a k-dimensional subspace excluding ψ exists and can be spanned by some Z. At least one is a nonzero polynomial in the real and imaginary parts of Z; the Gaussian law is absolutely continuous, so this event has probability zero. Taking the finite union gives the claim. In view of the support-span theorem, a nonzero ρ in B_n must contain at least one stabilizer vector in its range. The random rank-deficient state therefore lies outside B_n almost surely, proving the lower boundary. QED.

This theorem pinpoints an exact limitation of the particular convex certificate and narrows the possible transition scale to between d and d sqrt(log d) (up to the stated sufficient diverging factor). No converse operational theorem is implied by exclusion from B_n.


## Verification and scoped source receipt

January 2, 2027. Three independent cold reconstructions by the director, prior-art auditor, and discovery auditor confirmed the full 30,638-byte mathematical version, including the decoupling and diagonal concentration estimates and the support rigidity theorem. Tropp's actual Theorems 4.1.1 and 6.1.1 supply the cited imported concentration estimates. The current source gate distinguishes Luo, de Silva–Zurel, and the qutrit parity-family antecedent from the random-ensemble result. A fresh 10:08 UTC full-record screen of WRS (14,045 records) and AIRR (5,369 records) for parity magic, bound magic, Wigner positivity, and stabilizer distillation found no exact random-ensemble phase-window or support theorem. The canonical repository tree at 522f07ee likewise contained no matching random mixing theorem. These scoped screens are not external peer review or proof of absolute novelty. The later editorial insertions are citations and scope clarification only.

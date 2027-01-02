# A dimension-independent exact two-copy Wigner-mixing threshold for parity-biased states: Wigner-negative bound magic in every odd prime power

January 2, 2027.

## Abstract

For the standard discrete Wigner frame on n qudits of a fixed odd prime local dimension p and total dimension d=p^n, let A be the origin parity and define the parity-biased state rho_r=(I−r A)/(d−r). The known Wigner positivity boundary of this family is r=1/d. We prove a substantially larger exact interval of negativity-compatible bound magic:
\[
                 1/d<r\le r_*=(\sqrt6-\sqrt2)/2 .
\]
Specifically, the nonphysical (certificate-only) two-copy Wigner mixing (u,v)→(2u−v,v) sends rho_r tensor rho_r to a positive operator if and only if 0≤r≤r_*. Its passing-state convex hull is closed under arbitrary finite stabilizer protocols, tensor products and postselection; no fixed pure nonstabilizer state can be distilled from a passing input, with an exponential many-target fidelity bound. Moreover the parity interval is EXACT even after convexifying passing states: the minimum possible origin parity expectation across the entire convex hull is (1−dr_*)/(d−r_*). This gives the exact uniform upper bound on output odd-parity population for all these inputs, attained by keeping one boundary input. The theorem extends the recent qutrit-specific Hexagon reflection threshold to every odd prime power, strengthening the previously known dimension-dependent examples of Luo and de Silva–Zurel. We do not claim first Wigner-negative bound magic, actual optimal distillation threshold, or optimality over all possible certificates.

## 1. Prior and setup

The existence of Wigner-negative bound magic was recently proved by Luo [L] and independently more generally by de Silva and Zurel [DSZ]. In the exact parity family below, Luo arXiv:2611.41046v4 Theorem 3, Eq. (7), gives r=(d+4)/(4d+1) for a single qudit of odd prime d≥5, via PPT Weyl channel outputs, and a separate qutrit case. De Silva–Zurel arXiv:2612.01428, Lemma 3.8 and Eq. (3.9), give r=3/(2D) for any total odd dimension D of their n-qudit construction, using a sum/difference Wigner test. Neither is claimed anew here.

Hexagon [H] of December 2026 uses the two-copy *reflection* (u,v)→(2v−u,v) over F3 and improves the qutrit Strange-state depolarizing threshold to p_star=3/(2+sqrt2+sqrt3). The same threshold in our r parameter is r_*=(sqrt6−sqrt2)/2. Their exact Theorems 1.1 and 1.2 give the qutrit fidelity and rigidity conclusions, and Theorem 6.2 establishes optimality there over the indicated class of all finite-copy linear mixing tests. Our qutrit specialization is precisely that earlier certificate, not a new qutrit threshold. We extend the exact certificate and its convex-hull parity extremum to arbitrary odd-prime local dimension and arbitrary numbers of qudits by a single dimension-independent calculation. The map used below specializes to their reflection over F3 but in general is a different invertible linear mixing.

Fix an odd prime p, let G=F_p^n, V=G×G, d=p^n. Use centered Weyl operators T_u with T_uT_v=chi([u,v]/2)T_{u+v}, T_u*=T_−u, where chi is the nontrivial p-th root character and [ , ] the standard nondegenerate alternating form. The origin parity A acts by A|x>=|−x>, and A_u=T_u A T_u*. Standard identities, directly from the Weyl relation, are
\[
 A_u=A_u^*,\quad A_u^2=I,\quad {\rm Tr}A_u=1,\quad
 {\rm Tr}A_uA_v=d\delta_{uv},\quad \sum_u A_u=dI,\quad
 A A_u A=A_{-u}.                                                        (1)
\]
The Wigner coefficients and Weyl characteristic are
\[
 w_X(u)=d^{-1}{\rm Tr}(A_uX),\quad X=\sum_u w_X(u)A_u,\quad
 \chi_X(a)={\rm Tr}(X T_a)=\sum_u w_X(u)\chi([a,u]).                       (2)
\]
The last sign is fixed by the corresponding standard convention for [ , ]; replacing signs consistently leaves all results unchanged. Tensor products factor.

For r∈[0,1], define
\[
 \rho_r=\frac{I-rA}{d-r}=aI+bA,\quad
 a=(d-r)^{-1},\quad b=-ra.
\]
It is a state since A has eigenvalues ±1 and trace one. Its Wigner vector is w(u)=a/d+b 1_{u=0}. Thus w(0)=(1-dr)/(d(d-r)), and all other coefficients positive. The Wigner function is negative precisely at the origin when r>1/d.

Define the linear map L on two-copy operators by
\[
             {\cal L}(A_u\otimes A_v)=A_{2u-v}\otimes A_v.                (3)
\]
It permutes an orthogonal Hermitian basis, so is a Hermiticity-preserving, trace-preserving Hilbert–Schmidt isometry. It is invertible since 2 is invertible in F_p, and is NOT presumed positive or completely positive. The only use of this map is to test the positivity of
\[
                      Y_X={\cal L}(X\otimes X).                         (4)
\]
Call a state passing when Y_X≥0. Let B_n be the convex hull of these passing states on n qudits (and B_0={1}). The set of passing states is compact by continuity, so B_n is also compact in finite dimension. 

The map (3) is compatible with tensor multiplication by regrouping the two copies of each subsystem; therefore passing states tensor to passing states, and the families B_n are tensor-closed. The second marginal is exactly
\[
                   {\rm Tr}_1 Y_X=({\rm Tr}X)X.                        (5)
\]
Indeed the first output phase-point always has trace one, and summing its coefficients over u gives Tr X. This identity holds even before positivity.

## 2. Operational closure and pure-state exclusion

Lemma 1. Every finite stabilizer protocol using Clifford gates, stabilizer ancillas, full spectral measurement of Pauli observables, classical randomness and feedforward, and discards sends B_n into B_m, conditional on any positive-probability specified event. Every pure stabilizer state passes.

Proof. For any Clifford on n qudits, conjugation sends A_u to A_{Mu+c} with M symplectic linear and c a translation. Equation (3) commutes with applying this same Clifford to both copies, since 2(Mu+c)−(Mv+c)=M(2u−v)+c. For a computational-basis projection with removal of one qudit, F=⟨j|⊗I, the exact single phase-point identity in the measured coordinate is
\[
 F A_{(q,z;u_{\rm rest})}F^*=1_{q=j} A_{u_{\rm rest}}.
\]
On the two output copies after mixing, the conditions are 2q−q'=j, q'=j, equivalent to q=q'=j. Consequently L commutes with applying F to both copies, with the corresponding smaller-system L on the output. A full spectral measurement of a nonidentity Pauli is reduced to this computational projection via a Clifford: its nonzero Weyl label can be taken to a single-site Z label by symplectic basis extension. If the measured qudit is retained, append the corresponding computational stabilizer state. Identity Pauli outcomes are trivial. 

For a pure stabilizer state s, w_s is uniform on an affine Lagrangian subspace a+H of cardinality d. The product Wigner vector of s⊗s is uniform on (a+H)², preserved by (u,v)→(2u−v,v) since that linear affine mixing and its inverse preserve this product. Thus Y_s=s⊗s≥0. Appending pure stabilizer ancillas respects passing by the tensor identity. Mixed stabilizer ancillas are convex decompositions into these. Discarding may be refined into computational-basis projection and forgetting the result. A refined branch therefore consists of the passing-preserving primitives just verified. If a state passes and the branch K succeeds, the unnormalized output has test operator K⊗K Y_X (K*)⊗(K*) (including tensor ancillas as appropriate), so it passes after positive normalization. Convex combinations of passing inputs and classical mixing of successful branches give convex combinations of passing outputs, with weights proportional to the success probabilities. This proves the full B closure, including adaptive choices and arbitrarily small but positive success. No physical implementation of L is used. QED.

Lemma 2. A pure state passes if and only if it is a stabilizer state.

Proof. The sufficiency was shown above. Suppose X=P=|psi><psi| passes. By (5) Y_P is a positive trace-one operator with pure second marginal P. It must factor Y_P=R⊗P for a state R: for example its expectation on I⊗(I−P) is zero, and positivity annihilates this entire orthogonal subspace; its range is in the first space tensored with the one-dimensional range of P. 

Taking joint Weyl characteristics in (3), (2) yields
\[
 \chi_{Y_P}(a,b)=\chi_P(2a)\chi_P(b-a).
\]
Setting b=0 identifies chi_R(a)=chi_P(2a)chi_P(−a). Thus for all a,b,
\[
 \chi_P(2a)\chi_P(b-a)
   =\chi_P(2a)\chi_P(-a)\chi_P(b).                                      (6)
\]
If chi_P(2a)≠0, set b=a and cancel to get |chi_P(a)|=1, using adjoint symmetry. If chi_P(u)≠0 this implies |chi_P(u/2)|=1. Repeated multiplication by 1/2 is a finite permutation cycle on V because p is odd, so after finitely many iterations it returns to u. Therefore every nonzero characteristic value has modulus one.

For a pure state, modulus-one expectation of a unitary implies that psi is its eigenvector (equality in Cauchy–Schwarz). The nonzero-support Weyls thus have a common eigenvector. Their labels commute symplectically by the Weyl commutator relation, and form an additive subgroup: a product of two such Weyls or an adjoint is again one with this eigenvector and nonzero scalar eigenvalue. Since the field is prime this subgroup is an isotropic linear subspace. Purity and orthogonality give sum_a |chi_P(a)|²=d Tr P²=d. The support consequently has cardinality d, so is maximal isotropic. Its common eigenvectors are exactly pure stabilizer states (symplectic basis extension to computational Z generators proves this directly). QED.

Theorem 1 (exponential pure-target obstruction). For any fixed pure nonstabilizer target P on m qudits, there is an explicit constant
\[
                         c_P=\|{\cal L}(P\otimes P)\|_\infty^{1/2}<1   (7)
\]
such that for every σ∈B_{mℓ},
\[
                          {\rm Tr}(\sigma P^{\otimes\ell})\le c_P^\ell.\tag{8}
\]
In particular passing inputs or their B mixtures cannot be distilled to any fixed pure nonstabilizer target by any finite stabilizer protocol, even with unbounded copy count, arbitrarily rare positive postselection, or mixed stabilizer ancillas. The trace distance from any such target is bounded away from zero uniformly over copy count.

Proof. Since L is a Hilbert–Schmidt isometry, ||Y_P||_2=||P⊗P||_2=1 and Tr Y_P=1. If ||Y_P||_∞=1, its Hermitian spectrum would have exactly one nonzero eigenvalue of magnitude one, which must be +1 by the trace. It would be positive, contradicting Lemma 2. Hence (7) is strictly less than one. For a passing σ, regrouping copies gives
\[
 ({\rm Tr}\sigma P^{\otimes\ell})^2
 = {\rm Tr}[{\cal L}(\sigma\otimes\sigma)\,
                ({\cal L}(P\otimes P))^{\otimes\ell}]
 \le \|Y_P\|_\infty^\ell.
\]
Here the first factor is positive trace one; the equality uses preservation of the real Hilbert–Schmidt pairing by L, not positivity of L as a channel. Taking square roots proves (8). It extends to B by linearity in σ after taking the root. Operational closure gives the distillation claim. The trace-distance obstruction follows by testing the pure target projector. QED. This elementary mechanism extends the qutrit proof in [H], whose special fidelity and branch-rigidity results are credited independently.

## 3. Exact parity family threshold

Use P_1=A⊗I, P_2=I⊗A, Z=A⊗A and let S be swap on the two copies. Set U=(A⊗I) S (A⊗I)=ZS. Orthogonality of the Hermitian basis A_u/√d gives
\[
 \frac1d\sum_v A_v\otimes A_v=S,\qquad
 \frac1d\sum_v A_{-v}\otimes A_v=U.
\]
For the first equality, the same basis expansion holds for any orthonormal Hermitian basis (equivalently check against arbitrary X⊗Y, whose trace pairing with swap is Tr XY). The second follows by parity conjugation. Applying (3) now gives
\[
 {\cal L}(I\otimes I)=I\otimes I,\quad
 {\cal L}(P_2)=P_2,\quad {\cal L}(P_1)=U,\quad
 {\cal L}(Z)=Z,\quad {\cal L}(S)=S.                                    (9)
\]
For example write P_1=d^{-1}Σ_v A_0⊗A_v, which maps to the displayed expression for U. The swap is fixed because equal phase labels remain equal under mixing.

Consequently the test operator for rho_r is exactly
\[
 Y_{\rho_r}=a^2[I-r(P_2+U)+r^2 Z].                                     (10)
\]
All displayed operators preserve the eigenspaces of Z. On its even (+1) eigenspace, P_2,U are Hermitian involutions, so P_2+U≤2I and (10) is positive there for 0≤r≤1, bounded below by a²(1−r)². On its odd (−1) eigenspace, P_1=−P_2 and
\[
                         P_2 U+U P_2=0,
\]
since U=ZS and SP_2=P_1 S. There (P_2+U)^2=2I. Both signs of the resulting eigenvalue ±sqrt2 occur: P_2−U is an invertible operator on that subspace (its square is 2I) and anticommutes with P_2+U, hence interchanges the two sign eigenspaces. The odd subspace is nonzero for d≥3 because A has both signs. Thus Y is positive on it precisely when 1−r²−sqrt2 r≥0. The positive root of that inequality is
\[
                         r_*=(\sqrt6-\sqrt2)/2.                        (11)
\]
This proves the passing-state threshold exactly for all d odd prime power, with no approximation and no dependence on the local prime. Since r_*>1/3≥1/d, the entire nonempty interval 1/d<r≤r_* gives Wigner-negative bound magic by Theorem 1. The previous examples quoted in Section 1 have r≤r_* (strictly for the Luo d≥5 and DSZ general constructions); for qutrits (11) is exactly [H]. For large d this certified interval extends all the way to a negative origin Wigner coordinate of order 1/d with coefficient approaching r_*, rather than just O(d^-2).

## 4. Exact parity extremum of the convex hull, not just direct passing

The following sharp result is stronger than the previous direct passing calculation.

Theorem 2. Across B_n the minimum possible origin parity expectation is
\[
                  m_*=\frac{1-dr_*}{d-r_*}.                            (12)
\]
In particular the intersection of B_n with the parity family {rho_r:0≤r≤1} is exactly the interval 0≤r≤r_*. Every successful stabilizer branch from any tensor power of a passing input (or B input) of any number of qudits has on an output of total dimension D the origin odd-parity population at most
\[
                   \frac{1-m_*^{(D)}}2
                   =\frac{(D-1)(1+r_*)}{2(D-r_*)}.                    (13)
\]
The same holds for any translated parity by Clifford covariance. The bound is attained in output dimension D with input rho_{r_*} on that register and the identity branch. For D=3 the odd subspace is the single Strange ray, so (13) is exactly the earlier universal fidelity threshold [H]. In higher dimensions it bounds a subspace population, not the fidelity to a specified pure state (the latter separately obeys (8)).

Proof. Define the nonzero orthogonal projection
\[
 K=\tfrac14(I-Z)\big(I+(P_2+U)/\sqrt2\big).                             (14)
\]
Indeed on the odd joint-parity subspace it is the +sqrt2 spectral projection of P_2+U by the computation in Section 3, and zero elsewhere. Using ZP_2=P_1 and ZU=S, expand
\[
 K=\tfrac14[I-Z+(P_2+U-P_1-S)/\sqrt2].
\]
Since L is an orthogonal permutation, its Hilbert–Schmidt adjoint is its inverse. This inverse fixes I,Z,P_2,S, sends U→P_1 by (9), and sends
\[
 P_1={1\over d}\sum_v A_0\otimes A_v
 \quad\hbox{to}\quad
 F_{1/2}={1\over d}\sum_v A_{v/2}\otimes A_v,
\]
using the inverse label map (u,v)→((u+v)/2,v). Thus for any density matrix ρ, writing m=Tr Aρ,
\[
 {\rm Tr}(K Y_\rho)=
 \tfrac14\left[1-m^2+
   \frac{2m-{\rm Tr}\rho^2-{\rm Tr}[(\rho\otimes\rho)F_{1/2}]}{\sqrt2}\right].  (15)
\]
The trace identity for swap gives Tr ρ². For the last term use (2):
\[
 {\rm Tr}[(\rho\otimes\rho)F_{1/2}]=d\sum_v w_\rho(v/2)w_\rho(v).
\]
Therefore the sum of the two last subtracted terms is exactly
\[
 {\rm Tr}\rho^2+{\rm Tr}[(\rho\otimes\rho)F_{1/2}]
             =\frac d2\sum_v (w_\rho(v)+w_\rho(v/2))^2.                (16)
\]
Here Wigner coefficients are real, and the scalar permutation v→v/2 preserves their squared sum.

The Wigner coordinate at 0 is m/d and the sum of all coordinates is one. Applying Cauchy–Schwarz to the d²−1 nonzero entries of the real vector w(v)+w(v/2) shows that (16) is bounded below by
\[
 2d\left[(m/d)^2+\frac{(1-m/d)^2}{d^2-1}\right].                      (17)
\]
Equality is attained by the parity state with constant Wigner coefficients off 0 and specified m. Equivalently this is the Clifford symplectic twirl of ρ about 0, since symplectic transformations act transitively on nonzero phase labels (extend a nonzero vector to a symplectic basis). Explicitly it is aI+bA with a=(d−m)/(d²−1), b=(dm−1)/(d²−1). It is a density matrix, since −1≤m≤1; it can be written rho_r with r=(1−dm)/(d−m)∈[−1,1]. For m≤1/d, r≥0, and m is strictly decreasing as a function of r, because derivative of (1−dr)/(d−r) is (1−d²)/(d−r)^2<0.

By (15)–(17), for all ρ with this specified m,
\[
                 {\rm Tr}(K Y_\rho)\le {\rm Tr}(K Y_{\rho_r}).
\]
When m<m_*, the corresponding r exceeds r_* and is in [0,1]. Equation (10) evaluates the right side exactly as
\[
                 a^2 {\rm rank}(K)(1-r^2-\sqrt2 r)<0.
\]
This is incompatible with Y_ρ≥0 and K≥0. Thus every passing state has m≥m_*. The inequality is linear in ρ, so remains valid over the entire convex hull B_n. Since rho_{r_*} passes by Section 3 and attains m_*, the bound is exact. Any parity state rho_r with r>r_* violates it and cannot be in B_n, proving the exact interval for the convex hull. Equation (13) is the identity Tr[(I−A)ρ/2]=(1−m)/2 combined with Lemma 1, applied at the output dimension. Translation covariance follows by conjugating the output with a Weyl operator, itself a Clifford. QED.

This proof does not assume the nonlinear passing set is convex, or that independent symplectic twirling of the two copies preserves the test. It uses the single positive projection K and the elementary square norm (16) to control every passing state before convexification. No optimum over other mixing maps is claimed.

## References and exact prior boundaries

[DSZ] N. de Silva and M. Zurel, *Contextuality is not sufficient for magic state distillation*, arXiv:2612.01428, https://arxiv.org/abs/2612.01428 . Actual Lemma 3.8 and Eq. (3.9) provide a Wigner-negative parity state with r=3/(2D) in every total dimension in their odd-dimensional setting; closure and pure-target separation are their antecedent. Their sum/difference coefficient-positivity test is different from (3).

[L] Luo, *Wigner-Negative Bound Magic States Exist*, arXiv:2611.41046v4, https://arxiv.org/abs/2611.41046 . Actual Theorem 3, Eq. (7), gives parity parameter r=(d+4)/(4d+1) for every odd prime d≥5 via PPT Weyl channels; Eq. (8) gives the separate qutrit example via a Werner correspondence. Proposition 1 identifies the parity family by Clifford twirling. This prior existence and twirl are credited.

[H] *Bounding the distillation threshold for the qutrit Strange state by Wigner reflection*, Hexagon 2612.11807v1, https://hexagonmath.org/pdf/2612.11807v1 . Actual Theorem 1.1, Eqs. (1.1)–(1.4), gives the exact qutrit reflection threshold and exponential fidelity obstruction; Section 2.2 gives the qutrit reflection test, and Theorems 1.2, 5.2, 6.2 additional rigidity, catalysis and method-optimality. Our c=2 linear map coincides with their c=−1 over F3. We make no new first qutrit claim, no catalyst claim in this manuscript, and no all-linear-mixing method optimum in higher dimensions.

[G] David Gross, *Hudson's theorem for finite-dimensional quantum systems*, J. Math. Phys. 47, 122107 (2006), arXiv:quant-ph/0602001. Standard odd-prime Weyl/Wigner frame, Clifford covariance and stabilizer affine-support representation.


## Verification and priority receipt

Three independent cold mathematical reconstructions (director, prior-art reviewer and discovery reviewer) passed the complete 19,854-byte mathematical manuscript. Actual primary de Silva–Zurel arXiv:2612.01428 Lemma 3.8, Luo arXiv:2611.41046v4 Theorem 3 and Hexagon 2612.11807v1 Theorem 1.1/Section 2 were read directly and their respective smaller-dimension or smaller-parameter scopes are credited. Fresh 10:08 UTC January 2, 2027 broad WRS (14,045 records) and AIRR (5,369 records) title/abstract parity magic, bound magic, Wigner mixing, stabilizer distillation queries yielded adjacent even-dimensional or single-prime geometry only; no exact all odd-prime-power parity certificate/convex extremum. Current exact targeted search found the credited primary existence and qutrit sources. The director's fresh c0ebebfa16dbef5ca4047ca04b417974a6c3e204 own repository broad DeSilvaZurel/Luo magic/parity fidelity/two-copy mixing/boundmagic aliases were empty. Scoped literature check, not external peer review or exhaustive priority claim.

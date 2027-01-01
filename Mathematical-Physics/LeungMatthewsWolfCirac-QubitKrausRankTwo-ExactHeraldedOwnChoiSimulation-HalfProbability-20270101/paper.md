# Exactly one-half: heralded simulation of rank-two qubit channels from their own Choi state

## Complete forward-LOCC classification, and the two-way separable optimum for amplitude damping

Blake Stone — January 1, 2027

## Abstract

We characterize the maximum input-independent probability of *exact* heralded simulation of a qubit-to-qubit channel from one copy of its normalized Choi state, by forward-only local operations and classical communication with a shared, sender-determined herald, when the Choi rank is at most two. The answer is one for unital or entanglement-breaking channels and exactly one-half for every other channel in this rank class. Thus even arbitrary nonprojective Alice measurements and outcome-dependent trace-preserving Bob corrections cannot improve on accepting two Bell outcomes for the generic nonunital entangled rank-two channel. The proof analyzes the rank-one rays of the two-dimensional Kraus span, separately treating its repeated-root amplitude-damping degeneration. For the nontrivial amplitude-damping channel the same one-half upper bound holds even for arbitrary two-way LOCC and separable instruments. We distinguish this exact probability from approximate simulation fidelity and from simulation with additional or different entangled resources.

## 1. Setting and result

Let \({\cal N}:M_2\to M_2\) be completely positive and trace preserving (CPTP), with normalized Choi state
\[
 J_{\cal N}=(\operatorname{id}\otimes{\cal N})(\Phi_2),
 \qquad
 |\phi_2\rangle=(|00\rangle+|11\rangle)/\sqrt2,\quad
 \Phi_2=|\phi_2\rangle\langle\phi_2|.
\]
Alice holds an unknown input \(S\) and the first register \(A\) of one shared copy of \(J_{\cal N}\), while Bob holds \(B\). There is no additional shared entangled resource and no communication of quantum systems. A successful simulation shall realize exactly the CP map \(p{\cal N}\) on \(S\), for a constant \(p\in(0,1]\); the equality of maps includes arbitrary reference-entangled inputs. We insist that success be a shared classical flag. For forward-only LOCC (denoted \({\rm LOCC}_{\to}\)), the flag is determined by Alice's transcript and communicated to Bob; for every accepted transcript Bob must complete a trace-preserving quantum channel. In particular, the theorem does not cover a different task where success is selected by Bob but need not be known to Alice. For two-way LOCC, the shared flag may depend on both parties' transcripts. A separable instrument means each success and failure branch is a separable CP map across Alice–Bob, and their sum is trace preserving.

The exact deterministic problem was explicitly posed by Leung–Matthews [1] (actual arXiv v2, pp. 10 and 13). Our companion [2] proves the deterministic classification for *every* qubit-to-qubit channel: one shared copy of its own Choi state permits deterministic exact forward-LOCC simulation if and only if the channel is unital or entanglement breaking; the necessity holds even for complete PPT operations. Here we solve the exact heralded probability in an entire rank class.

**Theorem 1.** Suppose \(\operatorname{rank}J_{\cal N}\le2\). The largest input-independent success probability of an exact forward-LOCC simulation of \({\cal N}\) from one copy of \(J_{\cal N}\), with the sender-determined shared herald described above, is
\[
 \boxed{p_\to({\cal N})=
    \begin{cases}
     1,& {\cal N}\text{ unital or entanglement breaking},\\[2pt]
     1/2,&\text{otherwise}.
     \end{cases}}
\tag{1}
\]
Every upper bound is attained. If \({\cal N}\) is a nontrivial amplitude-damping channel, or any channel obtained from it by fixed input/output unitary conjugations, then
\[
 \boxed{p_{\leftrightarrow}({\cal N})=
       p_{\rm SEP}({\cal N})=p_\to({\cal N})=1/2.}
\tag{2}
\]
No corresponding two-way or separable optimum is asserted for all other nonunital rank-two channels, and no heralded classification of rank-three or rank-four channels is asserted.

The result yields the exact probability of the herald, not merely a bound derived from a state entanglement monotone; the discontinuity between strictly nonunital rank-two channels and the unital boundary in (1) concerns *zero simulation error*. It does not assert a discontinuity of optimal approximate performance.

## 2. Reduction to successful Kraus operators

The answer and flag convention are invariant under fixed input and output unitary conjugations. Indeed the given Choi state transforms by the transpose of the input unitary on its first register and by the output unitary on its second register. The parties can undo these local transformations on the resource, apply the calibrated protocol, and apply the corresponding local unitaries to the actual input and output.

In a forward protocol Alice may combine all her operations, including ancillas and discarded registers, into a POVM on \(S A\) giving her complete transcript. Since no Bob message returns, all Bob operations are consolidated into a channel conditioned on that transcript. Refine each accepted Alice effect as a sum of rank-one effects; the refined outcome can be sent to Bob and the same original Bob channel used on every refinement. Shared classical randomness is incorporated into the refined outcome probabilities and effects. Denote an accepted rank-one effect by \(|m_x\rangle\langle m_x|\), with
\(\sum_x |m_x\rangle\langle m_x|\le I_{SA}\). For clarity use matrix vectorization in input-first order,
\[
 |D\rangle\rangle=\sum_{i,j}D_{ji}|i\rangle_S|j\rangle_A .
\]
The insertion of the resource \(\Phi_2\) before applying \({\cal N}\) is equivalent to a single Kraus map from \(S\) into the ideal second half of \(\Phi_2\): on a vector \(z\),
\[
 (\langle m_x|_{SA}\otimes I)(z\otimes|\phi_2\rangle)
      =A_x z,\qquad |m_x\rangle=\sqrt2\,|\overline{A_x}\rangle\rangle .
\tag{3}
\]
This follows immediately by expansion in the computational basis. Since the measurement acts only on Alice's registers, it commutes with the action of \({\cal N}\) on the second half. Conjugation of the POVM inequality thus gives
\[
 \sum_x |A_x\rangle\rangle\langle\langle A_x|\le I_4/2.
\tag{4}
\]
If \(K_0,K_1\) are linearly independent Kraus operators of a rank-two \({\cal N}\), and \(B_{xr}\) the Kraus operators of Bob's channel on an accepted outcome \(x\), then
\[
 \sum_r B_{xr}^\ast B_{xr}=I_2
\tag{5}
\]
and the CP success map has Kraus family \(B_{xr} K_i A_x\). Equality of this success map with \(p{\cal N}\) implies
\[
 B_{xr} K_i A_x\in {\cal V}:=\operatorname{span}_{\mathbb C}\{K_0,K_1\}
 \quad\text{for every successful }x,r,i .
\tag{6}
\]
Indeed a positive sum of the rank-one Choi operators of these matrices has range contained in the range of \(J_{\cal N}\), so every vectorized summand lies in that range. This is exact support containment, not an assumption of equality for individual measurement branches.

Finite instruments suffice for attainment and for all upper bounds below. Allowing countably many outcomes gives the same proof with convergent positive sums. More generally the finite-dimensional continuous-outcome formulation admits an operator-density representation relative to the finite trace of its POVM, and the same positive-sum arguments apply almost everywhere and integrate. In particular pointwise support restrictions hold almost everywhere because the integrated trace on the orthogonal complement is zero. No restriction to four measurement outcomes is used.

## 3. Canonical rank-two channels and the attainable one-half

A rank-one qubit CPTP channel is unitary, hence unital. The unital or entanglement-breaking cases attain probability one by [2] (Pauli-channel teleportation after calibration, or ordinary measure-and-prepare ignoring the resource). It remains to consider nonunital non-entanglement-breaking rank-two channels.

The classical rank-two qubit normal form [3,4], up to fixed input and output unitary conjugations, has Kraus operators
\[
 K_0=\begin{pmatrix}c_\alpha&0\\0&c_\beta\end{pmatrix},
 \qquad
 K_1=\begin{pmatrix}0&s_\beta\\s_\alpha&0\end{pmatrix},
 \quad 0\le\alpha,\beta\le\pi/2,\quad
 c_\theta=\cos\theta,\quad s_\theta=\sin\theta .
\tag{7}
\]
For example Wolf–Cirac [3, Eq. (35)] give the equivalent affine Bloch form with contractions
\((\cos(\alpha-\beta),\cos(\alpha+\beta),\cos(\alpha-\beta)\cos(\alpha+\beta))\), up to signs of the translated third component and calibrated axes. The normal form is for every channel of Kraus rank two, not just a chosen family of amplitude-damping models.

The map in (7) is unital exactly when \(\alpha=\beta\), since the difference between its output on \(I\) and \(I\) is diagonal with first component \(s_\beta^2-s_\alpha^2\). It is entanglement breaking exactly when \(\alpha+\beta=\pi/2\) among the nonunital forms: the normalized Choi partial transpose has two \(2\times2\) diagonal blocks, whose respective determinants are
\[
  (c_\alpha^2 c_\beta^2-s_\alpha^2 s_\beta^2)/4
  \quad\text{and its negative}.
\]
Both must be nonnegative for PPT; with nonnegative trigonometric entries this is equivalent to \(c_\alpha c_\beta=s_\alpha s_\beta\), or \(\alpha+\beta=\pi/2\). By the qubit PPT/separable criterion this is entanglement breaking. In particular every nonunital non-EB form in the interior has the indicated three nonzero Bloch contractions, and \({\cal N}\) is invertible as a linear map on \(M_2\): its full Pauli-transfer matrix is triangular in a basis beginning with the identity, with nonzero diagonal.

Let \(Z=\operatorname{diag}(1,-1)\). Then \(Z K_0 Z=K_0\), \(Z K_1 Z=-K_1\), so
\[
 Z{\cal N}(ZXZ)Z={\cal N}(X).
\tag{8}
\]
Use the ordinary Bell measurement over the given Choi state and accept precisely the two outcomes whose inserted unitary is \(I\) or \(Z\). For each outcome (3) has insertion \(I/2\) or \(Z/2\), because the resource is maximally entangled *before* \({\cal N}\). Each consequently has input-independent probability \(1/4\). Apply the \(Z\) correction when necessary using (8). The accepted map is \({\cal N}/2\). This gives probability \(1/2\) with a sender-determined shared flag throughout the excluded rank-two class, including canonical endpoints.

We now prove the upper bound without restricting Alice's POVM or Bob's correction.

## 4. The generic two-rank-one-ray case

Suppose every sine and cosine in (7) is nonzero, \(\alpha\ne\beta\), and \(\alpha+\beta\ne\pi/2\). Set
\[
 q=\sqrt{\frac{c_\alpha c_\beta}{s_\alpha s_\beta}}>0,\qquad
 L_\pm=K_0\pm q K_1.
\tag{9}
\]
The only nonzero rank-one matrices in \({\cal V}\), up to scalar, are \(L_+\) and \(L_-\); this follows by taking the determinant of \(uK_0+vK_1\), namely \(u^2c_\alpha c_\beta-v^2s_\alpha s_\beta\). Both matrices in (9) have rank one and are linearly independent. Their output column directions may be represented by
\[
 v_\pm=(c_\alpha,\ \pm q s_\alpha)^T,
\]
and their input row directions by
\[
 w_\pm=(c_\alpha,\ \pm q s_\beta).
\]
Each pair consists of linearly independent vectors. The output pair is nonorthogonal: its unnormalized inner product is
\[
 c_\alpha^2-q^2s_\alpha^2
      =(c_\alpha/s_\beta)(c_\alpha s_\beta-c_\beta s_\alpha)\ne0 .
\tag{10}
\]
Normalize the output vectors when discussing preservation of their inner product. Also \(ZL_\pm Z=L_\mp\).

Fix any nonzero successful insertion \(A=A_x\) with rank two, hence invertible. Write \(B_r=B_{xr}\). Equation (6) implies \(B_r L_\pm A\in{\cal V}\), and each such matrix is either zero or a nonzero multiple of \(L_+\) or \(L_-\). Its input row direction, when nonzero, is \(w_\pm A\), independent of \(r\). By (5) for each original output direction \(v_\pm\) at least one \(B_r v_\pm\) is nonzero. The two row directions \(w_\pm A\) are distinct because \(A\) is invertible. It follows that there is a permutation \(\pi\) of the two signs such that *every* nonzero \(B_rL_\pm A\) is a scalar multiple of \(L_{\pi(\pm)}\). Consequently every \(B_rv_\pm\) lies in the output line of \(v_{\pi(\pm)}\) (with zero allowed).

Thus the trace-preserving Bob channel takes the two normalized pure line states \(v_+,v_-\) to the same two pure line states, either fixed or swapped. Such a channel is unitary on their span. To verify this, take its Stinespring isometry. Purity of the two output states gives images \(v_{\pi(+)}\otimes e_+\) and \(v_{\pi(-)}\otimes e_-\) for unit environment vectors, with phases absorbed into those environment vectors. Preservation of the original nonzero inner product and equality of its magnitude after permutation force
\[
 |\langle e_+,e_-\rangle|=1 .
\]
The environment vectors are therefore proportional; since the two input states span the full qubit space, the isometry factors as a unitary on that space and one fixed environment vector, and Bob's channel is unitary conjugation.

A unitary fixing the two distinct nonorthogonal lines must be scalar: eigenvectors for distinct eigenvalues of a unitary are orthogonal. A unitary swapping the two lines is a scalar times \(Z\), since \(Z\) itself swaps them, and composition with \(Z\) fixes both. It follows that the entire accepted branch, not just its individual Kraus operators, is
\[
 {\cal N}\circ T_{A'},\qquad T_M(X)=M X M^\ast,
 \qquad A'=A\ \text{or }ZA,
\tag{11}
\]
using (8) in the swap case. Both alternatives preserve \(A'^\ast A'=A^\ast A\).

We also need to handle nonzero rank-one Alice insertions \(A\). For such an insertion, all nonzero \(B_r K_i A\) share its input row and have rank one. By (6) each is a scalar multiple of one of \(L_+,L_-\). Their two input row directions are distinct, so every nonzero composite Kraus belongs to the *same* ray. At least one is nonzero by trace preservation of \({\cal N}\) and Bob's channel. Thus the branch is a CP map
\[
 X\longmapsto \operatorname{tr}(A^\ast A X)\,
            |v_\tau^{\,0}\rangle\langle v_\tau^{\,0}|
\]
for one sign \(\tau\), where \(v_\tau^{\,0}\) is the unit output vector on that line; its trace effect is exactly \(A^\ast A\) by trace preservation downstream. There is a unit input vector \(u_\tau\) mapped by \({\cal N}\) to this pure state. Indeed take a unit vector in \(\ker L_{-\tau}\); as \(L_+\) and \(L_-\) have separate row directions, it is not in \(\ker L_\tau\). Since \(K_0=(L_++L_-)/2\) and \(K_1=(L_+-L_-)/(2q)\), both of its nonzero Kraus images lie on the output line of \(L_\tau\). Trace preservation normalizes their sum. Taking a rank-one \(A'\) with that unit output and the row and singular value of \(A\), we have \(A'^\ast A'=A^\ast A\) and the branch again equals \({\cal N}\circ T_{A'}\). We do not need the modified rank-one effects to satisfy (4).

Summing all the accepted branches (11) and this rank-one case, the exact success assumption becomes
\[
 {\cal N}\circ\left(\sum_x T_{A'_x}\right)=p{\cal N}.
\]
Invertibility of the generic non-EB \({\cal N}\) gives \(\sum_x T_{A'_x}=p\,\operatorname{id}_2\). This CP map has Choi rank one. Every nonzero \(A'_x\) is therefore a scalar multiple of \(I\), by the same positive-range argument as (6). In particular no nonzero accepted rank-one insertion is possible. In (11) the original insertion is \(A_x=\zeta_x I\) or \(A_x=\zeta_x Z\), and
\[
 \sum_x|\zeta_x|^2=p .
\tag{12}
\]
All original accepted vectorized insertions consequently lie in the two-dimensional diagonal-matrix subspace. Trace (4) against its orthogonal projection to obtain
\[
 2p=\sum_x \|A_x\|_{\rm HS}^2\le (1/2)\cdot 2=1 .
\tag{13}
\]
(The equality uses \(\|I\|_{\rm HS}^2=\|Z\|_{\rm HS}^2=2\).) This proves the desired upper bound in the full generic case.

## 5. The repeated-root case: an even stronger separable upper bound

In the remaining nonunital non-EB rank-two cases of (7), at least one sine or cosine is zero. They reduce by fixed local calibration and Kraus relabeling to the nontrivial amplitude-damping channel
\[
 K_0=\begin{pmatrix}1&0\\0&q\end{pmatrix},
 \qquad K_1=s E_{12},\qquad 0<q<1,\quad s=\sqrt{1-q^2}.
\tag{14}
\]
For example if \(s_\alpha=0\) then (14) is immediate; exchanging computational basis labels in input and output handles \(s_\beta=0\). If a cosine vanishes, conjugating the output by the bit flip and exchanging the two Kraus operators makes a sine vanish, with a possible input/output label exchange. The all-degenerate corners are unitary or entanglement breaking and were excluded. The nonzero constant \(q\) in (14) is not the parameter of (9).

For (14) we allow an arbitrary separable instrument, a relaxation containing all two-way LOCC. Its success map from \(S A:B\) to Bob's output admits product Kraus operators. Alice's final quantum output is discarded, so by refinement in an orthonormal output basis each product Kraus becomes a row \(\langle m_\ell|\) on \(S A\) and a matrix \(B_\ell\) on Bob's register. Local ancillas may be incorporated into these refined Kraus operators. The CP operation is trace nonincreasing, whence
\[
 \sum_\ell |m_\ell\rangle\langle m_\ell|\otimes
                         B_\ell^\ast B_\ell \le I_{SAB}.
\tag{15}
\]
The effective insertion \(A_\ell\) for the ideal Bell resource satisfies exactly (3), with \(m_\ell\) in place of \(m_x\). Bob's individual matrix need not be a channel; (5) is not imposed. Nevertheless the effective success map has Kraus family \(B_\ell K_i A_\ell\), all lying in the target span \({\cal V}\) by positivity as in (6).

The unique nonzero rank-one ray in this span is \(K_1\), since
\(\det(uK_0+vK_1)=q u^2\). If either \(A_\ell\) or \(B_\ell\) is singular, then every composite Kraus is either zero or on the ray \(K_1\). Hence this product branch contributes zero to the \(K_0,K_0\) coefficient of the target CP map expressed in its linearly independent basis \(K_0,K_1\).

For an invertible pair \(A_\ell,B_\ell\), the nonzero rank-one product \(B_\ell K_1 A_\ell\) must be a scalar multiple of \(K_1\). Its output column direction is \(B_\ell e_1\) and its input row direction is \(e_2^T A_\ell\). The target line \(E_{12}\) therefore forces \(B_\ell e_1\in\mathbb C e_1\) and \(e_2^T A_\ell\in \mathbb C e_2^T\). Both matrices are upper triangular. Write
\[
 A_\ell=\begin{pmatrix}\alpha_\ell&\beta_\ell\\0&\delta_\ell\end{pmatrix},
 \qquad
 B_\ell=\begin{pmatrix}x_\ell&y_\ell\\0&z_\ell\end{pmatrix}.
\]
The coefficient of \(K_0\) in \(B_\ell K_0 A_\ell\) is \(x_\ell\alpha_\ell\), by its top left entry, while the coefficient of \(K_0\) in \(B_\ell K_1 A_\ell\) is zero.

Equality of the success map with \(p{\cal N}\) therefore requires
\[
 p=\sum_{\ell:\ A_\ell,B_\ell\ {\rm invertible}}|x_\ell\alpha_\ell|^2 .
\tag{16}
\]
Indeed its Choi coefficient matrix in the independent basis \(K_0,K_1\) must equal \(p I_2\), so compare the first diagonal entry. This coefficient equality follows even though the basis is not orthonormal: the matrix having the two vectorized Kraus operators as columns is injective and has a left inverse, which extracts the coefficient matrix from the Choi matrix.

Apply the trace-nonincreasing inequality (15) to the single basis input vector \(|00\rangle_{S A}|0\rangle_B\). For an invertible triangular pair, (3) gives
\[
 |\langle 00|m_\ell\rangle|^2\,
       \langle0|B_\ell^\ast B_\ell|0\rangle
         =2|\alpha_\ell|^2|x_\ell|^2 .
\]
The other product Kraus contributions are nonnegative. Thus (15) and (16) imply \(2p\le1\). The ordinary two-outcome protocol of §3 attains this bound, even with only forward communication. We have proved (2) and, since every forward LOCC protocol is separable, completed (1).

For generic rank-two channels the proof of §4 genuinely uses (5): a stochastic Bob correction selected by Bob alone need not preserve the norm of the two line states as a trace-preserving channel does. We do not use §4 to infer the optimum under two-way feedback or SEP. In contrast §5 used the full joint trace-nonincreasing inequality (15), not (4)–(5), so its stronger scope is rigorous.

## 6. Prior results and scope

[1] D. Leung and W. Matthews, *On the power of PPT-preserving and non-signalling codes*, IEEE Trans. Inf. Theory 61 (2015), 4486–4499, arXiv:1406.7142v2, https://arxiv.org/abs/1406.7142v2. Actual pp. 10, 13 pose the deterministic exact single-own-Choi simulation characterization. Their teleportation sufficient condition, Eqs. (54)–(56), supplies the classical simulation mechanism, not the exact heralded upper bounds here.

[2] B. Stone, *Exact simulation of a qubit channel from one copy of its own Choi state: a complete two-dimensional answer to Leung–Matthews, and a quantitative negativity obstruction*, January 1, 2027, https://github.com/blakestone-x/math/blob/966979f58f12da35eff93bc8905f63f44a0963a0/Mathematical-Physics/LeungMatthews-Pirandola-QubitChannels-ExactOwnChoiSimulationClassification-QuantitativeNegativityObstruction-20270101/paper.md. Companion proof of deterministic classification for all qubit channels and quantitative heralded relaxation bound. We use only its elementary affirmative unital and entanglement-breaking directions, also recalled in §3. The present theorem is an exact probabilistic classification for a different, lower-rank subclass.

[3] M. M. Wolf and J. I. Cirac, *Dividing quantum channels*, Commun. Math. Phys. 279 (2008), 147–168, https://arxiv.org/abs/math-ph/0611057v3. Actual Eq. (35), p.17, explicitly gives the affine canonical form for every Kraus-rank-two qubit channel under unitary conjugations, with reference to the earlier canonical-form work. The normal form (7) is its equivalent two-Kraus parameterization.

[4] M. B. Ruskai, S. Szarek, and E. Werner, *An analysis of completely-positive trace-preserving maps on M2*, Linear Algebra Appl. 347 (2002), 159–187, https://arxiv.org/abs/quant-ph/0005004. Classical qubit channel and generalized-extreme normal forms.

[5] S. Pirandola, R. Laurenza, C. Ottaviani and L. Banchi, *Fundamental limits of repeaterless quantum communications*, Nat. Commun. 8 (2017), 15043, https://arxiv.org/abs/1510.08863. General simulation and Choi-stretchability, with teleportation covariance sufficient. T. P. W. Cope, L. Hetzel, L. Banchi and S. Pirandola, *Simulation of non-Pauli channels*, Phys. Rev. A 96 (2017), 022323, https://arxiv.org/abs/1706.05384. Exact channels reachable from the amplitude-damping resource under a specified noisy teleportation model. These results motivate the exact upper bound beyond any prescribed Bell-measurement model.

[6] K. Fang, *Entanglement cost of simulating qubit channels*, arXiv:2612.03467v1 (December 2, 2026), https://arxiv.org/abs/2612.03467. Actual Theorem 1 uses an optimal **pure** resource of matching entanglement of formation for exact forward-LOCC channel simulation. This is an arbitrary-resource optimization, not the own-Choi mixed-state restriction here.

[7] V. Singh and M. M. Wilde, *Two-way assisted quantum and secret-key capacities from bipartite state distillation*, arXiv:2612.25102v1 (December 15, 2026), https://arxiv.org/abs/2612.25102. Actual p.5 records universal one-Bell-outcome own-Choi simulation at probability \(1/d_A^2\); the principal results use many runs and approximate marginal outputs with a resource depending on input statistics. We do not claim the classical probabilistic Bell construction as new, or derive approximate collective resource rates from (1).

Current primary-source searches covering exact heralded own-Choi channel simulation, amplitude-damping own-Choi success probability, rank-two channel Kraus simulation and the historical source question identified the above covariance, noisy-teleportation, optimal-other-resource and many-run approximate frameworks. Broad own-repository title/source/synonym searches and raw WRS/AIRR semantic screening did not identify a matching exact probability upper bound for arbitrary forward LOCC on all rank-two qubit channels, nor a general separable upper bound for the amplitude-damping subclass. The scope is strictly (1)–(2); no unrestricted-rank or unrestricted-operation frontier is asserted.

Independent cold proof audit: four independent reconstructions passed the shared-herald POVM factor, general rank-two canonical form, rank-one Kraus rays and nonorthogonality, pure output Stinespring argument, rank-one insertion reduction, exact two-dimensional effect budget, and the amplitude-damping separable joint effect converse. No numerical optimization or restriction to a prescribed measurement is used for the upper bounds. Current prior checks included direct inspection of WRS-P008820 (exact probe number for channel tomography, not channel simulation) and WRS-P006293 (qutrit magic-resource CPWP simulation cost), neither of which overlaps the precise result (1)–(2).

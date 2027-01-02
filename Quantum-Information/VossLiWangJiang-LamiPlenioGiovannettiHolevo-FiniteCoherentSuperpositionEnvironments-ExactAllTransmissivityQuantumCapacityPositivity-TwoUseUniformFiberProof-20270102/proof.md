# Every nontrivial finite coherent superposition unlocks bosonic quantum communication at every unbalanced transmissivity

## Abstract

Consider a beam-splitter attenuator with any fixed transmissivity \(0<\tau<1\) and a fixed pure environment that is a finite superposition of distinct multimode coherent states, with at least two nonzero components. At every \(\tau\ne1/2\) we prove positive coherent information on at most two uses, and hence positive unassisted quantum capacity under every strictly positive mean signal-energy constraint. Neither the environment amplitudes nor their coefficients are tuned to the transmissivity. The construction uses no heralding, environment measurement, classical feedback, or other channel. Two uses suffice even at all exact label-collision transmissivities. The key is a passive rotation of two product environments along the vector formed from a shortest and a longest coherent-label difference. Every fiber of the resulting auxiliary-mode projection consists of a singleton or an equilateral configuration of the same edge length. Exact support inclusions then turn a rare-vacuum input mixture into strictly positive coherent information. For two coherent components, including an arbitrary unbalanced cat and any common Gaussian transform thereof, one use suffices at every unbalanced transmissivity. For general finite superpositions, one use suffices outside a finite explicit collision set. At balance the exact displaced-parity criterion is supplied by our previously established arbitrary-normal-pure-environment theorem, giving a complete capacity-positivity classification on this new class. Voss–Li–Wang–Jiang's numerical and analytical cat/comb schemes and earlier tunable-environment pure-loss results are explicit antecedents; we do not claim that cat environments were first considered here.

## 1. Setting and exact statements

For \(s\ge1\), let \(\mathcal H_s=\ell^2(\mathbb N_0^s)\) carry \(s\) oscillator modes. For \(\alpha\in\mathbb C^s\), write \(|\alpha\rangle\) for the normalized coherent vector with amplitude \(\alpha\). Its mean total photon number is \(\|\alpha\|^2\). The environment is
\[
 |\psi\rangle=\sum_{a\in S} c_a |a\rangle,\qquad
 S\subset\mathbb C^s\ \text{finite},\quad c_a\ne0,
 \quad \|\psi\|=1.
 \tag{1}
\]
Every label in \(S\) is distinct. Set \(T=\sqrt\tau\), \(R=\sqrt{1-\tau}\). The Stinespring isometry \(V_\psi\) is defined by placing the environment in \(|\psi\rangle\) and applying the real beam-splitter transformation on each mode pair:
\[
 |\beta\rangle|a\rangle\longmapsto |T\beta+Ra\rangle\,|-R\beta+Ta\rangle .
 \tag{2}
\]
The signal channel \(\Phi_{\tau,\psi}\) is obtained by discarding the second output; its complement discards the first. We use von Neumann entropy \(S(\rho)=-\operatorname{Tr}\rho\log\rho\) and coherent information \(I_c(\rho,\Phi)=S(\Phi(\rho))-S(\Phi^c(\rho))\) whenever the entropies are finite. All witnesses below have finite-dimensional output supports, so both entropies are finite.

For any \(E>0\), \(Q_E(\Phi)\) means the unassisted quantum capacity subject to total mean photon number at most \(nE\) on \(n\) uses, summing the \(s\) modes of each use. The environment is fresh and fixed in each use.

**Theorem 1 (complete unbalanced positivity).** Suppose \(|S|\ge2\) and \(0<\tau<1\), \(\tau\ne1/2\). There is a state on two uses, equal to a convex mixture of two specifically described pure states of finite mean energy, for which
\[
 I_c(\rho,\Phi_{\tau,\psi}^{\otimes2})>0.
 \tag{3}
\]
Consequently \(Q_E(\Phi_{\tau,\psi})>0\) for every \(E>0\). The input can be constructed from the coherent labels alone except for normalization; no tuning of the environment is required. For each fixed \(\tau\), the positive coherent-information witness can also be approximated by a finite-photon-support witness without losing positivity.

**Theorem 2 (one-use cases).** Under the same assumptions on the environment, a one-use positive coherent-information witness exists at all unbalanced transmissivities if the labels in \(S\) are pairwise equidistant. This includes every two-component coherent superposition. For arbitrary \(S\) with at least two labels, a one-use witness exists at every \(\tau\in(0,1)\) outside a finite explicit set of values; the exceptional set is the image under \(\kappa\mapsto\kappa/(1+\kappa)\) of
\[
 \mathcal C_S=\{\kappa>0:\ \kappa(\delta-\delta')=a'-a
 \text{ for some }a,a'\in S,\ 
 \delta,\delta'\in S-S,\ (a,\delta)\ne(a',\delta')\}.
 \tag{4}
\]
The finite set is only a sufficient-exception list for this witness, not a list of zero-capacity parameters.

**Corollary 3 (all parameters and Gaussian transforms).** For every pure state of the form (1) with \(|S|\ge2\), quantum capacity and private capacity are strictly positive under every positive input-energy budget at every \(\tau\ne1/2\) in \((0,1)\). At balance both capacities vanish precisely when the environment is invariant under displaced parity, by the previously established general theorem [4]. For a single coherent component, the capacity-positivity threshold is that of quantum-limited pure loss, namely \(\tau>1/2\). The same statements extend to all pure environments obtained by applying a fixed multimode Gaussian unitary to (1). At \(\tau=0\) the channel is replacement and at \(\tau=1\) it is identity. No assertion of exact positive rate, additivity, a transmissivity-uniform rate, or positivity for every arbitrary non-Gaussian pure environment is made.

Theorem 1 is the main new support mechanism. The finite generic list and cat result of Theorem 2 are useful simplified one-use forms. Section 5 derives the capacity and constraint statements; Section 6 credits the balanced classification and gives the Gaussian equivalence.

## 2. Finite coherent-label algebra and support leakage

Two elementary tools allow us to reason exactly, not by approximate orthogonality of coherent states.

**Lemma 1 (finite independence and coefficient supports).** Any finite set of distinct coherent vectors on any finite number of modes is linearly independent. If a bipartite vector has a finite expansion
\[
 |\Omega\rangle=\sum_{b,e} M_{b,e}|b\rangle|e\rangle
 \tag{5}
\]
in two finite sets of distinct coherent vectors, the support of its first reduced density operator is the span of the vectors \(\sum_b M_{b,e}|b\rangle\), indexed by \(e\); the second support is the span of \(\sum_e M_{b,e}|e\rangle\), indexed by \(b\).

Proof. In the Bargmann representation the coherent vector is \(e^{-\|a\|^2/2} e^{a\cdot z}\). Choose \(v\in\mathbb C^s\) with all \(a\cdot v\) distinct; the complements of finitely many proper complex linear hyperplanes have nonempty intersection. Restriction to \(z=tv\) gives a linear combination of exponentials with distinct exponents. Differentiating at \(t=0\) through one less than the number of labels gives an invertible Vandermonde system, so all coefficients are zero. For (5), partial contractions with all vectors on one side give exactly the linear span of the corresponding coefficient vectors on the other: the finite independent coherent family admits dual linear functionals in its span, and every such functional is realized by a vector via the Hilbert-space inner product. The range of a finite-rank reduced state of a pure vector is exactly the span of its partial contractions. This proves both statements. No assertion about the coherent vectors being orthogonal has been made. In particular a vector has unique coordinates in the coherent labels of any such finite span.

**Lemma 2 (strict entropy leakage).** Let \(V\) be an isometry, and \(g,p\) normalized pure input vectors whose joint outputs are supported in a common product of finite-dimensional subspaces. Denote their output marginals on receiver \(B\) and complement \(C\) by \(B_g,B_p,C_g,C_p\). If
\[
 \operatorname{supp} C_p \subseteq \operatorname{supp} C_g,\qquad
 \operatorname{supp} B_p\not\subseteq\operatorname{supp} B_g,
 \tag{6}
\]
then \(\rho_\epsilon=(1-\epsilon)|g\rangle\langle g|+\epsilon|p\rangle\langle p|\) has strictly positive coherent information for all sufficiently small \(\epsilon>0\).

Proof. For density matrices \(A,B\) on a finite-dimensional space, the entropy of their mixture satisfies
\[
 S((1-\epsilon)A+\epsilon B)=S(A)-\epsilon\log\epsilon\,\operatorname{Tr}(P_{\ker A}B)+O(\epsilon)
 \quad (\epsilon\downarrow0).
 \tag{7}
\]
To see this, separate the strictly positive eigenvalues of \(A\) by a fixed spectral gap from zero. The positive cluster changes by \(O(\epsilon)\) and its entropy contribution is Lipschitz. The zero cluster has first-order eigenvalues \(\epsilon\mu_j+O(\epsilon^2)\), with \(\mu_j\) the eigenvalues of the compression of \(B\) to the kernel of \(A\), by finite-dimensional Hermitian perturbation theory. This first-order assertion also follows by conjugating the matrix with a unitary \(I+O(\epsilon)\) whose first-order skew generator cancels the off-diagonal block between the support and kernel of \(A\), and applying the eigenvalue norm bound to the resulting block diagonal matrix. All eigenvalues remain nonnegative. If \(\mu_j>0\) its entropy is \(-\epsilon\mu_j\log\epsilon+O(\epsilon)\); if \(\mu_j=0\) the eigenvalue is \(O(\epsilon^2)\) and its entropy is \(O(\epsilon^2|\log\epsilon|)\). This establishes (7).

The pure joint output \(Vg\) gives \(S(B_g)=S(C_g)\). Under (6) the complementary coefficient in (7) is zero, while the receiver coefficient \(L=\operatorname{Tr}(P_{\ker B_g}B_p)\) is strictly positive: a positive matrix whose trace against the kernel projection is zero has its range in the orthogonal complement of that kernel. Thus
\[
 I_c(\rho_\epsilon)=-\epsilon\log\epsilon\,L+O(\epsilon)>0
 \tag{8}
\]
for \(\epsilon\) small enough. The two signals need not be orthogonal. This argument is the exact finite-rank leakage mechanism previously useful for finite-Fock environments [5]; here support relations are in nonorthogonal coherent-coordinate families.

## 3. Two uses: a shortest/longest-difference rotation

Choose a nearest pair and a farthest pair in the finite set \(S\); write their oriented nonzero differences as \(d_-\) and \(d_+\). Then
\[
 \ell_-=\|d_-\|=\min_{a\ne b\in S}\|a-b\|>0,\qquad
 \ell_+=\|d_+\|=\max_{a,b\in S}\|a-b\|.
\]
Set \(w=(d_-,d_+)\in\mathbb C^{2s}\), \(L=\|w\|=(\ell_-^2+\ell_+^2)^{1/2}\). Take a complex unitary matrix \(U\) on \(\mathbb C^{2s}\) mapping \(w\) to \(L e_1\) (where \(e_1\) is the first coordinate vector). Its passive Fock-space implementation \(\Gamma(U)\) sends \(|z\rangle\) to \(|Uz\rangle\) without a label-dependent phase, as follows from the covariance of creation operators and preservation of the vacuum. The two product environments have initial coherent-label set \(S\times S\), with all product coefficients nonzero. After this passive representation change, write the label set \(U(S\times S)\) as
\[
 S'=\{(a,\gamma):\gamma\in G,\ a\in A_\gamma\}\subset \mathbb C\times\mathbb C^{2s-1},
 \quad
 |\psi'\rangle=\sum_{\gamma\in G}\sum_{a\in A_\gamma} c_{a,\gamma}|a\rangle|\gamma\rangle.
 \tag{9}
\]
Here \(G\) is finite with distinct labels, each \(A_\gamma\) is finite with distinct labels, and every \(c_{a,\gamma}\ne0\).

This rotation is a mathematical change of coordinates, not an operation that must be applied to the environment by the sender. More precisely, simultaneous rotations \(U\) on the input signal and the environment commute with the identical real beam-splitter transformations (2) across all \(2s\) mode pairs. This follows from the block matrices \(\left(\begin{smallmatrix}TI&RI\\-RI&TI\end{smallmatrix}\right)\) and \(\operatorname{diag}(U,U)\) commuting on coherent amplitudes, which implies the same equality of unitaries since coherent vectors span densely. Thus feeding \(\Gamma(U)^*\) applied to a chosen rotated signal and then applying \(\Gamma(U)\) to the receiver gives precisely the receiver output for (9) and that chosen rotated signal, and the complement transforms by the same local rotation. Entropies and support inclusions are invariant under these local output unitaries. Input energies are preserved by the passive rotations. The construction below therefore uses two independent copies of the original fixed channel, not independent access to any environmental mode.

**Lemma 3 (uniform equilateral fibers).** Every \(A_\gamma\) is either a singleton or a set of pairwise distances exactly \(L\). At least one fiber contains two distinct points.

Proof. Let \((a,\gamma),(b,\gamma)\) be distinct labels in the same fiber. Their preimages in \(S\times S\) have difference \((a-b)w/L=t w\) with complex \(t\ne0\). Both its coordinate differences are nonzero. The first is a difference in \(S\) of norm \(|t|\ell_-\), so \(|t|\ge1\). The second is a difference in \(S\) of norm \(|t|\ell_+\), so \(|t|\le1\). Hence \(|t|=1\), proving \(|a-b|=L\). Choosing the product of the two endpoints defining \(d_-,d_+\) gives two different points with difference exactly \(w\), which are projected into the same auxiliary fiber. Their active labels differ by \(L\). This proves the statement. Each nonsingleton fiber in fact has at most three points because it is an equidistant subset of the complex plane; only the common-distance property will be used.

The short/long pair device works for arbitrary complex multimode label sets, with no generic-position hypothesis and no restriction on rational coordinates.

## 4. The common shift probe and exact support inclusions

Set \(\kappa=T^2/R^2=\tau/(1-\tau)>0\). Define
\[
 \mathcal D=\{0\}\ \cup\!
 \bigcup_{\gamma\in G}\{b-a:\ a,b\in A_\gamma,\ a\ne b\}.
 \tag{10}
\]
Every nonzero \(\delta\in\mathcal D\) has modulus \(L\). The set contains at least one nonzero difference and its negative. Choose any nonzero coefficients \(d_\delta\) for all distinct \(\delta\in\mathcal D\), normalized so that the following state is a unit vector:
\[
 |g\rangle=\sum_{\delta\in\mathcal D} d_\delta\, |(T/R)\delta\rangle|0_{\mathrm{aux}}\rangle,\qquad
 |p\rangle=|0\rangle|0_{\mathrm{aux}}\rangle .
 \tag{11}
\]
For example, equal initial coefficients and a scalar normalization work, since finite coherent independence ensures their sum is nonzero.

Apply the passive-coordinate representation of Section 3 and (2) to (11) and (9). For \(g\), the exact joint output is
\[
 \sum_{\gamma,a,\delta} d_\delta c_{a,\gamma}
 \left|\,R(a+\kappa\delta),R\gamma\,\right\rangle_B
 \left|\,T(a-\delta),T\gamma\,\right\rangle_C.
 \tag{12}
\]
Here \(a\in A_\gamma,\delta\in\mathcal D\). The amplitude factors \(R,T\) arise because \(T(T/R)\delta=R\kappa\delta\) and \(-R(T/R)\delta=-T\delta\). For \(p\) the analogous expression consists of the terms \(\delta=0\), with the coefficient \(d_0\) omitted. Repeated exact receiver or complementary labels in (12) are grouped as in (5). Distinct auxiliary labels never coalesce because \(R,T>0\); within each side all distinct combined labels are linearly independent by Lemma 1. Thus fiber selection in coefficient calculations uses independent vectors and their dual functionals, not projection onto orthogonal physical subspaces.

### 4.1. Every probe complementary label belongs to the baseline support

If \(A_\gamma=\{a\}\), the receiver label \((Ra,R\gamma)\) comes in (12) only from the term \((\gamma,a,\delta=0)\): there is no other active label in this fiber and \(\kappa>0\). Its coefficient row in (5) is thus a nonzero multiple of the single coherent vector \(|Ta,T\gamma\rangle_C\).

If \(A_\gamma\) is nonsingleton, fix any \(a\in A_\gamma\) and choose \(b\in A_\gamma\setminus\{a\}\). Put \(\delta=b-a\in\mathcal D\). The receiver label \((R(b+\kappa\delta),R\gamma)\) in (12) is produced by the choice active label \(b\) and shift \(\delta\). We claim that this receiver label occurs in no other term of (12).

For any \(x\in A_\gamma\), the real linear functional \(x\mapsto\Re(\overline\delta\,x)\) has its unique maximum at \(b\). Indeed its increment from \(a\) to \(b\) is \(|\delta|^2=L^2\); for any \(x\ne a,b\) equidistance gives \(\Re(\overline\delta(x-a))=L^2/2\), by expanding \(|x-b|^2=|x-a|^2=|\delta|^2\). The same functional on all \(\delta'\in\mathcal D\) has its unique maximum \(L^2\) at \(\delta'=\delta\): this follows from Cauchy–Schwarz on the common radius \(L\), and the zero shift has value zero. Because \(\kappa>0\), the sum \(x+\kappa\delta'\) uniquely maximizes the functional over all pairs at \((b,\delta)\). In particular its value \(b+\kappa\delta\) cannot be reproduced by a different pair. The auxiliary coordinate distinguishes the other fibers. Hence the relevant receiver row contains exactly the nonzero entry \(d_\delta c_{b,\gamma}\) in column \((T(b-\delta),T\gamma)=(Ta,T\gamma)\).

In either case the vector \(|Ta,T\gamma\rangle_C\) belongs to the baseline complement's support by Lemma 1. The probe support is exactly the span of these vectors: its receiver labels \((Ra,R\gamma)\) are all distinct, its complementary labels are all distinct, and its coefficients are nonzero. We have therefore established
\[
 \operatorname{supp} C_p\subseteq\operatorname{supp} C_g .
 \tag{13}
\]
This assertion is exact even at all beam-splitter label collisions elsewhere in (12).

### 4.2. The receiver probe has a label outside baseline support for \(\kappa\ne1\)

Fix a nonsingleton fiber and an \(a\in A_\gamma\). The probe receiver vector \(|Ra,R\gamma\rangle_B\) is in the probe support. In the baseline (12) its row occurs only for active label \(a\), shift zero. In fact if \(x+\kappa\delta'=a\) with \(x\in A_\gamma\) and \(\delta'\ne0\), then \(x\ne a\) and \(L=|a-x|=\kappa|\delta'|=\kappa L\). This is impossible when \(\kappa\ne1\). Hence its sole entry is \(d_0 c_{a,\gamma}\ne0\) in complementary column \((Ta,T\gamma)\).

Choose a partner \(b\ne a\) and \(\delta=b-a\) as in Section 4.1. The distinct receiver row \((R(b+\kappa\delta),R\gamma)\) also contains a sole nonzero entry \(d_\delta c_{b,\gamma}\) in precisely the same complementary column. The rows are distinct since \(b+\kappa\delta-a=(1+\kappa)\delta\ne0\). For any vector in the baseline receiver support, which by Lemma 1 is the linear span of the column vectors, the two row coefficients must therefore be fixed nonzero multiples of one common scalar (the coefficient of that complementary column). This relation persists even if other columns are linearly dependent and regardless of all other receiver collisions.

The single coherent vector \(|Ra,R\gamma\rangle_B\), written in the independent combined receiver label family, has row coefficient one in its own row and zero in the exterior row. It cannot satisfy that relation. It follows that it is not in the baseline receiver support, so
\[
 \operatorname{supp} B_p\not\subseteq\operatorname{supp} B_g.
 \tag{14}
\]
At least one nonsingleton fiber exists by Lemma 3. The excluded case \(\kappa=1\) is exactly \(\tau=1/2\); no conclusion about that case has been obtained from this argument.

The pure joint outputs (12) and the probe expansion have finite Schmidt support. Equations (13)–(14) and Lemma 2 give a strict positive two-use coherent-information witness. Rotation back to the actual two-use signal, as explained after (9), preserves coherent information and finite energy. This establishes Theorem 1's main assertion (3). It does not involve postselection or treating the auxiliary fibers as classical flags: all amplitudes remain coherent, and the only role of the fibers is to organize exact coordinate support calculations.

## 5. One use and energy constraints

### 5.1. Equidistant and generic one-use examples

If \(S\subset\mathbb C^s\) itself consists of pairwise equidistant labels of common distance \(L>0\), use \(\mathcal D=S-S\) and the single-use version of (11) (no auxiliary modes and no rotation). The formula (12) reduces to
\[
 \sum_{a\in S,\delta\in\mathcal D} d_\delta c_a
 |R(a+\kappa\delta)\rangle_B |T(a-\delta)\rangle_C .
 \tag{15}
\]
All nonzero \(\delta\) have norm \(L\). The proofs of (13)–(14) apply word for word with the real linear functional \(x\mapsto\Re\langle\delta,x\rangle\) on \(\mathbb C^s\). The equilateral identity uses only norm expansions and remains exact in any finite complex dimension. In particular two distinct coherent labels are always equidistant, whatever their separation, relative phase or nonzero coefficients. This proves the first part of Theorem 2 and includes arbitrarily small cat amplitudes: the result is a positivity theorem, not a lower bound uniform in that amplitude.

For general \(S\), use again (15) with \(\mathcal D=S-S\) and nonzero coefficients \(d_\delta\). If \(\kappa\notin\mathcal C_S\), every receiver label \(a+\kappa\delta\) is distinct as \((a,\delta)\) varies. The set \(\mathcal C_S\) is finite: if \(\delta=\delta'\) the equality in (4) forces \(a=a'\), which is excluded; if \(\delta\ne\delta'\), it specifies at most one real \(\kappa\) for that ordered choice. Each complementary probe label \(Ta\) appears at least at shift zero, hence belongs to the baseline support by the sole-entry row argument. Since \(|S|\ge2\), select \(b\in S\setminus\{a\}\). The term with active label \(b\), shift \(b-a\) yields the same complementary column \(Ta\) and a distinct sole-entry receiver row \(R(b+\kappa(b-a))\). At the probe receiver row \(Ra\) the only term is \((a,0)\). The same fixed-coefficient relation as in Section 4.2 therefore excludes \(|Ra\rangle_B\) from baseline receiver support. Lemma 2 proves the generic one-use assertion. This proof uses all shifts in \(S-S\), so the finite collision set is explicit and depends only on the coherent labels. The two-use result proves positivity even for every member of this exception set except balance.

### 5.2. Coding and energy

For the one- or two-use witness, its input belongs to the at-most-two-dimensional subspace \(\mathcal K=\operatorname{span}\{g,p\}\), after applying the signal rotation back where necessary. It is contained in the domain of the quadratic form of total signal photon number \(N_{\mathrm{blk}}\), because every coherent vector has finite moments and a finite sum preserves form membership. The form on this finite-dimensional subspace is bounded; writing \(M<\infty\) for its maximum over unit vectors gives
\[
 \langle x,N_{\mathrm{blk}} x\rangle\le M\qquad
 (x\in\mathcal K,\ \|x\|=1).
 \tag{16}
\]
The joint isometry maps the subspace into a finite-dimensional product of receiver and complementary coherent spans (all terms of both pure outputs). Its restriction is therefore exactly a finite-dimensional quantum channel with a positive coherent-information input. The standard finite-dimensional quantum coding theorem [6] yields a positive rate per active block using only tensors of this subspace; no entropy discontinuity or infinite-dimensional coding theorem is needed.

If the active block consumes \(b\in\{1,2\}\) original channel uses, allocate a fixed positive fraction \(\theta\) of the total number of original channel uses to active blocks and use vacuum on the remaining modes, with \(\theta M/b<E\) (if \(M=0\), the bound is automatic). For example choose \(\theta=\min(1/2,bE/[2(M+1)])\). Encode jointly across \(k\) active blocks according to the finite-dimensional theorem, and fill the remaining slots with vacuum to attain an overall blocklength \(n\) with \(bk/n\longrightarrow\theta\). Every encoded state's sum photon-number expectation is at most \(kM\), by (16) on each marginal subspace of its tensor product. The padding costs zero signal photons, and the receiver ignores those outputs; the memoryless channel and independent environments ensure that the rate on active blocks is unchanged. The resulting per-original-use rate tends to \(\theta/b\) times a positive active-block rate, so \(Q_E>0\). This works for every \(E>0\) and makes no claim about the leading order as \(E\) or \(\tau\) tends to zero. Positive quantum capacity also gives positive private classical capacity by transmitting confidential classical data (or by the standard quantum transmission to private communication implication).

For the additional finite-photon-support claim, project \(g,p\) onto a sufficiently large total-photon cutoff and normalize them (the vacuum needs no change in the unsqueezed case). Both pure vectors converge in norm. A two-dimensional reference purifies the binary mixture by vectors \(\sqrt{1-\epsilon}|0\rangle_R|g\rangle+\sqrt\epsilon|1\rangle_R|p\rangle\) and its cutoff counterpart. These purifications converge in trace norm, as do their reference–receiver outputs under the channel. The coherent information equals \(-S(R|B)\) where the reference has dimension two; conditional entropy is uniformly continuous in trace distance with bounds depending only on the reference dimension [7]. Thus strict positivity persists for sufficiently large finite cutoff. This avoids assuming continuity of separate infinite-dimensional output entropies. In the present finite-energy setting the latter are finite by total-number conservation and finite-mode entropy bounds, so the finite-reference identity agrees with the coherent information defined earlier. The finite-dimensional active-subspace coding argument already suffices for mean energy; the cutoff form additionally allows a fixed maximal-photon support bound on each active block if desired.

## 6. Balance, Gaussian equivalence and scope

Theorem 1 intentionally excludes \(\tau=1/2\). The previously established theorem [4] applies to every arbitrary normal pure multimode environment: at balance, positive quantum and private capacity (with a finite-photon single-use coherent-information witness, hence any positive mean input-energy budget) are equivalent to the failure of invariance of the environmental density operator under a displaced parity. In the invariant case the channel is unitarily equivalent to its complement, so both capacities vanish. For completeness, the criterion is concrete on the coherent-label family (1). Let \(\Pi=(-1)^{N}\) and \(\Pi_\gamma=D(\gamma)\Pi D(\gamma)^*\) with \(D(\gamma)\) the standard multimode displacement. Then
\[
 \Pi_\gamma|a\rangle
 =D(2\gamma)\Pi|a\rangle
 =\exp(\overline\gamma\cdot a-\gamma\cdot\overline a)\,|2\gamma-a\rangle .
 \tag{17}
\]
(The phase follows from \(D(z)|a\rangle=e^{(z\cdot\bar a-\bar z\cdot a)/2}|z+a\rangle\).) By coherent independence, \(\Pi_\gamma|\psi\rangle=\lambda|\psi\rangle\) holds exactly when the finite set is invariant under \(a\mapsto2\gamma-a\) and the coefficients satisfy the corresponding pairwise equalities
\[
 c_a e^{\bar\gamma\cdot a-\gamma\cdot\bar a}
 =\lambda c_{2\gamma-a},\qquad\lambda\in\{1,-1\}.
 \tag{18}
\]
An involution has only these two eigenvalues. If a center exists for a finite nonempty set it must be its arithmetic centroid (sum the permuted labels); thus (18) is a finite test. In particular for two labels the candidate center is their midpoint; not every coherent cat is parity invariant, and the coefficients and displacement phase matter. This balances the exact all-unbalanced result with the actual previous criterion, not an assertion that all cat environments are selfcomplementary.

For a single coherent environment \(|a\rangle\), formula (2) shows the channel is a pure-loss vacuum-environment channel up to a fixed receiver displacement. The standard vacuum pure-loss capacity threshold is \(\tau>1/2\) [8]; below or at balance the pure-loss channel is antidegradable and above balance a finite-energy positive coherent-information state exists. Energy padding gives positivity at every \(E>0\). At \(\tau=0\) the output is fixed independently of the input; at \(\tau=1\) the channel is the identity, with positive constrained capacity for \(E>0\) (e.g. use a finite-dimensional encoded subspace intermittently). These are not new results.

Let \(G\) be any fixed Gaussian unitary on the \(s\) modes, including displacement, and let the new environment be \(G|\psi\rangle\). Centered Gaussian transformations applied equally to signal and environment commute with the real identical beam-splitter transformation, because the same real symplectic matrix on each subsystem commutes with the scalar-block beam-splitter matrix. Gaussian unitaries implementing the same symplectic action differ at most by a scalar phase in this centered case; that phase has no effect on channels. If a displacement is present, the simultaneous displacements on both inputs become fixed local displacements on the outputs (amplitudes multiplied by \(T+R\) and \(T-R\)). Consequently, sending \(G\) applied to the original signal gives receiver and complementary channels unitarily related to the old output states. This is exact Gaussian-unitary equivalence, not a claim that arbitrary separately squeezed environments with unmatched unitary input transformations are the same channel on the same energy constraint.

Gaussian unitaries preserve the form domain of total photon number and have a form bound \(G^*NG\le C_G(N+I)\): in the Heisenberg representation each annihilation operator is an affine finite linear combination of annihilation and creation operators, whose norm squares summed on a vector are bounded by a constant times \(\langle N+I\rangle\). Thus the transformed finite active input subspace still has bounded mean photon number. For the actual positive budget we pad by physical vacuum, not by a state of nonzero squeeze energy. The active-block rate argument of Section 5.2 applies with the transformed energy constant. The finite-photon approximation is also valid for the transformed witnesses by the same conditional entropy argument. Centered Gaussian transformations preserve parity by conjugation (the symplectic \(-I\) commutes with every centered linear transformation, and the oscillator parity action on Weyl operators is exact); more directly a centered Gaussian unitary has quadratic generator decomposition and commutes with \(\Pi\). Displacements shift the parity center. In any event [4] directly applies to the actual transformed pure state, so its balanced zero/positive criterion is exact without any additional claim about energy equivalence.

The extension covers squeezed cat and comb states of finite coherent rank with arbitrary fixed common Gaussian preprocessing. It does not cover arbitrary non-Gaussian states that lack such a finite coherent representation. For these no capacity classification is claimed except the already credited arbitrary-normal-pure-environment result at balance.

## 7. Prior boundary

Lami–Plenio–Giovannetti–Holevo [1] prove that even arbitrarily low transmissivity admits a suitable environment giving a nonzero uniform rate; their suitable environment varies with the transmissivity. The present environment is fixed, and our rate is not uniform. Voss–Li–Wang–Jiang [2] already numerically demonstrate positive coherent information for selected finite-amplitude cat and squeezed-cat cases in Section II, and in Section III analytically analyze cat and comb input/output schemes with matched amplitudes and transmissivity, including arbitrarily small transmissivities with increasing amplitudes and asymptotic near-orthogonality. Their Appendix A represents the finite coherent spans using exact Gram matrices. These are close antecedents, not competing claims of the first cat-environment communication. The distinction here is a rigorous all-amplitude, all-relative-coefficient and all-unbalanced-\(\tau\) strict positivity guarantee for a fixed environment, with two-use control of every collision parameter and no large amplitude approximation. The ideal GKP approach of [3] and finite-Fock positivity result [5] concern other signatures; our theorem is compatible with them and does not establish their exact rates. The support-leakage entropy expansion is also a known general finite-matrix mechanism; the new step here is the shortest/longest-difference rotation and common-radius exact coherent-support construction.

## References

[1] L. Lami, M. B. Plenio, V. Giovannetti, A. S. Holevo, *Bosonic Quantum Communication across Arbitrarily High Loss Channels*, Phys. Rev. Lett. 125, 110504 (2020), arXiv:2003.08895, https://arxiv.org/abs/2003.08895 .

[2] E. Voss, B. Li, Z. Wang, L. Jiang, *Passive Environment-Assisted Quantum Communication*, arXiv:2602.21549v1 (2026), actual full text Sections II.2, III, Appendix A, https://arxiv.org/html/2602.21549v1 . Selected finite cat numerical rates and matched/amplitude-scaled analytical scenarios are credited above.

[3] *Passive Environment-Assisted Quantum Communication with GKP States*, Phys. Rev. X 15, 021003 (2025), https://doi.org/10.1103/PhysRevX.15.021003 .

[4] *Exact single-use quantum-capacity classification at balanced bosonic attenuation with arbitrary normal pure environments*, January 1, 2027, prior proof in this research program. Immutable proof https://github.com/blakestone-x/math/blob/b8c81a29afb92a2918a54e4ebfa9cb0c4fe356c3/Quantum-Information/XiongKimZhaoFei-LamiPlenioGiovannettiHolevo-He-BalancedBosonicAttenuation-ArbitraryNormalPureEnvironment-ExactSingleUseQuantumCapacityParityClassification-20270101/proof.md .

[5] *Bosonic finite-Fock pure environments: exact quantum-capacity positivity classification and two-use single-photon witness*, January 1, 2027, immutable proof https://github.com/blakestone-x/math/tree/80aa3d6fa914b7c1d6d46d159529da81cba53186/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-He-BosonicFiniteFockPureEnvironments-ExactQuantumCapacityPositivityClassification-TwoUseSinglePhoton-20270101 . Distinct finite Fock, not infinite coherent superpositions.

[6] I. Devetak, *The private classical capacity and quantum capacity of a quantum channel*, IEEE Trans. Inf. Theory 51, 44–55 (2005), and original Lloyd–Shor quantum coding theorem.

[7] R. Alicki, M. Fannes, *Continuity of quantum conditional information*, J. Phys. A 37, L55 (2004); A. Winter, *Tight uniform continuity bounds for quantum entropies: conditional entropy, relative entropy distance and energy constraints*, Commun. Math. Phys. 347, 291–313 (2016).

[8] M. M. Wolf, D. Pérez-García, G. Giedke, *Quantum capacities of bosonic channels*, Phys. Rev. Lett. 98, 130501 (2007). Quantum-limited pure-loss threshold (also [1]).

Verification receipt (private editorial): Director and independent prior reviewer cold HARD mathematical core 34,394 bytes, independently reconstructed all exact fiber, support, entropy, energy, Gaussian and balance steps. Live full WRS 14,045 and AIRR 5,340 records at 04:12 UTC January 2 screened by independent prior worker: no matching fixed-all-transmissivity finite coherent support theorem; adjacent [1–3] and our two parent results explicitly credited. Actual [2] full HTML checked, §§II.2, III and Appendix A distinguish its scope. Current directed search scoped GREEN; no priority claim on any previously published subset. Canonical own-tree broad alias check by the Director at b8c81a29 found the balanced prior only, explicitly cited in [4]. Exact algebraic coefficient-space checker (supplement) passed all 58 rational cases, including real, complex and multimode labels and rational collision parameters. These are diagnostics, not premises of the proof.

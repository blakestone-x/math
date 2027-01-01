# Adversarial subharmonic instability for asymptotically ideal spin-flip Floquet families

## Exact extension of the perfect-pulse obstruction to arbitrary exterior drives

### Abstract

The fixed-range adversarial obstruction for perfect-pulse binary Ising Floquet chains extends to every bounded family whose unperturbed one-period staggered \(Z\)-autocorrelation tends to one. More generally, the obstruction quantitatively controls the fraction of sites having near-perfect pulses. We select finite blocks containing only near-perfect sites, make the pulses exactly spin-flipping by an arbitrarily small local correction, and apply the domain-wall permutation controls of the perfect-pulse theorem there. The key point is an exact two-period factorization: arbitrary imperfect exterior rotations and interactions outside the selected blocks act only through their endpoint \(Z\)'s and the exterior spins, commuting with all selected block operations. The previous exact finite-time autocorrelation and even-time spectral-weight suppression therefore remains valid upon restriction to these blocks. In an asymptotically ideal family the selected blocks cover a density tending to one. This eliminates the requirement that every pulse be exactly perfect, but remains a restricted obstruction rather than a solution of Huang's general existential time-crystal stability conjecture.

## 1. Statement

Use the binary Ising Floquet chain of Huang [1, Eq. (7)]:
\[
 H_0(t)=\begin{cases}
 H_z=\sum_{j=1}^N h_j Z_j+\sum_{j=1}^{N-1}J_j Z_jZ_{j+1},
                                     &0\le t<1/2,\\
 H_x=\sum_{j=1}^N h^x_j X_j,&1/2\le t<1,
 \end{cases}
\]
extended periodically. The parameters are arbitrary real numbers with \(|h_j|,|J_j|,|h_j^x|\le B\), for a fixed bound \(B>0\). Let \(U_0\) and \(U\) denote the unperturbed and perturbed period unitaries.

Define \(C_z(t)\), \(C_\infty(t)\) and \(\mathcal W_\pi\) for \(U\) as in the perfect-pulse companion [2, Eqs. (3)–(4)]: \(C_z(t)\) is the spatially averaged staggered \(Z\) autocorrelation from a product basis state, \(C_\infty(t)\) is its unstaggered infinite-temperature counterpart, and \(\mathcal W_\pi\) is the nonnegative Cesàro subharmonic coefficient. Explicitly,
\[
 C_z(t)=\frac{(-1)^t}{N}\sum_j z_j
                  \langle z|U^{-t}Z_j U^t|z\rangle,\quad
 C_\infty(t)=\frac1{N2^N}\sum_j\operatorname{Tr}
                             (U^{-t}Z_jU^tZ_j),\quad
 \mathcal W_\pi=\lim_{T\to\infty}\frac1T
                   \sum_{t=0}^{T-1}(-1)^t C_\infty(t).
 \tag{1}
\]
The limit exists for every finite chain.

For a fixed strength \(\varepsilon>0\), let
\[
 \mathcal B_\varepsilon(N)=
 \{j:\operatorname{dist}(h^x_j,\pi+2\pi\mathbb Z)>\varepsilon/4\},
 \qquad b_\varepsilon(N)=|\mathcal B_\varepsilon(N)|.
 \tag{2}
\]
These are called bad sites for the chosen correction budget; no assumption is made about their spatial distribution.

### Theorem 1 (quantitative near-perfect coverage)

For each fixed \(B>0,\varepsilon>0,0<\delta<1\), there exist positive integers \(R,k_0,K,N_0\) and a constant \(c>0\), depending only on these quantities, with the following property. Partition the chain into disjoint contiguous blocks of \(R+1\) sites, leaving fewer than \(R+1\) sites at the end. Select every full block with no bad site (2), and let \(u_N\) denote the fraction of sites not belonging to a selected block. Then
\[
 u_N\le \min\left(1,\frac{(R+1)b_\varepsilon(N)+R}{N}\right).
 \tag{3}
\]
For every \(N\ge N_0\), there is an extensive period-one perturbation
\[
 V(t)=\sum_{j=1}^N V_j(t),\qquad
 \operatorname{supp}V_j(t)\subseteq [j-2,j+2]\cap[1,N],
 \quad \|V_j(t)\|\le\varepsilon ,
 \tag{4}
\]
independent of the choice of initial state, such that
\[
 \mathcal W_\pi\le\delta+u_N,\qquad
 \left|\frac1K\sum_{k=0}^{K-1}C_\infty(2k)\right|
                                       \le\delta+u_N.
 \tag{5}
\]
For uniformly random \(Z\)-basis product states,
\[
 \begin{split}
 \mathbb P\{|C_z(2k_0)|>\delta+u_N\}&\le 2e^{-cN},\\
 \mathbb P\left\{\left|\frac1K\sum_{k=0}^{K-1}C_z(2k)\right|
               >\delta+u_N\right\}&\le 2e^{-cN}.
 \end{split}
 \tag{6}
\]
The times \(2k_0,K\) are finite and uniform over the whole bounded disorder family, the number and positions of selected blocks, and \(N\). The fixed radius in (4) is independent of \(\varepsilon,\delta,R\).

The conclusions are trivial if \(\delta+u_N\ge1\); their content is that near-perfect sites in arbitrarily located large blocks can be suppressed despite arbitrary exterior Floquet dynamics.

### Corollary 2 (all asymptotically ideal families)

Suppose the unperturbed one-period staggered autocorrelation tends to one, i.e.
\[
 \lim_{N\to\infty}\frac1N\sum_{j=1}^N[-\cos h^x_j]=1 .
 \tag{7}
\]
Then for every \(\varepsilon,\delta>0\) and all sufficiently large \(N\), there is a period-one perturbation satisfying (4), with spatially averaged staggered autocorrelation arbitrarily small in absolute value at a finite size-independent time with probability tending exponentially to one over uniformly random \(Z\)-basis product states, and with arbitrarily small even-time average and subharmonic spectral weight. In particular, no such asymptotically ideal bounded family has a uniform positive lower bound on its \(\pi\)-frequency coefficient under all arbitrarily small fixed-range period-one adversarial perturbations.

Hypothesis (7) is intrinsic to the unperturbed one-period diagnostic: a product basis state acquires only a phase in the first half, and a local rotation by \(h_j^x\) in the second half, so its site autocorrelation is \(\cos h_j^x\). Its staggered spatial average is exactly the expression in (7), independently of the initial product configuration and diagonal fields. The same follows from the infinite-temperature trace.

Neither statement excludes a general imperfect-pulse family whose first-period staggered autocorrelation stays strictly below one, nor establishes delocalization or heating.

## 2. Imported exact block construction

We use the previously proved finite-block construction in [2, §§2–4, Lemma 2 and Theorem 1], with a fraction of the available strength budget reserved for the pulse correction. We recall precisely the inputs, including the properties required for decoupling from the exterior.

Round selected blocks' internal Ising couplings to a finite grid with error at most \(\varepsilon/16\), leaving every other bond unchanged. There are at most \(q=q(B,\varepsilon)\) grid colors. In each selected block of \(R+1\) sites label internal bond variables \(s_i=z_{i-1}z_i\) for \(1\le i\le R\), and let \(F\) cyclically rotate the positions of each color in their order of occurrence. This is a permutation of the spin-basis vectors obtained by keeping the first endpoint fixed and reconstructing spins from permuted bond variables. It preserves the last endpoint too, commutes the rounded Ising energy inside the block and the global spin flip on it, and preserves both endpoint \(Z\)'s.

Let \(L_*=\operatorname{lcm}(1,\ldots,R)\), and let \(A\) be the spectral logarithm of \(F\) with eigenvalues \(2\pi a/L_*,\ 0\le a<L_*\), so \(F=e^{-iA}\). Then \(A\) commutes with the same operators, is Hermitian with norm at most \(2\pi\), and preserves both endpoint \(Z\)'s. With \(Q_+=(I+Z_{\rm left})/2\) put \(G=Q_+A\). All these operations are on the block alone and preserve both endpoint signs. The controlled pulse \(e^{-iG/k_0}\) is implemented, up to scalar phase, by arbitrarily small single-site and nearest-neighbor two-site Pauli controls in a time budget of \(1/2\), using the exact small-control neighborhood of [2, Lemma 2]. In particular take a local control amplitude at most \(\varepsilon/16\), and a sufficiently large common integer \(k_0\) depending only on \(R,\varepsilon\). Each block can do this concurrently in the interaction frame. The common \(k_0\) is independent of the disorder because \(\|G\|\le2\pi\) and the finite-chain control neighborhood is uniform over all targets sufficiently close to the identity. Use the same \(K=k_0L_*\) as in the companion.

For completeness, the block identities in [2, Eqs. (13)–(16) and (29)] give the following two facts. For a uniformly random basis input on the block, the mean spatial \(Z\) autocorrelation of the permutation \(F\) at one application is in \([0,\eta]\), and its mean averaged over all powers \(F^\ell,\ 0\le\ell<L_*\), is in \([0,\eta]\), where \(\eta\) can be made less than \(\delta/4\) by taking sufficiently large fixed \(R\). These follow by choosing a threshold \(M\) for a large color with \(1/M<\delta/16\), and then taking \((qM+1)/(R+1)<\delta/16\). A split color of size at least \(M\) preserves a proper prefix only for powers divisible by that size; all other prefixes number at most \(qM+1\). Thus the second mean is below \(\delta/8\), and the first is no larger than \((q+1)/(R+1)\). The operator identity
\[
 \frac1K\sum_{k=0}^{K-1} e^{ikA/k_0}Z_j e^{-ikA/k_0}
   =\frac1{L_*}\sum_{\ell=0}^{L_*-1}F^{-\ell}Z_jF^\ell
 \tag{8}
\]
holds exactly for each block site, by the spectral decomposition of \(A\). The block sequence on the left is \(K\)-periodic in integer \(k\).

These inputs are already proved in [2]. The new issue is that arbitrary exterior rotations occur on unselected sites, which must not enter the selected block autocorrelation dynamics.

## 3. Perturbation and exact exterior factorization

On each selected site round \(h_j^x\) to a nearest odd multiple of \(\pi\), with correction at most \(\varepsilon/4\) by (2). On unselected sites leave its \(x\) field unchanged. Up to a scalar phase, the resulting second-half unitary is
\[
 Q=P_S R_O,\qquad
 P_S=\prod_{j\in S}X_j,\qquad
 R_O=\prod_{j\notin S} e^{-ih_j^x X_j/2},
 \tag{9}
\]
where \(S\) is the union of the selected sites and \(O\) its complement. \(P_S\) and \(R_O\) have disjoint supports and commute, and \(Q^2=R_O^2\) acts only on \(O\).

For the first half, use the rounded internal \(J\)'s and a longitudinal increment \(\varepsilon/16\) on every site, as in [2]. Let \(H_z'\) be this adjusted diagonal Hamiltonian and \(D=e^{-iH_z'/2}\). Let \(E\) be the product of the selected blocks' synthesized controlled pulses \(e^{-iG/k_0}\). Implement them in the interaction frame of \(H_z'\) by adding
\[
 (H_z'-H_z)+e^{-itH_z'}H_{\rm ctl}(t)e^{itH_z'}
\]
to the original first half, where each block's controls have amplitude at most \(\varepsilon/16\) and run concurrently on disjoint blocks. The resulting first-half unitary is \(DE\) up to scalar. The support proof from [2] applies unchanged: the commuting diagonal frame spreads the support of a one-site or adjacent-pair control by at most one site on each side, even if that extra site is unselected. Grouping by original leftmost site gives radius two and per-site norm at most \(3\varepsilon/16\) on this half.

On the second half the pulse corrections at selected sites have magnitude at most \(\varepsilon/4\). One may add harmless cancelling first-quarter and second-quarter local \(X_j\) shifts of magnitude \(\varepsilon/16\) on every site in this half, as in [2]; these commute with the \(X\) drive and leave (9) unchanged. Thus the perturbation is a sum of \(N\) local bounded terms at every time, of radius two, and per-term norm at most \(\varepsilon\). Extend it periodically. All control schedules and rounding are chosen from the chain, not from the initial state.

Up to a scalar, the one-period unitary is now \(U=QDE\). Split the diagonal factor
\[
 D=D_{\rm in}D_{\rm out}
\]
where \(D_{\rm in}\) is generated by all on-site \(Z\) fields on selected sites and the rounded bonds internal to selected blocks; \(D_{\rm out}\) is generated by every remaining diagonal term. Thus \(D_{\rm out}\) acts only on unselected sites and selected endpoint \(Z\)'s, and commutes with all selected block generators and their endpoint projectors.

Write
\[
 D_{\rm in}'=Q^{-1}D_{\rm in}Q=P_S D_{\rm in}P_S,\quad
 D_{\rm out}'=Q^{-1}D_{\rm out}Q,\quad
 E'=Q^{-1}EQ=P_SEP_S .
\]
Although \(D_{\rm out}'\) need not be diagonal on the exterior (the rotations \(R_O\) may be arbitrary), it still acts only on exterior sites and selected endpoint \(Z\)'s: conjugating an endpoint by its exact flip sends \(Z\) to \(-Z\), while arbitrary exterior rotations never enlarge their support into a selected interior. In particular \(D_{\rm out}'\), like \(D_{\rm out}\), commutes with every internal diagonal factor, block generator, endpoint projector and internal observable \(Z_j\). The operator \(Q^2=R_O^2\) acts only on exterior sites and also has each of these commutations. These facts do not require \(D_{\rm out}',D_{\rm out},Q^2\) to commute with one another.

Expanding \(U^2=Q^2(Q^{-1}DEQ)DE\) and moving the exterior factors past the internal ones gives the exact factorization
\[
 U^2=
 \underbrace{Q^2D_{\rm out}'D_{\rm out}}_{W_{\rm out}}\,
 \underbrace{D_{\rm in}'E'D_{\rm in}E}_{U_{\rm in}} .
 \tag{10}
\]
The factors \(W_{\rm out}\) and \(U_{\rm in}\) commute, since the former acts through exterior sites and selected endpoints only, and the latter preserves every such endpoint. Inside the selected blocks \(D_{\rm in}'D_{\rm in}=W_{\rm in}\) is the diagonal rounded Ising evolution with cancelling longitudinal fields; it commutes with each \(A\), endpoint projector and the internal diagonal factors. Thus
\[
 U_{\rm in}= W_{\rm in}(D_{\rm in}^{-1}E'D_{\rm in})E .
 \tag{11}
\]
The same block-sector argument as in [2] now applies exactly: when the selected endpoint values are fixed, on each block precisely one of \(E\) and \(E'\) acts nontrivially, so the last two factors in (11) commute there. At even times the block evolution on a basis input, up to diagonal phases, is either \(e^{-ikA/k_0}\) or its conjugate by its internal diagonal factor, according to the left endpoint sign. The factor \(W_{\rm out}^k\) cancels from the Heisenberg evolution of every \(Z_j\) in a selected block, since it commutes with that observable (including endpoint sites) and with the internal evolution. The factor \(W_{\rm in}^k\) cancels for the same reason.

Consequently, for every selected block and site \(j\), and for every initial product basis state \(|z\rangle\) on the entire chain, the exact local identity is
\[
 z_j\langle z|U^{-2k}Z_jU^{2k}|z\rangle
    =z_j\langle z_{\rm block}|
        e^{ikA/k_0}Z_j e^{-ikA/k_0}|z_{\rm block}\rangle .
 \tag{12}
\]
If the block's factor involves the internal diagonal conjugation, it cancels from this basis-state expectation and from the diagonal observable, just as in [2]. Importantly the arbitrary exterior gates, exterior on-site fields and interactions between the exterior and selected endpoints have all been included in (10), and there is no approximation or perturbative gap assumption in (12).

## 4. Counting and autocorrelation bounds

Every unselected full block contains at least one bad site, so at most \(b_\varepsilon(N)\) full blocks are unselected. Their sites and the leftover sites account for at most \((R+1)b_\varepsilon(N)+R\), proving (3).

For each selected block, the exact identity (12) at time \(2k_0\) implements \(F\) on the block basis (up to diagonal phases), so its spatial mean autocorrelation expectation over uniform random basis input is in \([0,\eta]\), \(\eta<\delta/4\), by §2. Its even-time average over the \(K\) values also has mean in \([0,\eta]\), by (8) and (12). The normalized trace of the even-time quantity on selected sites is exactly \(K\)-periodic. Unselected sites need no estimate beyond the deterministic bound \(|z_j\langle Z_j(2k)\rangle|\le1\), and the analogous normalized-trace bound. Thus their total possible contribution to the spatial average, at any time or after averaging, has absolute value at most \(u_N\).

As in [2], each selected block contribution (before division by \(N\)) is a real random variable bounded in \([-(R+1),R+1]\), depending only on the random basis input within that block, by (12). Such variables are independent across disjoint blocks. For either the single time or the finite even-time mean, the expected selected normalized sum lies in \([0,\eta]\). Hoeffding gives a uniform bound \(2e^{-cN}\) for its absolute value exceeding \(\delta\): the sum of squared range lengths is at most \(4N(R+1)\) and the distance from its mean to either failure threshold is at least \(3\delta N/4\). If no selected block exists this failure event is empty. Add the deterministic remainder \(u_N\) to get (6). The infinite-temperature finite even-time average bound follows directly from the mean at selected sites and the unselected bound.

For the actual spectral coefficient, at each selected site the exact even-time trace (12) is \(K\)-periodic; its mean over that period equals its infinite-time Cesàro mean. In a finite Floquet eigenbasis the spectral weights of the autocorrelation of any \(Z_j\) are nonnegative (the squared matrix entries divided by \(2^N\)). Therefore its \(\pi\)-frequency coefficient is no greater than its even-time mean, which counts the quasienergy differences 0 and \(\pi\). This is the same elementary spectral inequality as [2, Eq. (31)], valid site by site even when exterior quasienergies are arbitrary. The selected sites' averaged \(\pi\) weight is consequently at most \(\eta\); the unselected site's \(\pi\) weight is at most its total spectral mass 1. This proves (5). All the constants defining the block, grid, control and times depend only on the fixed parameters. \(\square\)

For Corollary 2, one may assume \(0<\varepsilon<1\). At every bad site (2),
\[
 1+\cos h^x_j\ge 1-\cos(\varepsilon/4)>0
\]
since distance to the odd multiples of \(\pi\) lies in \([0,\pi]\) and \(\cos h^x_j=-\cos(\operatorname{dist}(h^x_j,\pi+2\pi\mathbb Z))\). Assumption (7) means \(N^{-1}\sum_j(1+\cos h^x_j)\to0\), hence \(b_\varepsilon(N)/N\to0\) for every fixed \(\varepsilon>0\). With \(R\) fixed after \(\varepsilon,\delta\), (3) gives \(u_N\to0\). Apply Theorem 1 with its tolerance chosen half the desired final error and then take \(N\) sufficiently large. This proves all stated suppressions. \(\square\)

## 5. Scope and attribution

[1] Y. Huang, *Long-time properties of generic Floquet systems are approximately periodic with the driving period*, New J. Phys. 26, 072001 (2024), DOI 10.1088/1367-2630/ad5eb1, arXiv:2309.05641v2, actual Eq. (7), Definition 7 and §5 Conjecture 2. https://arxiv.org/pdf/2309.05641v2 . The full existential stability conjecture concerns general parameters, not only asymptotically ideal pulses.

[2] B. Stone, *Fixed-range adversarial instability at every perfect-pulse Ising Floquet point* (2027), especially §§2–4 (color-preserving cyclic domain-wall permutations and small local control neighborhood), §§5–7 (two-period identity, finite Fourier average, spectral weights and random basis concentration). This is the exact parent theorem, not re-proved as a new result here.

The new content is the exact extension to selected near-perfect blocks with arbitrary exterior rotations, and the quantitative implication for every bounded family whose unperturbed first-period staggered autocorrelation tends to one. This includes families whose bad-pulse sites are placed arbitrarily, not merely finitely many defects. It is not a general stability no-go theorem for all imperfect drives: if a family has a positive density of sites staying a fixed distance from perfect flips at every size, the selected coverage may be too small. The argument does not address weaker diagnostics of time-crystalline order, heating, or robustness against generic rather than adversarial period-dependent perturbations. No physical implementation efficiency or bound polynomial in \(1/\varepsilon\) is claimed.

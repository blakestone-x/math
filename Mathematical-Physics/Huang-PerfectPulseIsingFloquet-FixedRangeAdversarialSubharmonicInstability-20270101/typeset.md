# Fixed-range adversarial instability at every perfect-pulse Ising Floquet point

## A uniform finite-time and subharmonic spectral-weight obstruction for Huang's binary chain

### Abstract

We consider the exact spin-flip subclass of the bounded binary Ising Floquet chains in Huang's 2023–2024 Conjecture 2. We prove that no point in this subclass can have a uniform positive lower bound on its staggered \(Z\)-autocorrelation spectral weight under arbitrary sufficiently small period-one extensive perturbations of fixed spatial range. For every perturbation strength \(\varepsilon>0\) and requested residual order \(\delta>0\), we construct a period-one perturbation with a constant number of terms per site, support radius two independent of \(\varepsilon,\delta,N\), and norm at most \(\varepsilon\) per term. For all sufficiently long chains, at a time depending on \(\varepsilon,\delta\) and the fixed parameter bound but not on the system size or particular disorder, the spatially averaged staggered autocorrelation of a random \(Z\)-basis product state is at most \(\delta\) in absolute value with probability tending exponentially to one. A finite even-time averaging window and the infinite-time subharmonic spectral weight are also at most \(\delta\). The mechanism is to round nearby bond energies inside finite blocks, implement cyclic permutations of equal-energy domain-wall variables through arbitrarily weak fixed-range controls, and exploit the exact binary-pulse cancellation of longitudinal fields. This is a restricted adversarial obstruction at perfect-pulse points, including arbitrary bounded disorder there. It is not a refutation of Huang's existential conjecture for general imperfect-pulse parameters, and does not establish delocalization, heating, or an instability under generic static perturbations.

## 1. Model, exact quantifiers, and source

Let \(N\ge2\) and use Pauli matrices \(X_j,Z_j\) at sites \(j=1,\ldots,N\). Huang's model [1, Eq. (7)] is the period-one Hamiltonian
\[
 H_0(t)=
 \begin{cases}
 \sum_{j=1}^N h_j Z_j+\sum_{j=1}^{N-1}J_jZ_jZ_{j+1},
                                  &0\le t<1/2,\\
 \sum_{j=1}^N h_j^x X_j,          &1/2\le t<1,
 \end{cases}
 \tag{1}
\]
extended periodically. We assume a fixed bound \(B>0\) on \(|h_j|,|J_j|\), and impose the perfect-pulse condition
\[
 e^{-i h_j^x X_j/2}\ \text{is a scalar phase times }X_j
     \quad(1\le j\le N).
 \tag{2}
\]
Thus \(h_j^x\) is an odd multiple of \(\pi\), and the second half-period unitary, up to an irrelevant scalar, is \(P=\prod_j X_j\). The case \(B=20\) is in the source's parameter cube. We do not restrict the disorder realization beyond boundedness.

The primary historical source is Yichen Huang [1, *Long-time properties of generic Floquet systems are approximately periodic with the driving period*, New J. Phys. 26, 072001 (2024), arXiv:2309.05641v2]. Its actual Definition 7 describes an extensive perturbation as a sum of \(N\) terms, a constant number of terms near each site in a fixed-radius neighborhood and each of sufficiently small norm. It says explicitly after Eq. (23) that \(H_{\rm per}(t)\) is extensive at every time and asks in Conjecture 2 whether there exists a parameter point in the bounded cube with discrete time-crystal behavior stable up to time exponential in \(N\) under extensive period-one perturbations. It does not specify a quantitative order parameter in the conjecture. His actual Corollary 2 and Table 1 already establish generic instability at the strictly infinite time scale under arbitrarily small perturbations at finite \(N\). An infinite-time spectral-only obstruction would therefore not be new. The distinct claim here is an exact engineered fixed-radius perturbation with a bounded-size-independent suppression time and an exact finite-window even-time average controlling the spectral weight. The standard staggered \(Z\)-autocorrelation reading is natural at exact flip points, where every \(Z\)-basis product state is exactly flipped once per period, but is not the only definition of time-crystalline order. Our theorem is therefore stated for explicit diagnostics and the exact subclass (2), not as a resolution of the full existential conjecture.

For \(z=(z_1,\ldots,z_N)\in\{+1,-1\}^N\), also write \(|z\rangle\) for the corresponding \(Z\)-basis state. Let \(U\) be the perturbed one-period unitary. Define the finite-state staggered autocorrelation and the infinite-temperature unstaggered autocorrelation,
\[
 C_z(t)=\frac{(-1)^t}{N}\sum_{j=1}^N
               z_j\langle z|U^{-t}Z_jU^t|z\rangle ,
 \qquad
 C_\infty(t)=\frac1{N2^N}\sum_{j=1}^N
                   \operatorname{Tr}(U^{-t}Z_jU^tZ_j),
 \tag{3}
\]
for integer \(t\ge0\). At every perfect-pulse unperturbed point, \(C_z(t)=1\) identically, \(C_\infty(t)=(-1)^t\). Also define the limiting subharmonic spectral coefficient
\[
 \mathcal W_\pi=\lim_{T\to\infty}
        \frac1T\sum_{t=0}^{T-1}(-1)^t C_\infty(t).
 \tag{4}
\]
In finite dimension this limit always exists and is nonnegative: in a Floquet eigenbasis it is the total normalized weight of matrix entries of \(Z_j\) connecting quasienergies differing by \(\pi\) modulo \(2\pi\). The unperturbed value in (2) is 1.

### Theorem 1 (fixed-range adversarial obstruction)

For every \(B>0\), \(\varepsilon>0\), and \(0<\delta<1\), there are positive integers \(N_0,k_0,K\) and constants \(c>0\), depending only on \(B,\varepsilon,\delta\), such that for every \(N\ge N_0\) and every bounded chain (1) satisfying (2), there exists a piecewise bounded period-one perturbation
\[
 V(t)=\sum_{j=1}^N V_j(t),\qquad
 \operatorname{supp}V_j(t)\subseteq[j-2,j+2]\cap\{1,\ldots,N\},
 \quad\|V_j(t)\|\le\varepsilon,
 \tag{5}
\]
with the following properties for the perturbed one-period evolution \(U\):

(i) For a uniformly random \(Z\)-basis product state \(z\), independently of the construction of the perturbation,
\[
 \mathbb P\{|C_z(2k_0)|>\delta\}\le 2e^{-cN}.
 \tag{6}
\]
The finite time \(2k_0\) is the same upper bound for all disorder realizations and all \(N\ge N_0\).

(ii) The even-time infinite-temperature autocorrelation satisfies
\[
 0\le\frac1K\sum_{k=0}^{K-1} C_\infty(2k)\le\delta .
 \tag{7}
\]
In fact \(C_\infty(2k)\) is exactly \(K\)-periodic in \(k\), so this average is its infinite-time even Cesàro mean.

(iii) Consequently \(0\le\mathcal W_\pi\le\delta\). In particular, no point of the perfect-pulse subclass, nor a family of such points depending on \(N\), has a uniform positive lower bound on the subharmonic coefficient (4) against all small perturbations in the fixed-range class (5).

(iv) The random-state even-time averaged autocorrelation also satisfies
\[
 \mathbb P\left\{\left|\frac1K\sum_{k=0}^{K-1} C_z(2k)\right|
                    >\delta\right\}\le 2e^{-cN},
 \tag{8}
\]
after choosing the constants with the stated margin below \(\delta\).

The spatial radius in (5) is independent of all parameters, including \(\varepsilon\). The control synthesis may require extremely many pulses, and \(k_0,K\) may be extremely large as functions of the accuracy and strength. They are nevertheless finite constants uniform in \(N\); no physically practical control speed or hardware claim is made. The perturbation is adversarial, depends on the chosen bounded couplings, and is periodic but not required to be time independent. This gives a strict obstruction to strong uniform order stability, not a proof that a generic disordered system loses all time-crystalline properties.

## 2. Rounding and domain-wall permutations

Fix \(\varepsilon,\delta,B\). Reduce the working strength if necessary so \(0<\varepsilon\le1\). Choose a grid of spacing at most \(\varepsilon/8\) on \([-B,B]\), rounding each internal bond \(J_j\) to one grid value \(J'_j\) differing by at most \(\varepsilon/8\). Let \(q\) be the number of possible grid values; \(q\le q(B,\varepsilon)<\infty\), independent of disorder and chain size. The grid colors are the exact rounded values. Choose a positive integer \(M\) and a block bond length \(R\) such that
\[
 1/M<\delta/16,\qquad
 \frac{qM+1}{R+1}<\delta/16 .
 \tag{9}
\]
For example take \(M>\!16/\delta\) and then \(R+1>\!16(qM+1)/\delta\). Partition the chain into disjoint contiguous blocks of \(R+1\) sites, leaving at most \(R\) sites uncovered. Round only the \(R\) internal bonds of each full block. All inter-block and leftover couplings may remain unchanged.

Temporarily label the sites of one full block \(0,\ldots,R\). For its \(Z\)-basis configuration define bond (domain-wall) variables
\[
 s_i=z_{i-1}z_i\in\{+1,-1\},\quad 1\le i\le R .
\]
The map from the spin configuration to \(z_0,s_1,\ldots,s_R\) is a bijection. In particular these bond variables are independent uniform Rademacher variables for a uniformly random product basis input. A permutation \(\pi\) of the internal bonds which preserves each color defines a permutation \(F\) of the block's basis states by keeping \(z_0\) fixed and replacing the bond vector by
\[
 s_i'=s_{\pi(i)}, \qquad
 z_k'=z_0\prod_{i\le k}s_i',\quad 1\le k\le R .
 \tag{10}
\]
This preserves \(z_R\), because \(\prod_i s_i'=\prod_i s_i\). It commutes with simultaneous spin flip on the block, since that changes \(z_0\) but leaves the bond variables unchanged. Finally it commutes with the block rounded Ising energy \(\sum_i J'_i Z_{i-1}Z_i\), since it only permutes bonds having the same energy coefficient.

Choose \(\pi\) to rotate cyclically, in their order of occurrence, the positions of each color. A color with one bond is fixed. Its order (and hence the order of the unitary permutation \(F\)) divides
\[
 L_*=\operatorname{lcm}(1,2,\ldots,R).
 \tag{11}
\]
This is a fixed positive integer independent of the chain and its disorder. Let \(\Pi_a\), \(0\le a<L_*\), be the spectral projectors of \(F\) for eigenvalues \(e^{-2\pi i a/L_*}\) (some zero), and put
\[
 A=\sum_{a=0}^{L_*-1}(2\pi a/L_*)\,\Pi_a .
 \tag{12}
\]
Then \(A\) is Hermitian, \(\|A\|\le2\pi\), and \(e^{-iA}=F\). As a spectral function of \(F\), it commutes with every operator commuting with \(F\). In particular \(A\) preserves both endpoint \(Z\)'s, commutes with the full rounded Ising energy including bonds outside the block, and commutes with global \(P\). The last assertions follow from (10): any inter-block bond touches only endpoint spins, whose \(Z\)'s are preserved.

The global permutations and generators for different blocks act on disjoint site blocks and commute.

### 2.1. Exact correlation identities for the permutation

For a site \(k\) of a full block, let \(I_k=\{1,\ldots,k\}\), including the empty and full sets at endpoints. After applying \(F^\ell\),
\[
 z_k\,(F^\ell z)_k=
               \prod_{i\in I_k\triangle\pi^\ell(I_k)}s_i.
 \tag{13}
\]
Using the independent unbiased bonds,
\[
 2^{-(R+1)}\sum_{z\text{ on block}} z_k(F^\ell z)_k
       ={\bf1}\{\pi^\ell(I_k)=I_k\}.
 \tag{14}
\]
The statement does not depend on the direction convention for the cyclic permutation in (10), since the same invariance test results. Equivalently (14) is the normalized trace of \(F^{-\ell}Z_kF^\ell Z_k\). It is nonnegative.

A prefix \(I_k\) splits a color if it contains some but not all of its positions. If a split color has \(m\) positions, its intersection with the prefix is a nonempty proper consecutive initial segment in the ordered color cycle. The only cyclic rotation preserving such a subset is the identity: in a proper nonempty consecutive arc of a cycle, the boundary where an absent site is followed by a present site is unique; preservation forces this boundary point to be fixed. Therefore if \(I_k\) splits such a color,
\[
 {\bf1}\{\pi^\ell(I_k)=I_k\}
                   \le{\bf1}\{m\mid \ell\}.
 \tag{15}
\]
In particular, when \(\ell=1\), any split color makes (14) equal zero. There are at most \(q+1\) prefixes splitting no color: between two consecutive proper such cuts, at least one color must lie entirely in the intervening positive-length segment, and different segments have disjoint sets of colors. Equivalently these cuts partition the ordered sequence into nonempty chunks each containing a disjoint nonempty set of colors.

For the average over powers \(0\le\ell<L_*\), call a color large if it occurs at least \(M\) times. Delete the positions of small colors, of which there are at most \(q(M-1)\). In the remaining (possibly empty) sequence, the number of cuts splitting no large color is at most \(q+1\) by the preceding argument. Each original prefix determines a cut in this compressed sequence; the surplus number of original prefixes mapping to these cuts is at most the number of deleted positions. Hence at most \(qM+1\) of the \(R+1\) original prefixes split no large color. Every other prefix has a split color of count \(m\ge M\), and \(m\mid L_*\), so (15) bounds its average over the \(L_*\) powers by \(1/m\le1/M\). We obtain the exact uniform block estimates
\[
 \begin{split}
  \frac1{R+1}\sum_{k=0}^R
       2^{-(R+1)}\sum_z z_k(Fz)_k
       &\le\frac{q+1}{R+1},\\
  \frac1{(R+1)L_*}\sum_{k=0}^R\sum_{\ell=0}^{L_*-1}
       2^{-(R+1)}\sum_z z_k(F^\ell z)_k
       &\le\frac{qM+1}{R+1}+\frac1M
        <\delta/8 .
 \end{split}
 \tag{16}
\]
These are deterministic identities and bounds on the finite combinatorial permutation. They also apply in normalized traces restricted to a fixed left endpoint sign, because the independent internal bonds remain uniform and (13) does not involve that sign. The same holds after summing over both endpoint signs rather than conditioning on a particular right sign. No independence of endpoints under an imposed final boundary condition is used.

## 3. Exact small-amplitude fixed-range synthesis

Here we ensure that a block permutation is implemented through a Hamiltonian perturbation of fixed spatial range, rather than putting the whole finite block operator directly into \(V_j(t)\).

### Lemma 2 (small local control neighborhood)

For a finite chain of \(R+1\) qubits, fix any positive amplitude bound \(\alpha\) and time budget \(\tau\). Using piecewise constant controls consisting of one single-site Pauli Hamiltonian or one tensor product of two Pauli matrices on neighboring sites at a time, with either sign and magnitude at most \(\alpha\), one can implement every special unitary in some neighborhood of the identity within time \(\tau\). The neighborhood depends only on \(R,\alpha,\tau\), not on a target in that neighborhood.

**Proof.** Denote by \(X_\gamma\) the finitely many anti-Hermitian matrices \(-i\) times the stated Pauli controls, of norm one. They generate the real Lie algebra \(\mathfrak{su}(2^{R+1})\) by nearest-neighbor controllability. For completeness this follows inductively: local controls generate \(\mathfrak{su}(2)\) at a site. If the first \(m\) sites generate their full special-unitary Lie algebra, the next site has its own \(\mathfrak{su}(2)\) and an adjacent nonzero product control \(iX_m X_{m+1}\) coupling them. The real span of iterated adjoints of the nonzero traceless Hermitian block factor \(X_m\) under \(\mathfrak{su}(2^m)\) is the whole traceless Hermitian space, because the corresponding anti-Hermitian span is a nonzero ideal in the simple algebra \(\mathfrak{su}(2^m)\). Commuting with the next site's \(\mathfrak{su}(2)\) then supplies every product of a traceless block Hermitian matrix and a traceless Hermitian matrix on the new site (with factor \(i\)). Together with the two separate algebras these span all traceless anti-Hermitian matrices on the extended chain, proving the induction.

We give an explicit finite-dimensional inverse-function argument for the small-time point, so no assertion of a large-angle gate at arbitrarily small amplitude is needed. Write \(D_s=2^{2(R+1)}-1\) for the Lie-algebra dimension. For any \(\eta>0\), let \(\mathcal V_\eta\) be the real span of the matrices \(\operatorname{Ad}_gX_\gamma=gX_\gamma g^{-1}\), where \(g\) ranges over finite products of \(e^{tX_\zeta}\) of total absolute pulse length \(\sum|t|<\eta\). This span is closed because the algebra is finite dimensional. It contains every iterated Lie bracket of the controls: take mixed derivatives at zero of \(\operatorname{Ad}_{e^{t_1X_{\gamma_1}}\cdots e^{t_rX_{\gamma_r}}}X_\gamma\), using finite differences whose arguments all satisfy the length condition for sufficiently small \(t_i\). The derivative is the corresponding iterated adjoint and lies in the closed span. The Lie algebra generated by the controls is thus contained in \(\mathcal V_\eta\), so \(\mathcal V_\eta\) is the full algebra.

Choose \(\eta=\alpha\tau/(8D_s)\), and choose \(D_s\) matrices \(\operatorname{Ad}_{g_i}X_{\gamma_i}\) forming a real basis, each \(g_i\) realized by a word of length less than \(\eta\). The smooth map
\[
 (u_1,\ldots,u_{D_s})\longmapsto
                  \prod_{i=1}^{D_s}g_i e^{u_iX_{\gamma_i}}g_i^{-1}
 \tag{17}
\]
sends zero to the identity and has differential there taking the standard coordinate basis to this Lie-algebra basis. The real inverse function theorem on the special unitary group yields a neighborhood of the identity represented by sufficiently small \(u\). Restrict the neighborhood so \(\sum_i |u_i|<\alpha\tau/2\). The total absolute control length in (17) is then less than \(2D_s\eta+\alpha\tau/2<\alpha\tau\). Each elementary exponential \(e^{tX_\gamma}\) is realized at speed \(\alpha\) in time \(|t|/\alpha\), with the appropriate sign. Hence the word fits within \(\tau\); idle time supplies the exact duration if desired. This proves the lemma. \(\square\)

This argument is the usual bracket-generation small-control mechanism (the driftless form of Chow–Rashevskii controllability), with the elementary inverse function proof included for the exact bounded-time application. It does not give an efficient bound on the number of pulses or on the reachable neighborhood.

For each full block set \(Q_+=(I+Z_0)/2\), the projector onto its left endpoint sign \(+1\), and let
\[
 G=Q_+ A .
 \tag{18}
\]
It is Hermitian because \(A\) preserves the endpoint, and \(\|G\|\le2\pi\). Its traceless part \(G_0=G-(\operatorname{Tr}G)/2^{R+1}\, I\) has norm at most \(4\pi\). Apply Lemma 2 with \(\alpha=\varepsilon/8,\ \tau=1/2\). There exists an integer \(k_0\ge1\), depending only on \(R,\varepsilon\), so that all \(\exp(-iG_0/k_0)\) for such \(G\) lie in the reachable neighborhood. This is uniform because \(\|\exp(-iG_0/k_0)-I\|\le4\pi/k_0\). Therefore for each block one can choose a control word, of duration at most \(1/2\), implementing exactly
\[
 \exp(-iG/k_0)
 \tag{19}
\]
up to scalar phase, with the stated local amplitude. The individual control schedules can differ from block to block, but act on disjoint site blocks, so all run concurrently in the interaction frame. At each time each block uses at most one active elementary local control.

## 4. Implementing the perturbation in the original Floquet system

On the first half-period, replace the original diagonal Hamiltonian by
\[
 H_z'=\sum_{j=1}^N(h_j+\varepsilon/8)Z_j
                      +\sum_{j=1}^{N-1}J'_j Z_jZ_{j+1},
 \qquad D=e^{-iH_z'/2},
 \tag{20}
\]
where only internal bonds were rounded. The small longitudinal increment is not needed for the permutation mechanism (longitudinal fields cancel under a perfect flip); it simply supplies an explicit local perturbation at all sites.

Let \(H_{\rm ctl}(t)\) be the sum of the concurrent local block control Hamiltonians of Lemma 2, in the interaction frame. Set the actual first-half perturbation to
\[
 V(t)=(H_z'-H_z)+e^{-itH_z'}H_{\rm ctl}(t)e^{itH_z'}
             \qquad (0\le t<1/2).
 \tag{21}
\]
This is a legitimate explicitly period-dependent Hamiltonian with the exact first-half evolution \(D E\) up to scalar phase, where
\[
 E=\prod_{\text{full blocks}}\exp(-iG/k_0).
 \tag{22}
\]
Indeed writing the first-half time evolution in the interaction frame of \(H_z'\) converts the second term of (21) into \(H_{\rm ctl}(t)\), so the controls synthesize (22) exactly. Their scalar phase discrepancy from using \(G_0\) is global and dynamically irrelevant.

Locality is preserved with a fixed radius. All terms of \(H_z'\) are commuting single-site \(Z\) and nearest-neighbor \(ZZ\) terms. In conjugating a Pauli control supported at one site or one adjacent pair, every term of \(H_z'\) not meeting that original support commutes with the control and with all the other terms of \(H_z'\), so its conjugation cancels out. The surviving terms extend the support by at most one site on each side. For a control centered at its leftmost site \(j\), the evolved support is therefore within \([j-1,j+2]\), contained in the radius-two neighborhood in (5). Its operator norm is unchanged.

Group the rounded-bond perturbation, the longitudinal increment and evolved control terms by their leftmost site before conjugation. There is at most one active control for a given center, since there is at most one per full block and the blocks are disjoint. Each site's group has norm at most \(3\varepsilon/8\) (one rounded bond, one longitudinal increment and one active control, each at most \(\varepsilon/8\)); its radius is at most two. A site at the end of the chain is handled by intersecting with the available chain. Thus (5) holds on the first half-period, even with a margin.

On the second half-period leave the evolution unchanged. If one wants an explicit perturbation term present at every site also in this half-period, add \((\varepsilon/8) X_j\) on \(1/2\le t<3/4\) and \(-(\varepsilon/8) X_j\) on \(3/4\le t<1\), for every site. These commute with the original second-half terms and cancel exactly in the integrated pulse, without altering the unitary or the norm/range bound. Take this latter choice. Extend the perturbation (21) and these second-half terms with period one, resetting the interaction-picture time to zero at each period. Hence it is extensive in precisely the time-dependent sense of [1]: a sum of \(N\) local term functions at every time with a constant support radius and uniform small norm for every \(N\). Piecewise defined time functions are allowed just as in the unperturbed binary drive. There is no unbounded perturbation radius hidden in the finite block size \(R\): all synthesis is via elementary local controls, and their conjugation increases radius only by the fixed amount established above.

The resulting period unitary up to scalar phase is
\[
 U=P D E.
 \tag{23}
\]

## 5. Exact two-period dynamics

Let \(D'=PDP\), \(E'=PEP\), and
\[
 W=D'D
   =\exp\!\left(-i\sum_{j=1}^{N-1}J'_j Z_jZ_{j+1}\right).
 \tag{24}
\]
Thus longitudinal fields cancel exactly in two periods. Since \(P\) commutes with every block spectral generator \(A\), it sends \(G=Q_+A\) to \(Q_-A\), where \(Q_-=(I-Z_0)/2\). The unitary \(W\) commutes with all \(A\)'s and their endpoint projectors, by their construction from color-preserving domain-wall permutations. All constituents of \(D,D'\) are diagonal in the product basis.

Consider the subspaces specified by the \(Z\) values of all full-block endpoints and of the leftover sites. These subspaces are invariant under \(U^2\). Indeed \(D,D'\) preserve them, and \(E,E'\) preserve endpoints and the leftover sites. On each such subspace, both \(D\) and \(D'\) factor, up to scalar phase, into operators on the separate block interiors: all inter-block bonds connect fixed endpoint spins. For each block, precisely one of \(E\) or \(E'\) acts there by \(\exp(-iA/k_0)\); the other is identity. Therefore \(D^{-1}E'D\) and \(E\) commute on each sector, because they act nontrivially on complementary sets of independent block interiors. Also \(W\) commutes with each of them since it commutes with \(D\) and the spectral generators and projectors. It follows exactly that for integers \(k\ge0\),
\[
 U^{2k}=
 W^k\,(D^{-1}(E')^kD)\,E^k
 \tag{25}
\]
on the sector, up to a scalar phase inherited from (23). This identity follows first for \(k=1\) by expanding \(U^2=D'E'DE\), and then by multiplying commuting factors on the sector. All sectors are covered.

In particular, for a product basis state \(|z\rangle\), and any integer \(\ell\ge0\), at \(k=k_0\ell\) each active block factor in (25) is \(\exp(-i\ell A)=F^\ell\), with or without diagonal conjugation. Every other factor is diagonal. Thus
\[
 U^{2k_0\ell}|z\rangle
      =e^{i\vartheta(z,\ell)}
              \left|\left(\prod_{\text{blocks}}F^\ell\right)z\right\rangle .
 \tag{26}
\]
The phase is irrelevant for \(Z\)-autocorrelation. This holds for all initial basis states, not merely the favorable control endpoint signs.

For arbitrary integer \(k\), the autocorrelation at a site inside a block is likewise generated by \(\exp(-ikA/k_0)\) on that block, up to diagonal conjugation. To see this, in the sector restrict (25) to the block: if the left endpoint sign is \(+\), its factor is \(\exp(-ikA/k_0)\); if the sign is \(-\), its factor is the same conjugated by the block's factor of \(D\). The diagonal \(W^k\) commutes with \(Z_j\) and drops out of the Heisenberg observable. Any diagonal conjugation by \(D\) also drops out of an expectation in a product basis state, and out of the corresponding normalized trace, since it commutes with \(Z_j\) and the sector projectors. Thus, for all \(z\),
\[
 z_j\langle z|U^{-2k}Z_jU^{2k}|z\rangle
  =z_j\langle z_{\rm block}|
        e^{ikA/k_0} Z_j e^{-ikA/k_0}
                           |z_{\rm block}\rangle .
 \tag{27}
\]
For endpoints this equals 1 because \(A\) preserves their \(Z\)'s; for leftover sites it also equals 1. In (27) the two possible endpoint signs yield exactly the same block expression with their actual basis state. There is no asserted commutation of the non-diagonal target with the uncancelled longitudinal part of \(D\); diagonal conjugation is kept explicitly to obtain this identity.

## 6. Time-averaged spectral suppression

Set
\[
 K=k_0 L_* .
 \tag{28}
\]
For a fixed block and site, use (12) to expand
\[
 e^{ikA/k_0} Z_j e^{-ikA/k_0}
 =\sum_{a,b=0}^{L_*-1}
        e^{2\pi i k(a-b)/(k_0L_*)}\Pi_a Z_j\Pi_b.
\]
Averaging \(k=0,\ldots,K-1\) kills every term \(a\ne b\) by the exact finite geometric sum. Averaging instead \(F^{-\ell}Z_jF^\ell\) over \(0\le\ell<L_*\) kills exactly the same terms, since the eigenvalues of \(F=e^{-iA}\) are \(e^{-2\pi i a/L_*}\). Hence the operator identity
\[
 \frac1K\sum_{k=0}^{K-1}e^{ikA/k_0}Z_j e^{-ikA/k_0}
  =\frac1{L_*}\sum_{\ell=0}^{L_*-1}F^{-\ell}Z_jF^\ell
 \tag{29}
\]
holds without asymptotic or approximation. The left-hand block observable sequence is exactly \(K\)-periodic. Formula (27) then establishes the same property for the even-time \(Z\)-basis autocorrelation and, by averaging over the basis, for its infinite-temperature counterpart.

Average (27) with respect to uniform product basis states, then over \(k=0,\ldots,K-1\), and use (29), (14), and (16). Every full block contributes nonnegative mean at most \(\delta/8\) per site. Leftover sites contribute 1; increase \(N_0\) so they occupy at most a fraction \(\delta/8\). The full mean in (7) lies in \([0,\delta/4]\), which is stronger than claimed. The finite time window length \(K\) depends only on the parameters in the theorem, not on the disorder or \(N\).

For a direct spectral interpretation, choose an orthonormal Floquet eigenbasis \(U|u\rangle=e^{i\theta_u}|u\rangle\). Expanding (3),
\[
 C_\infty(t)=\sum_{u,v} w_{uv}e^{it(\theta_v-\theta_u)},\qquad
 w_{uv}=\frac1{N2^N}\sum_{j=1}^N|\langle u|Z_j|v\rangle|^2\ge0,
 \quad \sum_{u,v}w_{uv}=1 .
 \tag{30}
\]
Its even-time Cesàro mean selects exactly the terms with \(\theta_v-\theta_u\equiv0\) or \(\pi\pmod{2\pi}\). The staggered coefficient (4) selects only \(\theta_v-\theta_u\equiv\pi\pmod{2\pi}\). Nonnegative weights give
\[
 0\le\mathcal W_\pi\le
      \lim_{M'\to\infty}\frac1{M'}\sum_{k=0}^{M'-1}C_\infty(2k)
      =\frac1K\sum_{k=0}^{K-1} C_\infty(2k)\le\delta/4 .
 \tag{31}
\]
The equality uses the exact periodicity of the even-time correlation already proved from (27)–(29), not an interchange of the size and time limits. This establishes (7) and (iii). The estimate concerns the actual Floquet spectral weight, not merely a loose pointwise perturbation bound.

## 7. Random product-state finite-time suppression

By (26) at \(\ell=1\) and the first identity of (16), the mean of \(C_z(2k_0)\) for uniformly random \(z\) is between zero and \(\delta/4\) with the same leftover margin. For each full block its contribution to the numerator \(NC_z(2k_0)\) is a random variable \(X_j\in[-(R+1),R+1]\) depending only on that block's initial spins, and all such block variables are independent because full blocks are disjoint and the input distribution is product. The leftover contribution is deterministic. This follows either from (26) or directly from the product formula (13).

For the even-time averaged random-state statistic, the contribution of each full block to the numerator \(N K^{-1}\sum_k C_z(2k)\) is likewise a real variable \(Y_j\in[-(R+1),R+1]\) depending only on its initial block spins, by (27). The variables across full blocks are independent. Its expectation is the trace average (7), in \([0,\delta/4]\).

Apply the elementary Hoeffding inequality for independent bounded summands to each statistic. If \(m_b\le N/(R+1)\) full blocks are present, the sum of squared lengths of the individual ranges is at most \(4m_b(R+1)^2\le4N(R+1)\). Deviations from the mean of size at least \((3\delta/4)N\) therefore have probability at most
\[
 2\exp\left(-\frac{2(3\delta N/4)^2}
                         {4N(R+1)}\right)
     \le 2\exp(-c_{\delta,R}N).
\]
Since each mean lies between zero and \(\delta/4\), the event that either normalized statistic has absolute value greater than \(\delta\) requires such a deviation (with the same or a larger bound on the negative side). This proves (6) and (8), completing Theorem 1. The perturbation was constructed entirely from the original couplings, the fixed grid and block controls, without using the random initial state. \(\square\)

## 8. Interpretation and limitations

The obstruction is not a statement that any generic near-integrable perturbation melts a time crystal. The perturbation is deliberately adversarial and can depend on the entire bounded coupling profile, with a finite but possibly astronomically long control synthesis and equally long, though size-independent, observation time.

There are two separate quantitative failures:

* The strong requirement that a staggered product-state autocorrelation stays close to its initial value throughout a time window diverging with \(N\) is false at every perfect-pulse point. Our constructed perturbation drives it close to zero at the fixed time \(2k_0\), with probability approaching one even for random product basis states.
* The exact infinite-temperature quasienergy-\(\pi\) spectral weight can be made arbitrarily small under arbitrarily weak fixed-range period-one perturbations at those points. Hence a stability definition requiring a uniform positive lower bound on that diagnostic across all such perturbations is also impossible there. The theorem permits an extremely small but positive weight and does not assert a zero weight for any individual perturbation.

This uses the order of quantifiers \(\forall\varepsilon>0,\ \forall\delta>0,\ \exists\) a family of perturbations of strength at most \(\varepsilon\) and fixed radius two with the stated properties; \(k_0,K,N_0\) may depend on both \(\varepsilon,\delta\). It does not assert instability on a polynomially bounded time scale in \(1/\varepsilon\). Most importantly, it does not rule out the existence of an imperfect-pulse point satisfying Huang's Conjecture 2 under some suitable order-parameter definition. Nor does it rule out a time-crystalline phase stable against generic, random, simple-drive, or time-independent perturbations. The precise obstruction concerns the fixed perfect-pulse subclass and the broad adversarial time-dependent local perturbation class actually allowed by Definition 7.

The construction also does not establish many-body delocalization: the permutation is explicitly within finite blocks of length fixed in \(N\), and the exact full Floquet dynamics retains sector structure. In particular it should not be interpreted as a no-go theorem for all MBL. Its point is that exact spin-flip order at these integrable points does not by itself ensure the requested uniform robustness when the time-periodic local control class is unrestricted beyond range and norm.

## 9. Sources and priority scope

[1] Y. Huang, *Long-time properties of generic Floquet systems are approximately periodic with the driving period*, New J. Phys. 26, 072001 (2024), DOI 10.1088/1367-2630/ad5eb1, arXiv:2309.05641v2, https://arxiv.org/pdf/2309.05641v2 . Actual Eq. (7), Definition 7, and §5 Conjecture 2. Huang proves generic finite-size infinite-time periodicity (actual Corollary 2 and Table 1 already mark strictly infinite-time instability under infinitesimal perturbations); its conjecture asks for a possibly exponentially growing intermediate-time stability window. No universal explicit staggered-autocorrelation threshold is specified in the conjecture. We do not claim to disprove its full generality.

[2] V. Khemani, A. Lazarides, R. Moessner and S. L. Sondhi, *Phase Structure of Driven Quantum Systems*, Phys. Rev. Lett. 116, 250401 (2016), arXiv:1508.03344. D. V. Else, B. Bauer and C. Nayak, *Floquet Time Crystals*, Phys. Rev. Lett. 117, 090402 (2016), arXiv:1603.08001. N. Y. Yao, A. C. Potter, I.-D. Potirniche and A. Vishwanath, *Discrete Time Crystals: Rigidity, Criticality, and Realizations*, Phys. Rev. Lett. 118, 030401 (2017), arXiv:1608.02589. These are the fundamental ideal-pulse and rigid-subharmonic antecedents; the ordinary perfect-spin-flip construction and quasienergy pairing are classical.

[3] The elementary Lie-bracket framework for driftless finite-dimensional controllability is the classical Chow–Rashevskii mechanism. Lemma 2 provides a direct compact finite-dimensional inverse-function proof of the local control fact needed for the exact weak periodic perturbation; no novelty claim is made for quantum gate universality or that generic control theorem.

[4] Classical domain-wall variables in the Ising spin glass and their use for Floquet order are standard (see [2], and the discussion in *Topologically ordered time crystals*, Nat. Commun. (2024), DOI 10.1038/s41467-024-54086-4). The novel use here is a deliberately energy-degenerate color permutation of those variables, implemented through arbitrarily weak fixed-range controls with the exact conditional one-pulse-per-two-period mechanism, not the change of spin variables itself.

Available targeted historical/current searches for adversarial instability, resonant perfect-pulse blocks and Huang's Conjecture 2 returned the standard qualitative disorder/resonance discussions, other models, and the source conjecture, not an identical uniform fixed-radius small-amplitude construction with the vanishing subharmonic weight bound. Raw WRS/AIRR exact-source and topic searches and own-repository source-ID checks found no matching theorem; the own Machado–Toom engineered classical Floquet–Langevin work is a distinct model and mechanism. This is scoped priority, not an exhaustive priority guarantee.

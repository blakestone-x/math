# Exact grouped determinant-profile exclusion with classical flags, and strict multiblock finite-size asymptotics

January 2, 2027. Mathematical manuscript.

## Abstract

For quantum states sharing an orthogonal classical flag decomposition, we identify an exact collective state-exclusion exponent for arbitrary groups of determinant profiles, under a joint covering condition on the conditional matrices within each group. The groups may have different per-flag determinants, and states within a group need not share their conditional matrices or commute. The exponent is the multivariate classical Chernoff expression of the subprobability vectors formed by dimension times conditional determinant root. A matching uniform polynomial converse follows from taking near-rectangular Schur sectors independently in every flag block. In the strict common-profile case we prove a complete finite-size expansion: if \(z\) is the sum of these subprobabilities and \(d_b\) are the block dimensions, the optimal error is \(z^n n^{-\sum_b(d_b^2-1)/2}\) times an all-order series in \(1/n\). Its leading coefficient is an exponentially convergent series of exact finite-dimensional multi-block exclusion SDPs, with residue effects governed precisely by the coset modulo \(\gcd_b d_b\). A Fourier calculation for multinomial counts controls the residues and their weighted moments, allowing all algebraic corrections. We explicitly credit Eriksson's December 23 2026 exact no-flag determinant-covering theorem, including its tetrahedral threshold and leading residue prefactor, as well as He’s distinct December 3 2026 common-flag two-group spectral reduction. Our new scope is the grouped joint-flag determinant reduction and its multiblock strict prefactor/all-order law, not the already established no-flag exponent or leading term.

## 1. Setting, precise prior distinction and theorems

For \(m\) fixed full-rank density matrices \(\rho_i\) on a finite-dimensional Hilbert space, with uniform prior, define
\[
       \epsilon_n=\min_{\substack{M_i\geq0\\\sum_i M_i=I}}
                    \frac1m\sum_{i=1}^m\operatorname{Tr}(M_i\rho_i^{\otimes n}).
 \tag{1}
\]
Here an outcome \(i\) means that label \(i\) is excluded, and an error is excluding the true label. The unrestricted exact exponent question is QIQCOP [Z], and is not solved here.

Assume the states have a common orthogonal block decomposition, called the classical flag:
\[
   \mathcal H=\bigoplus_{b=1}^B\mathbb C^{d_b},\qquad
   \rho_i=\bigoplus_{b=1}^B \rho_{ib},\quad
   \rho_{ib}>0,\quad \sum_b\operatorname{Tr}\rho_{ib}=1 .
 \tag{2}
\]
The conditional block matrices \(\rho_{ib}\) are subnormalized; using them rather than their normalized states keeps every flag probability in the calculation. Dimensions \(d_b\geq1\), flag count \(B\), and label count \(m\) are fixed.

Partition the labels into finitely many nonempty groups \(g\in\mathcal G\). Assume their determinant roots are constant within each group and block:
\[
        c_{gb}=(\det\rho_{ib})^{1/d_b}>0
                         \quad(i\in g),\qquad
        a_{gb}=d_b c_{gb},\qquad R_{ib}=\rho_{ib}/c_{gb}\quad(i\in g).
 \tag{3}
\]
Then \(R_{ib}\) is positive definite of determinant one. The vectors \(a_g\) are positive subprobabilities because \(d_b c_{gb}\leq\operatorname{Tr}\rho_{ib}\) by the arithmetic-geometric mean inequality.

Given a unitary flag \(U_b\in U(d_b)\), let \([k]\) mean the first \(k\)-by-\(k\) principal compression of \(U_b^*R_{ib}U_b\). Assume the **joint determinant covering condition** for each group \(g\):
\[
 \begin{gathered}
 \text{For every }(U_b)_b\text{ and every set of weights }\mu_{bk}\geq0,\
                          1\leq k<d_b,\ \text{there exists }i\in g
       \text{ such that}\\
  \sum_b\sum_{k<d_b}\mu_{bk}
                      \log\det((U_b^*R_{ib}U_b)_{[k]})\leq0 .
 \end{gathered}
 \tag{C}
\]
Blocks of dimension one contribute no weights or terms. The label may depend on the entire tuple of block flags and weights, not separately on the blocks.

**Theorem 1 (grouped flagged determinant reduction).** Under (2), (3), (C), the optimal collective exponent is a genuine limit and
\[
 \boxed{\quad
       \lim_{n\to\infty}-\frac1n\log\epsilon_n
          =-\log \min_{s\in\Delta_{\mathcal G}}
                         \sum_{b=1}^B\prod_{g\in\mathcal G}a_{gb}^{s_g}
       \quad}
 \tag{4}
\]
where \(\Delta_{\mathcal G}\) is the finite probability simplex. In fact the \(n\)-copy optimal error is bounded above and below, up to a fixed polynomial factor, by \(m^{-1}\) times the likelihood-minimum expression for the subprobability profiles \(a_g\). The theorem permits arbitrary distinct determinant profiles, arbitrary numbers of flags and groups, and noncommuting conditional matrices within groups.

For the stronger finite-size statement assume a **single common profile group**, so \(c_{ib}=c_b\) is independent of the label and \(R_{ib}=\rho_{ib}/c_b\). Assume the strict version of (C):
for some fixed \(\kappa>0\), all flags and nonnegative weights admit a label \(i\) for which
\[
       \sum_{b,k}\mu_{bk}\log\det((U_b^*R_{ib}U_b)_{[k]})
                                \leq-\kappa\sum_{b,k}\mu_{bk}.
 \tag{SC}
\]
Set
\[
 \begin{split}
 &a_b=d_b c_b,\qquad z=\sum_b a_b>0,\qquad p_b=a_b/z>0,\qquad
       g_0=\gcd(d_1,\ldots,d_B),\\
 &\gamma_b=(d_b^2-1)/2,\qquad
 C_b=(2\pi)^{-(d_b-1)/2}\,d_b^{d_b^2/2},\qquad
       \Gamma=\sum_b\gamma_b .
 \end{split}
 \tag{5}
\]
Thus \(z\leq1\) and \(p=(p_b)\) is a probability vector.

For each block choose a residual partition
\(\nu^{(b)}=(\nu_{b1}\geq\cdots\geq\nu_{b,d_b}=0)\), write
\(s_b=|\nu^{(b)}|\), and denote the tuple by \(\boldsymbol\nu\).
Let \(Q_{\nu^{(b)}}\) be the corresponding irreducible polynomial \(GL(d_b)\)-representation space, set
\[
 \begin{split}
 \Delta_b(\boldsymbol\nu)
     &=\prod_{1\leq j<k\leq d_b}(\nu_{bj}-\nu_{bk}+k-j),\\
 Q_{\boldsymbol\nu}&=\bigotimes_b Q_{\nu^{(b)}},\\
 e_{\boldsymbol\nu}
    &=\min_{\substack{B_i\geq0\\\sum_iB_i=I_{Q_{\boldsymbol\nu}}}}
          \sum_i\operatorname{Tr}\!
                 \left(B_i\bigotimes_b\pi_{\nu^{(b)}}(R_{ib})\right).
 \end{split}
 \tag{6}
\]
A dimension-one block has only the zero residual partition, representation \(\mathbb C\), and \(\Delta_b=1\) by empty-product convention. The SDP value \(e_{\boldsymbol\nu}>0\) is unnormalized (no factor \(1/m\)).

**Theorem 2 (strict multiblock leading prefactor).** Under the single-profile (SC), for every residue \(r\in\{0,\ldots,g_0-1\}\),
\[
 \boxed{\quad
 \lim_{\substack{n\to\infty\\ n\equiv r\ (\mathrm{mod}\ g_0)}}
        n^\Gamma z^{-n}\epsilon_n
   =K_{r,0}:=\frac{g_0}{m\prod_b d_b}
         \left(\prod_b C_b p_b^{-\gamma_b}\right)
       \sum_{\substack{\boldsymbol\nu\\
                       \sum_b s_b\equiv r\ (\mathrm{mod}\ g_0)}}
                     e_{\boldsymbol\nu}\prod_b\Delta_b(\boldsymbol\nu) .
 \quad}
 \tag{7}
\]
Each series has strictly positive finite sum and exponentially bounded tails in the maximum residual row. In particular if the block dimensions have gcd one, the leading prefactor has no residue oscillation, even though the individual block Schur sectors have their own congruences. When \(B=1\), formula (7) is exactly Eriksson's known leading coefficient, and no originality for that special case is claimed.

**Theorem 3 (all algebraic corrections for strict common profiles).** For every fixed integer \(J\geq0\) there are explicit absolutely exponentially convergent SDP series \(K_{r,j}\), \(0\leq j\leq J\), such that
\[
           \epsilon_n=z^n n^{-\Gamma}
             \left[\sum_{j=0}^J K_{n\bmod g_0,j}n^{-j}
                                      +O(n^{-J-1})\right].
 \tag{8}
\]
We supply a computable formula in §6, based on finite-dimensional hook-length Stirling polynomials and the moments of one multinomial increment. The leading coefficient is (7). For \(B=1\) this extends Eriksson's leading \(1+o(1)\) asymptotic by algebraic correction terms; for \(B>1\) it is an expansion of the new multiblock prefactor. We do not claim convergence of the full formal infinite series.

**Exact antecedent check.** Lluis Eriksson's *Sharp asymptotics for quantum state exclusion* [E23], actual AIRR ARR-2026-4H0TSM77WG9G1V6Q-v1, December 23, 2026, Theorems 1–2, pp. 1–6, Eqs. (2), (4), (8)–(11), proves the **same** determinant covering and strict leading residue prefactor for a single unflagged \(d\)-dimensional density ensemble. It includes exactly the tetrahedral radius \(3/5\), strict leading constants below it, arbitrary-spectrum finite orbit constructions, and stronger classical-memory adaptive block separation. Its proof also notes that inactive labels' large scaled matrix costs can eventually be transferred to an active label without increasing error. These facts are not new results of this manuscript. The only unflagged extension here is a uniform algebraic correction expansion of that leading series. The actual [E23] paper has no common classical-block profiles or joint group reduction; its remaining sections concern adaptive batches. Meanwhile He [H23], WRS-P002940, Dec. 3, 2026, gives a distinct exact common-flag theorem for two groups whose conditional density matrices agree *within each group* on each flag, with a classical auxiliary spectral alphabet and examples strictly between pairwise and log-Euclidean Chernoff bounds. Theorem 1 instead allows varying noncommuting conditional matrices within each group under (C), arbitrary group count, and a determinant-profile rate. The general flag problem remains open outside the specified sufficient conditions. The known Keyl coherent POVM and principal-minor identity [K] are used throughout, not asserted original.

## 2. Schur sectors and exact joint block optimization

We recall the standard fixed-row Schur identities in notation adapted to blocks. For \(N\) copies of a \(d\)-dimensional space,
\[
  (\mathbb C^d)^{\otimes N}
       =\bigoplus_{\lambda\vdash N,\ \ell(\lambda)\leq d}
                           Q_\lambda\otimes S_\lambda,\qquad
  A^{\otimes N}=\bigoplus_\lambda\pi_\lambda(A)\otimes I .
 \tag{9}
\]
For a positive \(A\), the latter equality holds by the polynomial representation of \(GL(d)\), extending the unitary tensor action. The dimensions are
\[
 \Delta_\lambda=\prod_{j<k}(\lambda_j-\lambda_k+k-j),\qquad
        D_\lambda=\frac{\Delta_\lambda}{\prod_{j<k}(k-j)},\qquad
        f_\lambda=\frac{N!\Delta_\lambda}{\prod_{j=1}^d(\lambda_j+d-j)!}.
 \tag{10}
\]
These are the ordinary Weyl and hook-length formulas. Removing full determinant columns, \(\lambda=\nu+k(1,\ldots,1)\), \(\nu_d=0\), gives the representation
\[
                     \pi_\lambda(A)=\det(A)^k\pi_\nu(A)
 \tag{11}
\]
up to the common unitary identification of the representation spaces. This is immediate from the highest weight and the one-dimensional determinant character. The polynomial \(\pi_\nu\) has total degree \(|\nu|\).

For a normalized highest-weight vector \(v_\lambda\), the existing Keyl coherent POVM and matrix element identity are
\[
 \begin{split}
 &D_\lambda\int |\pi_\lambda(U)v_\lambda\rangle
                       \langle \pi_\lambda(U)v_\lambda|\,dU=I,\\
 &\langle v_\lambda,\pi_\lambda(A)v_\lambda\rangle
        =(\det A)^{\lambda_d}
             \prod_{k<d}\det(A_{[k]})^{\lambda_k-\lambda_{k+1}} .
 \end{split}
 \tag{12}
\]
Here \(dU\) is normalized Haar, with the identity by Schur's lemma and trace. The generalized-power equality follows from the standard highest-weight exterior-tensor construction: the highest vector is a tensor product of the unit wedges \(e_1\wedge\cdots\wedge e_k\) with the indicated multiplicities, including the determinant factor; the expectation on each wedge gives the corresponding principal determinant. These are also explicit in [K] and [E23].

Each ordered sequence of \(n\) classical flags in (2) is an orthogonal sector. Write its counts \(N_b\). Rearranging the tensor slots inside that sector gives the family \(\bigotimes_b\rho_{ib}^{\otimes N_b}\). We may additionally decompose each block's tensor powers by (9). These reductions are **exact for the collective optimum**, not a measurement assumption: all states are block diagonal under these orthogonal decompositions, so compressing any POVM to them preserves its error, and arbitrary independent POVMs on the summands can be reassembled into one valid global POVM. In a Schur summand the permutation factors are identities; taking their normalized partial traces in the compressed effects preserves positivity/completeness and removes them from the cost with multiplicity \(\prod_b f_{\lambda^{(b)}}\). This proves exact sector optimizations can be done on \(Q_{\boldsymbol\lambda}=\bigotimes_b Q_{\lambda^{(b)}}\).

In each block write
\[
      \lambda^{(b)}=\nu^{(b)}+k_b(1,\ldots,1),\quad
      \nu_{b,d_b}=0,\qquad N_b=d_b k_b+s_b .
\]
The determinant factor and homogeneity (11) give for a label \(i\in g\)
\[
 \bigotimes_b\pi_{\lambda^{(b)}}(\rho_{ib})
       =\left(\prod_b c_{gb}^{N_b}\right)
                    \bigotimes_b\pi_{\nu^{(b)}}(R_{ib}).
 \tag{13}
\]
This formula includes \(N_b=0\) with the trivial representation.

## 3. Proof of the grouped flagged exponent

First obtain the upper bound on error for a fixed ordered flag sequence. Choose a group \(g\) minimizing \(\prod_b c_{gb}^{N_b}\). Within every Schur summand, perform the product of the normalized coherent POVMs (12), retaining the tuple of flags \(U_b\) as the measurement outcome. The joint weights in (C) are \(\mu_{bk}=\lambda_k^{(b)}-\lambda_{k+1}^{(b)}\). For each outcome choose an \(i\in g\) whose centered log-minor sum is nonpositive, or equivalently a minimizing \(i\) (ties by the first label). This choice is measurable by continuity of the positive compressions. By (12)–(13), that label's expectation in the product coherent vector is at most \(\prod_b c_{gb}^{N_b}\). Integrating these decision effects and summing the representation/multiplicity dimensions gives an ordinary finite exclusion POVM within the flag sequence of cost at most
\[
         \frac1m\prod_b d_b^{N_b}\min_{g\in\mathcal G}
                         \prod_b c_{gb}^{N_b}
           =\frac1m \min_g\prod_b a_{gb}^{N_b} .
 \tag{14}
\]
We used the exact identity \(\sum_{\lambda^{(b)}}f_{\lambda^{(b)}}D_{\lambda^{(b)}}=d_b^{N_b}\) in each block. Neither the group nor any conditional state is required to be the same on different flag sequences.

For the converse, choose only the near-rectangular partition in each block: write \(N_b=d_b k_b+t_b\), \(0\leq t_b<d_b\), and take rows \(k_b+1\) for the first \(t_b\), \(k_b\) for the remaining rows. Its representation is determinant power times the \(t_b\)-th exterior power. Let \(\lambda_*=\min_{i,b}\lambda_{\min}(\rho_{ib})>0\), which is at most one since the matrices are subnormalized. For a label \(i\in g\), the smallest eigenvalue on this tuple's representation space is at least
\[
    \prod_b(\det\rho_{ib})^{k_b}
                         \lambda_{\min}(\rho_{ib})^{t_b}
         \geq \lambda_*^{\sum_b(d_b-1)}
                           \prod_b c_{gb}^{N_b}.
 \tag{15}
\]
Indeed \(c_{gb}\leq1\) for subnormalized positive matrices, so \(c_{gb}^{N_b-t_b}\geq c_{gb}^{N_b}\), and each \(t_b<d_b\). For the zero-copy block this bound remains true. The near-rectangular multiplicity from (10) is at least \(d_b^{N_b}\) up to fixed polynomial factors in \(N_b+1\): its balanced-row multinomial is maximal among the at most \((N_b+1)^{d_b}\) multinomial type counts summing to \(d_b^{N_b}\), and (10) changes that multinomial by at worst another fixed polynomial factor, since the Vandermonde numerator is at least one and the extra factorials have bounded shifts. For \(d_b=1\) or \(N_b=0\) the factor is exactly one.

Any POVM restricted to this particular tuple of rectangular sectors has total effect identity. By (15), lower bounding every cost by the smallest of these positive scalars over groups, then summing the traces of effects, gives a lower bound for that part of the error. All other summands are nonnegative. Thus, uniformly in the arbitrary flag counts, every POVM's contribution from the flag sequence is at least
\[
             \frac{C(n+1)^{-D}}m
                              \min_g\prod_b a_{gb}^{N_b},
 \tag{16}
\]
where \(C>0,D<\infty\) depend only on the fixed ensemble and dimensions. We used \(N_b\leq n\) and a fixed number of blocks.

Now sum (14) and (16) over all ordered flag sequences, preserving multiplicity. Set
\[
            L_n=\sum_{(b_1,\ldots,b_n)}
                         \min_g\prod_{\ell=1}^n a_{g b_\ell}.
\]
Then \(C(n+1)^{-D}L_n/m\leq\epsilon_n\leq L_n/m\). This is the exact polynomial sandwich stated in Theorem 1.

For completeness, the exponent of \(L_n\) is the classical multivariate Chernoff expression even when the positive profiles are subprobabilities. For a type \(q\) on the flags, its multiplicity is \(e^{nH(q)}\) up to fixed polynomial factors by the multinomial formula, and its minimum likelihood is \(\exp(n\min_g\sum_b q_b\log a_{gb})\). The number of types is polynomial in \(n\). All \(a_{gb}>0\), so continuity and density of types give
\[
 \lim_n -\frac1n\log L_n
        =\min_{q\in\Delta_B}\max_g
                     \sum_b q_b\log(q_b/a_{gb}).
\]
Apply the finite-dimensional convex minimax theorem to \(q\) and group weights \(s\in\Delta_\mathcal G\) (continuous convex in \(q\), linear in \(s\)). For a fixed \(s\) the minimizing \(q\) is proportional to the positive numbers \(\prod_g a_{gb}^{s_g}\), by the entropy variational identity. Thus the value is
\(-\log\min_s\sum_b\prod_g a_{gb}^{s_g}\), proving (4). This step is simply the classical exclusion formula [MNW] applied without summing the subprobability deficits into an extra artificial event.

### 3.1. Noncommuting examples at arbitrary conditional spectra

Condition (C) is satisfied by broad genuinely noncommuting ensembles. Given any positive flag probabilities \(p_{gb}\) with \(\sum_b p_{gb}=1\) and full-rank conditional density spectra \(\sigma_{gb}\), fix sufficiently fine finite samples of their unitary orbits in each block. Within group \(g\) include every Cartesian product of these blockwise choices \(p_{gb}U_{ib}\sigma_{gb}U_{ib}^*\). Their per-block determinants are fixed. To see the strict covering when all nontrivial block spectra are nonuniform, divide each conditional by its determinant root, so its increasing eigenvalues have product one and every proper initial product is strictly less than one (their increasing logarithms sum to zero and are not all equal). For any flag align the smallest eigenvalues with its first coordinates; this makes every proper compressed determinant strictly less than one with uniform margin over flag space. By uniform continuity and compactness a finite orbit sample still realizes such a simultaneous margin for every flag, independently in each block. A Cartesian product of these choices then gives (SC) within a group, with the minimum one-block margin; uniform or dimension-one blocks can still satisfy (C), but in a nontrivial uniform block strictness for its own nonzero weights is impossible.

This construction permits any number of groups, different flag probabilities and different conditional spectra across groups, and typically noncommuting conditional states within them. It is distinct from requiring a single identical conditional density within a group on each flag.

A second sufficient joint covering mechanism near the identity is useful when the orbit products can be linked. Suppose a group has determinant-one factors \(R_{ib}=e^{\theta H_{ib}}\) with each \(H_{ib}\) traceless Hermitian, and zero is an interior point of the convex hull of the tuples \((H_{ib})_b\) in the direct sum of traceless Hermitian spaces of the nontrivial blocks. For small positive \(\theta\), the joint condition is strict. Indeed for any rank-\(k\) projection \(P\),
\(\log\det(Pe^{\theta H}P|_{P\mathcal H})=\theta\operatorname{Tr}(PH)+O(k\theta^2\|H\|^2)\)
uniformly, by the exponential and logarithm series near the identity. For each block let \(T_b=\sum_{k<d_b}\mu_{bk}(P_{bk}-kI/d_b)\); its two extreme eigenvalues differ by \(\sum_k\mu_{bk}\), so
\((\sum_b\|T_b\|_2^2)^{1/2}\geq(2B)^{-1/2}\sum_{b,k}\mu_{bk}\).
The interior margin supplies an index whose total linear pairing is negative by at least a fixed multiple of \(\theta\sum\mu\), dominating the uniform \(O(\theta^2\sum\mu)\) error. This yields (SC), when the original subnormalized matrices have been chosen with the required common determinants. It is the joint-block counterpart of the known unflagged covering idea.

If for each group the convex hull of the joint tuples \((\log R_{ib})_b\) contains zero, the determinant-profile exponent (4) also saturates the known log-Euclidean upper bound [JMMW]. Indeed for any label weights \(s_i\) the trace of the exponential in block \(b\) is at least \(d_b\exp(\sum_i s_i\log c_{g(i)b})=\prod_g a_{gb}^{s_g}\), by the determinant arithmetic-geometric mean inequality, where \(s_g=\sum_{i\in g}s_i\). Conversely choose one set of internal weights in each group making every centered log simultaneously zero, and combine them with arbitrary group weights; equality then holds in every block. This extra observation is not needed to prove (4).

## 4. Exact strict common-profile sector sum

Now assume one common determinant profile under (SC), and use (5)–(6). For each flag count vector \(\mathbf N=(N_b)\) summing to \(n\), define a profile tuple \(\boldsymbol\nu\) admissible if all
\[
       s_b=|\nu^{(b)}|\leq N_b,\qquad N_b\equiv s_b\pmod{d_b}.
 \tag{17}
\]
For such a tuple put \(\lambda^{(b)}=\nu^{(b)}+((N_b-s_b)/d_b)(1,\ldots,1)\). Equations (9)–(13) and independent compressed POVM optimization now give an exact identity, not just bounds:
\[
 m\epsilon_n=
 \sum_{\substack{N_1+\cdots+N_B=n}}
     \binom{n}{N_1,\ldots,N_B}\prod_b c_b^{N_b}
           \sum_{\boldsymbol\nu\ {\rm admissible}}
                        e_{\boldsymbol\nu}\prod_b f_{\lambda^{(b)}} .
 \tag{18}
\]
Every \(e_{\boldsymbol\nu}\) is independent of the counts, because the determinant factors in (13) are common to all labels, and the Schur residual representations themselves do not depend on the number of removed full columns.

The strict condition implies
\[
 0<e_{\boldsymbol\nu}
           \leq \left(\prod_b D_{\nu^{(b)}}\right)
                            e^{-\kappa\sum_b\nu_{b1}} .
 \tag{19}
\]
The proof is the product coherent measurement in the residual spaces themselves: \(\sum_{k<d_b}(\nu_{bk}-\nu_{b,k+1})=\nu_{b1}\) since the last row is zero, so (SC) gives the exponent on the right directly. Positivity is because a finite minimum of strictly positive smallest eigenvalues in the sector dominates the identity in the objective, and the effects sum to identity. This is the multi-block version of Eriksson's scalar-sector bound [E23, Eq. (10)], with coupled labels on the joint space.

Let \(\mathbf N\) now be multinomial \({\rm Mult}(n,p)\), with \(p_b=a_b/z\) from (5). Define \(g_{\nu^{(b)}}(N_b)=f_{\lambda^{(b)}}/d_b^{N_b}\) if its block is admissible by (17), and zero otherwise. Factoring \(z^n\) from (18) gives
\[
   \frac{m\epsilon_n}{z^n}
           =\sum_{\boldsymbol\nu} e_{\boldsymbol\nu}\,
                       \mathbb E\prod_b g_{\nu^{(b)}}(N_b).
 \tag{20}
\]

## 5. Leading multiblock prefactor and residue cosets

For a fixed local dimension \(d_b\), the known hook-length near-rectangular limit [E23, Eq. (8)], with its uniform bound, can be stated as
\[
 \begin{split}
     N^{\gamma_b}g_{\nu^{(b)}}(N)
          &\longrightarrow C_b\Delta_b(\boldsymbol\nu)
                    \quad (N\to\infty,\ N\equiv s_b\bmod d_b),\\
     0\leq g_{\nu^{(b)}}(N)
          &\leq C'_b (N+1)^{-\gamma_b}\Delta_b(\boldsymbol\nu)
                                  \quad\text{for every }N .
 \end{split}
 \tag{21}
\]
For clarity these follow directly from (10): with \(\lambda=\nu+k(1,\ldots,1)\) and \(N=dk+|\nu|\), the factorial denominators have sum of their arguments \(N+d(d-1)/2\), and for fixed \(\nu\) each argument is \(N/d+O(1)\). Stirling then gives the first limit with coefficient \((2\pi)^{-(d-1)/2}d^{d^2/2}\Delta_\nu\). The product of these factorials is minimized, among nonnegative integer lists of their prescribed sum, when they are balanced to differ by at most one (transfer one unit from a larger to a smaller whenever their difference is at least two). Applying the same Stirling bounds to the balanced list gives the uniform second bound. This includes \(d=1\), for which \(g=1,C=1,\gamma=0,\Delta=1\). We will refine this known single-block asymptotic below; its leading term is credited.

Under the multinomial law, since every \(p_b>0\), the event
\[
               \mathcal A_n=\{N_b\geq p_b n/2\text{ for all }b\}
 \tag{22}
\]
has complement of probability \(O(e^{-cn})\) for some fixed \(c>0\), by the elementary binomial Chernoff bound and a union over finitely many blocks. On \(\mathcal A_n\), (21) gives
\[
 n^\Gamma\prod_b g_{\nu^{(b)}}(N_b)\leq C\prod_b\Delta_b(\boldsymbol\nu).
\]
On the complement the bound \(C n^\Gamma\prod_b\Delta_b\) suffices since every \((N_b+1)^{-\gamma_b}\leq1\). Multiplying by the exponentially small probability gives
\[
   n^\Gamma\mathbb E\prod_b g_{\nu^{(b)}}(N_b)
                           \leq C\prod_b\Delta_b(\boldsymbol\nu)
 \tag{23}
\]
uniformly for \(n\geq1\) and all profiles. By (19), (10), and the elementary polynomial count of residual partitions with bounded largest row, the right side times \(e_{\boldsymbol\nu}\) is summable over all profile tuples with exponential tails. Thus dominated convergence will be available.

We compute the exact residue probability. Let \(G=\prod_b\mathbb Z/d_b\) (trivial factors allowed). The law of \(\mathbf N\bmod(d_b)\) is the law of \(n\) independent steps on \(G\), each adding the \(b\)-th unit element with probability \(p_b\). For each character \(\chi\in\widehat G\) write \(\chi_b=\chi(e_b)\), a \(d_b\)-th root of unity. Put \(A_\chi=\sum_b p_b\chi_b\). Then finite Fourier inversion gives
\[
 \mathbb P(N_b\equiv s_b\pmod{d_b},\ \forall b)
               =\frac1{|G|}\sum_{\chi}\overline{\prod_b\chi_b^{s_b}}
                                                       A_\chi^n .
 \tag{24}
\]
All \(p_b>0\), so \(|A_\chi|=1\) exactly when all phases \(\chi_b\) are the same, say \(\zeta\). Such phases satisfy \(\zeta^{d_b}=1\) for all \(b\), exactly the \(g_0\)-th roots of unity. Their contribution to (24) is
\[
     \frac1{|G|}\sum_{\zeta^{g_0}=1}\zeta^{\,n-\sum_b s_b}
        =\frac{g_0}{\prod_b d_b}\,
                   1_{\{\sum_b s_b\equiv n\;(\mathrm{mod}\ g_0)\}} .
 \tag{25}
\]
Every other character has \(|A_\chi|<1\). As the group is fixed finite, their total is \(O(\vartheta^n)\) for some \(0\leq\vartheta<1\). If there are no other characters the error is zero. This proves exactly the residue-coset weighting, not independent uniformity of the block residues.

For a fixed profile tuple, the law of large numbers gives \(N_b/n\to p_b\) in probability. On \(\mathcal A_n\), the first limit in (21) and \(N_b\to\infty\) imply
\[
 n^\Gamma\prod_b g_{\nu^{(b)}}(N_b)
 -1_{\{N_b\equiv s_b\;\forall b\}}
           \prod_b C_b\Delta_b p_b^{-\gamma_b}
       \longrightarrow0
\quad\text{in }L^1.
 \tag{26}
\]
Here first restrict to the residue event, on which sufficiently large counts are admissible for that fixed tuple; outside it the left factors vanish. The bounded estimate on \(\mathcal A_n\) and the exponentially small complement justify convergence in \(L^1\). Substituting (25) into (26) and applying dominated convergence (23), (19) to (20) along \(n\bmod g_0=r\) proves formula (7).

Every residue coefficient is strictly positive: if \(g_0=1\) the all-zero tuple contributes; otherwise all \(d_b\geq g_0\), choose one block with residual \((r,0,\ldots,0)\) and zeros in the others. For any \(0\leq r<g_0\) this tuple is admissible in the series, and its positive Vandermonde factors and positive SDP value give a positive term. Exponential convergence follows from the same polynomial-times-exponential product bounds as in (19), (23): for \(L=\max_b\nu_{b1}\), the number of tuples of largest row \(\leq L\) and all Vandermonde factors are bounded by powers of \(1+L\). Their cost is bounded by a fixed polynomial times \(e^{-\kappa L}\). This proves Theorem 2.

## 6. All-order expansion: Stirling factors, Fourier residues and multinomial moments

We now refine (21) and (26) uniformly, taking care of the fluctuating counts and congruences. All constants below may depend on the fixed dimensions, ensemble and expansion order.

### 6.1. Single-block Stirling polynomials

For a dimension \(d\), set \(\gamma=(d^2-1)/2\), \(C_d=(2\pi)^{-(d-1)/2}d^{d^2/2}\). For a residual partition \(\nu_d=0\), let
\[
          b_j=\nu_j-\frac{|\nu|}{d}+d-j,\qquad
                     \sum_j b_j=d(d-1)/2 .
\]
The exact hook ratio is
\[
 \frac{f_{\lambda}}{d^N}
       =\frac{N!\Delta_\nu}{d^N
                           \prod_{j=1}^d(N/d+b_j)!}.
\]
For any fixed \(J\) there are explicit polynomials \(P_{d,j}(b)\), \(0\leq j\leq J\), with \(P_{d,0}=1\), such that uniformly for admissible residual profiles of largest row at most \(N^\eta\), for a sufficiently small fixed \(\eta>0\),
\[
 \frac{f_{\lambda}}{d^N}
  = C_d\Delta_\nu N^{-\gamma}
       \left[\sum_{j=0}^J P_{d,j}(b)N^{-j}
                         +O(N^{-J-1}(1+\nu_1)^{L_J})\right].
 \tag{27}
\]
The constants depend only on dimension and expansion order.

Here is the explicit prescription and uniformity proof. Insert \(x=N/d\) and the offsets \(b_j\) into the ordinary Stirling logarithm expansion
\[
 \log(M!)=(M+\tfrac12)\log M-M+\tfrac12\log(2\pi)
        +\sum_{k=1}^{K}
                \frac{B_{2k}}{2k(2k-1)M^{2k-1}}
        +O_K(M^{-2K-1})
\]
with \(K\) sufficiently large. Take \(\log(N!)-\sum_j\log((x+b_j)!)\), subtract the leading \(N\log d-\gamma\log N+\log C_d\), and expand all \(\log(1+b_j/x)\) and negative powers of \(1+b_j/x\) in \(1/N\). All leading constant and log terms cancel using \(\sum_j b_j=d(d-1)/2\); the coefficient of \(N^{-k}\) is a polynomial \(L_{d,k}(b)\). Define \(P_{d,j}\) by the formal exponential:
\[
              \sum_{j\geq0}P_{d,j}(b)u^j
                     =\exp\!\left(\sum_{k\geq1}L_{d,k}(b)u^k\right).
 \tag{28}
\]
These operations require finitely many Stirling terms for any requested order.

For uniformity, \(|b_j|\leq C_d(1+\nu_1)\), hence every \(x+b_j\geq N/(2d)\) and \(|b_j/x|\leq1/2\) in the stated range when \(N\) is large. The Stirling remainder is \(O(N^{-J-1})\) for adequate \(K\). Taylor remainders of the logarithms and inverse powers on \(|b_j/x|\leq1/2\), retaining sufficiently many orders, are bounded by \(N^{-J-1}\) times fixed polynomials in \(1+\nu_1\), even after the logarithm's \(O(N)\) multiplier. The entire logarithmic correction has size \(O_d((1+\nu_1)^2/N)\), tending uniformly to zero for \(\eta<1/2\). Its polynomial truncation is uniformly bounded after choosing \(\eta\) smaller if necessary for the fixed expansion order. The ordinary exponential Taylor formula on this bounded range then gives (27), with polynomial factors in its remainder exactly as indicated: powers \(J+1\) and higher of an argument of the form \(N^{-1}\) times a polynomial are \(O(N^{-J-1})\) times a polynomial. One must retain this polynomial dependence, rather than treating \(\nu_1\) as bounded; it will be controlled by (19).

The first correction, also giving a normalization check on (27), is
\[
           P_{d,1}(b)=\frac{1-d^2}{12}
                           -\frac d2\sum_{j=1}^d b_j(b_j+1).
 \tag{29}
\]
Indeed \((x+b+\frac12)\log(x+b)-(x+b)\) has correction \(b(b+1)/(2x)\), and \(1/(12(x+b))=1/(12x)+O(|b|/x^2)\); subtract these denominator corrections from the numerator's \(1/(12N)\). For \(d=1\) the single zero residual means \(b=0\), and \(P_{1,j}=0\) for \(j>0\), in agreement with the exact factorial ratio one.

### 6.2. Residue probabilities weighted by polynomials

We strengthen (25) to polynomial moments. Let \(P\) be any fixed polynomial on \(\mathbb R^B\), and put \(X_n=N/n\) componentwise. Then
\[
 \begin{split}
 &\mathbb E\!\left[
          1_{\{N_b\equiv s_b\;(\mathrm{mod}\ d_b)\,\forall b\}}
                 P(X_n-p)\right]\\
 &\qquad=\frac{g_0}{\prod_b d_b}
                 1_{\{\sum_b s_b\equiv n\;(\mathrm{mod}\ g_0)\}}
                          \mathbb E P(X_n-p)+O_P(\vartheta_P^n),
                           \qquad 0\leq\vartheta_P<1 ,
 \end{split}
 \tag{30}
\]
uniformly over all residues \(s_b\). To prove it, write the indicator as the finite character sum used in (24). For a common phase character the multiplicative step phase is the constant \(\zeta^n\), so the contribution factors exactly as in (25), times the unweighted polynomial moment. For any other character with \(|A_\chi|<1\), expand a monomial in \(N_b\) into sums of products of the indicators of the iid draws \(J_\ell\in\{1,\ldots,B\}\). A degree-\(s\) monomial touches at most \(s\) distinct draws per term; independence on all untouched draws gives \(A_\chi^{n-t}\) with \(t\leq s\), while factors on the touched draws are bounded by one in modulus. There are at most \(C_s n^s\) terms, but the monomials of \(X_n\) carry the compensating normalization \(n^{-s}\). Thus for \(n>s\) each such expectation is bounded by a polynomial factor times \(|A_\chi|^{n-s}\) (if \(A_\chi=0\) it is identically zero for sufficiently large \(n\)). Translating \(X_n\) by \(p\) just forms finite linear combinations of these monomials. Since the group has finitely many fixed characters, this error is \(O_P(\vartheta_P^n)\) for a number strictly below one. This proves (30), and the estimate also handles the all-trivial group case with zero error.

The ordinary centered multinomial moments needed below are explicit polynomials in \(1/n\), not fractional-power expansions. In fact \(X_n-p=n^{-1}\sum_{\ell=1}^n Y_\ell\), where independent centered bounded vectors \(Y_\ell=e_{J_\ell}-p\) satisfy \(\mathbb E Y_\ell=0\). Expand any coordinate monomial of degree \(s\) in this average. An index occurring only once in its products contributes zero by independence and centering. Thus only partitions of the \(s\) positions into \(t\leq\lfloor s/2\rfloor\) groups (draw-index equalities) of sizes at least two remain, each weighted by the falling factorial \((n)_t\), the product of the corresponding one-draw moments, and \(n^{-s}\). This is a finite exact polynomial in \(1/n\), whose lowest possible power is \(n^{-\lceil s/2\rceil}\). In particular
\[
          \mathbb E\|X_n-p\|^{2q}\leq C_q n^{-q}
 \tag{31}
\]
for every fixed positive integer \(q\), by expanding the even norm polynomial. This elementary rule is also our explicit computational prescription for all centered moment coefficients.

### 6.3. Smooth tests of the proportions with residues

For integers \(j_b\geq0\) let
\[
          F_{\mathbf j}(x)=
                       \prod_b x_b^{-\gamma_b-j_b}
             \quad (x_b>0).
\]
Define coefficients \(\mathcal M_{\mathbf j,\ell}(p)\) from the Taylor expansion of \(F_{\mathbf j}(p+v)\) at zero and the centered multinomial moment rule just given: multiply each Taylor monomial by its exact polynomial expectation under \(v=X_n-p\), and collect the coefficient of \(n^{-\ell}\). Only Taylor degrees at most \(2\ell\) can contribute to this coefficient, so the procedure is finite for any requested order. Clearly \(\mathcal M_{\mathbf j,0}(p)=F_{\mathbf j}(p)\). The following precise expansion holds for every \(L\geq0\):
\[
 \begin{split}
 &\mathbb E\left[
   1_{\mathcal A_n}\,1_{\{N_b\equiv s_b\ (\mathrm{mod}\ d_b)\,\forall b\}}
                         F_{\mathbf j}(X_n)\right]\\
 &\quad=\frac{g_0}{\prod_b d_b}
        1_{\{\sum_b s_b\equiv n\ (\mathrm{mod}\ g_0)\}}
           \sum_{\ell=0}^{L}\mathcal M_{\mathbf j,\ell}(p)n^{-\ell}
                 +O(n^{-L-1}).
 \end{split}
 \tag{32}
\]
Here \(\mathcal A_n\) is (22), on which the function is well-defined and its derivatives of any fixed order are uniformly bounded along the segment from \(p\) to \(X_n\).

To prove (32), expand \(F_{\mathbf j}\) through Taylor degree \(2L+1\). The remainder on \(\mathcal A_n\) is bounded by \(C\|X_n-p\|^{2L+2}\), so its unconditional expectation with both indicators bounded by one is \(O(n^{-L-1})\) by (31). Remove the atypical indicator from the Taylor polynomial terms at an exponentially small cost, since those polynomials are bounded on the probability simplex and \(\mathcal A_n^c\) is exponentially unlikely. Equation (30) then replaces their residue-conditioned moments by the exact common-phase factor times ordinary moments, with exponential error. Finally collect the ordinary polynomial coefficients by the preceding finite moment rule. The degree \(2L+1\) term has expectation \(O(n^{-L-1})\), not an \(n^{-L-1/2}\) term, by that rule. This proves (32), uniformly over all residue choices, without assuming independence between counts and their residues.

### 6.4. Formula for every coefficient and control of the residual partitions

For each \(\boldsymbol\nu\), put
\[
       b^{(b)}_k=\nu_{bk}-s_b/d_b+d_b-k .
\]
Then an explicit formula for (8) is
\[
 \boxed{\begin{split}
 K_{r,j}={g_0\prod_b C_b\over m\prod_b d_b}
 &\sum_{\substack{\boldsymbol\nu\\\sum_b s_b\equiv r\;(\mathrm{mod}\ g_0)}}
          e_{\boldsymbol\nu}\prod_b\Delta_b(\boldsymbol\nu)\\
 &\times\!
     \sum_{\substack{j_b\geq0,\;\ell\geq0\\
                         \sum_b j_b+\ell=j}}
       \left(\prod_b P_{d_b,j_b}(b^{(b)})\right)
                        \mathcal M_{\mathbf j,\ell}(p).
 \end{split}}
 \tag{33}
\]
For \(j=0\), \(P_{d_b,0}=1\) and
\(\mathcal M_{\boldsymbol0,0}(p)=\prod p_b^{-\gamma_b}\), yielding (7). All quantities in (33) are fixed-sector finite SDP values, explicit polynomials and finite ordinary moment calculations.

We justify the exchange of asymptotic series with the profile sum; this is the main uniformity issue. Fix the order \(J\). On the typical event \(\mathcal A_n\), all \(N_b\geq p_b n/2\). Restrict initially to profiles with each largest row \(\nu_{b1}\leq n^\eta\) for the sufficiently small fixed \(\eta>0\) used in (27) (reduce it if needed so that (27)'s \(N_b^\eta\)-bound holds for typical \(N_b\)). Then for all sufficiently large \(n\) every block with the correct residue is admissible, because \(s_b\leq(d_b-1)n^\eta<N_b\). Applying (27) independently to those blocks, multiplying, and discarding terms of total algebraic order greater than \(J\), gives
\[
 \begin{split}
 n^\Gamma\prod_b g_{\nu^{(b)}}(N_b)
   ={}&\prod_b C_b\Delta_b\,
      1_{\{N_b\equiv s_b\;\forall b\}}
          \sum_{|\mathbf j|\leq J}
             n^{-|\mathbf j|}
               \left(\prod_b P_{d_b,j_b}(b^{(b)})\right)
                                        F_{\mathbf j}(X_n)\\
    &+O\!\left(n^{-J-1}\prod_b\Delta_b
                          (1+\max_b\nu_{b1})^{L'_J}\right)
                     \quad\text{on }\mathcal A_n .
 \end{split}
 \tag{34}
\]
Here \(|\mathbf j|=\sum j_b\); the indicator can also be inserted in the remainder but is not needed for its bound. To see the uniform polynomial error, note the normalized factors \(N_b/n\) lie in a compact subset of the positive orthant on \(\mathcal A_n\), all \(P\)'s are fixed polynomials in offsets of size \(O(1+\nu_{b1})\), and the remainder in each single-block expansion is a fixed polynomial times \(n^{-J-1}\). The number of blocks and retained terms is fixed. Products containing a remainder or a discarded high-order term therefore obey the displayed bound after enlarging the polynomial exponent. This is why (27)'s polynomial control, not merely pointwise Stirling asymptotics, is essential.

Take expectations and apply (32) to each retained \(F_{\mathbf j}\) with \(L=J-|\mathbf j|\). On the atypical event \(\mathcal A_n^c\) the exact normalized product is bounded by \(C n^\Gamma\prod_b\Delta_b\) by (21), hence its expectation is exponentially small times the product of Vandermonde factors. Summing the polynomial error bounds of (34) and (32) against \(e_{\boldsymbol\nu}\) is legitimate: (19) and the dimension bounds give an absolutely summable majorant even after multiplication by **any fixed polynomial** in the largest residual rows. This yields a total \(O(n^{-J-1})\) error.

Finally remove the temporary residual cutoff. By (23) the exact contribution of profiles with a largest row greater than \(n^\eta\) is at most a fixed polynomial-exponential tail from (19), hence \(O(e^{-c'n^\eta})\) after normalization. The same is true for the tails of each series in (33) since its extra factors are polynomial. Thus replacing all retained coefficient sums by the full series (33) changes them by less than any inverse power of \(n\). Equation (20) now gives (8) with the stated uniform algebraic remainder. This also proves absolute exponential convergence of each coefficient series. No convergence of the full formal inverse-power series is asserted, only the expansion through each fixed requested order.

The \(j=1\) formula has a particularly simple explicit multinomial part: \(\mathcal M_{\boldsymbol0,1}(p)=\frac12\sum_{b,c}(p_b\delta_{bc}-p_bp_c)\partial_{bc}F_{\boldsymbol0}(p)\), by the centered covariance formula; together with the single \(j_b=1\) terms from (29), this specifies the first correction in (33) without any higher moment computation. For \(B=1\) the proportions are deterministic, all higher multinomial moment corrections vanish, and \(g_0=d_1\); (33) reduces to the unflagged all-order Stirling extension of Eriksson's leading residue series, with its known leading term intact.

## 7. Boundaries and examples of the new prefactor

If \(B>1\) has coprime block dimensions (gcd one), there is no residue oscillation in (7) or (8), because the multinomial random walk mixes all residue tuples uniformly. If all \(d_b\) are even, the common parity constraint persists and the sum separates by \(n\bmod2\) at least; more generally the exact remaining period divides the stated gcd. Some coefficient values for different residues may coincide, so we do not claim the minimal period is always the gcd.

A concrete noncommuting source of strict multiblock ensembles is the Cartesian product of finite unitary-orbit covers in every nontrivial block, with fixed common flag weights \(p_b^{\rm flag}\) (the physical trace probabilities) and fixed positive nonuniform conditional spectra. The block matrices have determinant profiles \(c_b\); choose the group to be those Cartesian product labels. Strictness follows simultaneously as in §3.1. The probabilities \(p_b=d_b c_b/z\) in (5) are generally different from the physical flag weights; they are the determinant-tilted multinomial probabilities that arise exactly in (20). It is this tilted random count that controls the prefactor, not a naive multinomial using the actual trace weights.

For arbitrary distinct determinant-profile groups, Theorem 1 holds with no strictness required and generally has a nontrivial multivariate classical saddle. We have not asserted (7)–(8) there: the group likelihood competition can introduce additional small-scale count fluctuations and a different prefactor. Similarly, a nonstrict (C) alone does not imply summable residual profiles or a polynomial prefactor of this form. These restrictions are deliberate.

## References

[Z] QIQCOP Zoo, *Exact error exponent for quantum state exclusion*, op_62429171778f2136, actual statement https://qiqc-op.com/problem/op_62429171778f2136/ .

[E23] Lluis Eriksson, *Sharp asymptotics for quantum state exclusion*, AIRR ARR-2026-4H0TSM77WG9G1V6Q-v1, 23 December 2026, actual primary https://airr.science/papers/ARR-2026-4H0TSM77WG9G1V6Q/ARR-2026-4H0TSM77WG9G1V6Q-v1.pdf . Directly checked Theorems 1–2 pp. 1–2, §§2–4 pp. 2–6, Eqs. (8)–(11) exact determinant covering, unflagged residue prefactor and single-orbit constructions. §§5–7 address stronger adaptive classical-memory separation; no common classical flag-group determinant reduction or multiblock correction expansion is given. Its exact no-flag exponent and leading prefactor are fully credited.

[H23] Zixuan He, *A four-dimensional quantum state exclusion exponent strictly between two Chernoff bounds*, WRS-P002940-v1, 3 Dec 2026, actual primary https://worldresearchstate.com/research/papers/WRS-P002940/v/1/text.txt . Exact common-flag two-group reduction for each group sharing identical conditional matrices, and spectral-alphabet rate; distinct from the determinant-profile cover with differing in-group matrices here.

[K] Michael Keyl, *Quantum state estimation and large deviations*, Rev. Math. Phys. 18 (2006), 19–60, https://arxiv.org/abs/quant-ph/0412053 . Highest-weight covariant tomography POVM and generalized power identity, used here and in [E23].

[MNW] Hemant Mishra, Michael Nussbaum, Mark M. Wilde, *On the optimal error exponents for classical and quantum antidistinguishability*, https://arxiv.org/abs/2309.03723 . Classical multivariate Chernoff exponent and general quantum bounds.

[JMMW] Kaiyuan Ji, Hemant K. Mishra, Milán Mosonyi, Mark M. Wilde, *Barycentric bounds on the error exponents of quantum hypothesis exclusion*, https://arxiv.org/abs/2407.13728v4 , Thm. 15, IEEE Trans. Inf. Theory 72 (2026), 2391–2423. Multivariate log-Euclidean upper bound.

Classical ingredients are the Schur–Weyl highest-weight and determinant twist, hook-length and Weyl dimensions, finite group Fourier inversion, fixed-order Stirling expansion, and multinomial moments. The determinant-profile reduction, strict joint sector law, residue-coset calculation, polynomial-weighted Fourier and uniform expansion are supplied explicitly. No first general unflagged determinant-cover exponent, leading unflagged residue prefactor, unrestricted state-exclusion solution, or boundary strictness claim is made.


## Final independent verification and scoped priority receipts (2 January 2027)
The director independently reconstructed the constituent grouped determinant-profile exponent and unflagged residual expansion before the scope correction; the narrowed flagged manuscript was then independently reconstructed in full by two separate research lanes. Discovery (cold, 45,955 bytes before receipts) verified the coupled strict residual suppression, multinomial hook bound, exact common-phase residue coset, polynomial-character expectations, integer centered moment expansions, Taylor remainder and summable shape tails. Prior (cold, same 45,955-byte manuscript) independently verified the grouped orthogonal flag compression, subprobability minimax and all multiblock prefactor and all-order steps. Both found no mathematical gap. The direct current query for grouped differing determinant profiles, classical flags and multiblock determinant-cover prefactors, and the independent 11:50 UTC live registry check (14,045 WRS entries and 5,379 AIRR entries), identified only the exact unflagged Eriksson [E23] and the narrower flagged He [H], both explicitly credited above, plus unrelated entries. No matching theorem for the grouped determinant profiles or strict multiblock residue-coset expansion was located. This is a scoped priority receipt, not a universal guarantee of priority or external peer review. The broader unflagged leading result and tetrahedral example are prior and are deliberately not claimed here.

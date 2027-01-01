# Exact depolarizing-output majorization in every local dimension sufficiently near complete depolarization

## Abstract

We prove a genuine all-state, all-partial-sum region of the exact output majorization conjecture for quantum depolarizing channels, in every local dimension and at every fixed tensor power. For every integer \(d\ge2\) and \(n\ge1\) there is an explicit \(a_{n,d}>0\) such that the spectrum of every output of \(D_{a,d}^{\otimes n}\) is majorized by the pure-product output spectrum whenever \(|a|\le a_{n,d}\), where \(a\) is the Bloch multiplier and \(a=0\) is complete depolarization. The radius is uniform over *all* input density operators and all Ky Fan indices at the given tensor power. We use an exact Hamming tie-level argument for the linearized majorization gap, a pure marginal impurity inequality, and a unitary elimination of vacuum-to-multiple-excitation coherences to control the otherwise nonuniform perturbation near product inputs. The extreme ranks not controlled by the linearized gap are covered, respectively, by the elementary positive-term lower operator bound and King's prior maximum-output-norm theorem. Both signs of \(a\) are included. This proves the exact conjecture on a two-sided parameter neighborhood at every pair \(n,d\); we do not claim a common radius independent of tensor power, or the unrestricted full parameter interval of AIM problem 1040.

## 1. Definitions, theorem, and scope

Use the depolarizing convention
\[
 D_{a,d}(X)=aX+\frac{1-a}{d}(\operatorname{Tr}X)I_d,\qquad
 -\frac1{d^2-1}\le a\le1 . \tag{1}
\]
In the Song–Wang–Tomamichel–Fang source [1] this corresponds to \(p=1-a\). Set \(N=d^n\), \(\alpha=(1+(d-1)a)/d\), \(\beta=(1-a)/d\), and
\(Y_a=D_{a,d}^{\otimes n}(|0^n\rangle\langle0^n|)\).
For a Hermitian \(N\times N\) matrix \(X\), write \(K_k(X)=\sum_{j=1}^k\lambda_j^\downarrow(X)\) for its top-\(k\) eigenvalue sum. The notation \(X\prec Y\) means equal traces and \(K_k(X)\le K_k(Y)\) for each integer \(1\le k\le N\).

**Theorem 1.** For every \(d\ge2\), \(n\ge2\), there exist explicit constants \(a_{n,d}>0\), \(\eta_{n,d}>0\) depending only on \(n,d\) such that
\[
 D_{a,d}^{\otimes n}(\rho)\prec Y_a
 \qquad\text{for every density operator }\rho,\quad |a|\le a_{n,d}. \tag{2}
\]
For a pure input \(\rho=|\psi\rangle\langle\psi|\), let \(s_i=1-\lambda_{\max}(\rho_i)\) be its \(i\)-th local marginal impurity and \(\delta=\sum_i s_i\). In addition to (2), the following quantitative bounds hold:
\[
 \begin{split}
 K_k(Y_a)-K_k(D_{a,d}^{\otimes n}(\rho))
 &\ge \eta_{n,d}|a|\delta
 &&\text{if }0<a\le a_{n,d},\quad 1\le k\le N-(d-1)^n,\\
 K_k(Y_a)-K_k(D_{a,d}^{\otimes n}(\rho))
 &\ge \eta_{n,d}|a|\delta
 &&\text{if }-a_{n,d}\le a<0,\quad (d-1)^n<k<N .
 \end{split} \tag{3}
\]
No strictness is claimed for the remaining extreme ranks in general local dimension. In \(d=2\) the prior transpose-spin-flip identity shows that the same strict quantitative gap also holds at every \(1\le k<N\) for both signs when \(a\ne0\). The \(n=1\) full CP-interval assertion is classical by the single-site covariance and convexity.

The exact conjecture Eq. (2) of [1], as reproduced by AIM #1040, includes all \(n,d,a\) and arbitrary input states. The present theorem proves it on a uniform-in-input two-sided open neighborhood of \(a=0\) for each \(n,d\), not on a neighborhood asserted uniform in \(n\). This differs from our companion [2], which proves full CP-range majorization on structured classes (arbitrary stabilizers and orthogonal-tensor pure states). It also differs from approximate majorization and norm comparisons: (2) simultaneously proves every exact top-partial-sum inequality. The known all-dimension two-copy and three-qubit full-range cases are explicitly prior [3–5].

## 2. Extreme ranks already controlled without perturbation

The pure-product reference has eigenvalue \(\alpha^{n-w}\beta^w\) on every computational string of Hamming weight \(w\), where weight means number of nonzero local indices.

When \(a>0\), \(\alpha>\beta\), and its smallest eigenvalue \(\beta^n\) has multiplicity \((d-1)^n\). Every output \(X=D_{a,d}^{\otimes n}(\rho)\) satisfies
\[
 X\ge\beta^n I_N.
\]
Indeed expanding the tensor channel into identity and trace-to-identity terms has nonnegative coefficients, all outputs on a positive input are positive semidefinite, and the all-trace term is \(\beta^n(\operatorname{Tr}\rho)I_N\). Thus every bottom eigenvalue sum of at most \((d-1)^n\) entries of \(X\) is at least the corresponding sum for \(Y_a\). Since traces agree,
\[
 K_k(X)\le K_k(Y_a)\qquad\text{whenever }k\ge N-(d-1)^n. \tag{4}
\]

When \(a<0\), \(\alpha<\beta\), and the largest reference eigenvalue \(\beta^n\) has the same multiplicity. King's established maximal output Schatten-norm multiplicativity [6, Theorem 3] applies over the completely positive interval specified in [6, Eq. (2)], including negative multipliers. Taking the Schatten exponent to infinity gives
\[
 \lambda_{\max}(X)\le\beta^n.
\]
Consequently
\[
 K_k(X)\le K_k(Y_a)\qquad\text{whenever }k\le(d-1)^n. \tag{5}
\]
We invoke this prior maximum-norm theorem only for these negative-parameter extreme cuts; no stronger majorization is inferred from it. Positive (4) and negative (5) hold over their respective full CP intervals. The remaining top sums will be called *middle cuts*: we prove (3) for positive \(1\le k\le N-(d-1)^n\) and negative \((d-1)^n<k<N\). The positive boundary cut is included in both arguments.

## 3. The Hamming combinatorics of the first-order gap

The tensor channel is covariant under all local unitaries, so for a pure input we choose a computational basis separately at each site which diagonalizes its marginal in decreasing order. Write
\[
 \rho_i=\operatorname{diag}(1-s_i,\lambda_{i1},\ldots,\lambda_{i,d-1}),
 \quad \sum_{j=1}^{d-1}\lambda_{ij}=s_i,\quad
 1-s_i\ge\lambda_{ij}\ge0,\quad
 \delta=\sum_i s_i\le n.
\]
The pure-state impurity polygon inequality needed here is elementary and holds in every local dimension:
\[
 s_i\le\sum_{l\ne i}s_l,\qquad s_i\le\delta/2. \tag{6}
\]
To prove it, the largest eigenvalue of the reduced state on all sites other than \(i\) is \(1-s_i\), because the full state is pure and the complementary Schmidt eigenvalues agree. The probability of the all-zero outcome on those other sites in their chosen marginal eigenbases is at most that largest eigenvalue. Thus the probability of at least one nonzero outcome among them is at least \(s_i\), and the union bound makes it at most \(\sum_{l\ne i}s_l\). This proves (6) without a qubit-only marginal theorem.

For a local matrix \(A\) let \(A^{[i]}\) denote its embedding on the \(i\)-th site with identities elsewhere. Define the diagonal first-order matrices
\[
 H_0=\sum_i(d|0\rangle\langle0|-I_d)^{[i]},\qquad
 H_1=\sum_i(d\rho_i-I_d)^{[i]}.
\]
The reference energy at weight \(w\) is \(n(d-1)-dw\). Let \(\varepsilon\in\{+1,-1\}\) be the sign of the channel multiplier; the first-order matrices compared for nonnegative amplitude \(u=|a|\) are \(\varepsilon H_0,\varepsilon H_1\).

For a set \(F\) of \(k\) strings, let \(c_{ij}(F)\) count its members with \(i\)-th coordinate \(j\). A set maximizing the sum of the diagonal entries of \(\varepsilon H_1\) can be chosen to satisfy
\[
 \varepsilon(c_{i0}(F)-c_{ij}(F))\ge0\quad(i,\ j>0). \tag{7}
\]
For positive sign, replacing a nonzero coordinate by zero increases or leaves the energy unchanged. Resolve equal energies in favor of smaller weight, so every such replacement of a selected string is selected. This gives \(c_{ij}\le c_{i0}\) by injection. For negative sign, replacing zero by any nonzero index increases or leaves the negated energy unchanged; resolve ties in favor of larger weight. The reverse injection gives \(c_{i0}\le c_{ij}\) for each \(j>0\). No ordering among distinct nonzero labels is required for (7).

For any \(F\) satisfying (7), the exact first-order identity is
\[
 \begin{split}
 K_k(\varepsilon H_0)-\sum_{x\in F}(\varepsilon H_1)_x
 =&\ K_k(\varepsilon H_0)-\sum_{x\in F}(\varepsilon H_0)_x\\
 &+ d\sum_i\sum_{j>0}\lambda_{ij}\,
                  \varepsilon(c_{i0}(F)-c_{ij}(F)).
 \end{split} \tag{8}
\]
The added term is nonnegative. If \(F\) is not maximizing for \(\varepsilon H_0\), its first term is at least \(d\), since sums of \(k\) reference weight energies are congruent modulo \(d\). If it is maximizing, we need a uniform positivity bound even at cut ties. These are the only cases where the general dimension changes the combinatorics compared with qubits.

### 3.1. Positive-sign tie levels

For positive sign and a middle cut \(1\le k\le N-(d-1)^n\), a reference maximizing set consists of all strings of weight \(<t\) and some \(q\)-element set \(F_t\) of strings of weight \(t\), with \(0\le t\le n-1\), \(1\le q\le\binom nt(d-1)^t\). Let \(m_{ij}\) count occurrences of label \(j\) at site \(i\) in that tie-level set. On the full weight-\(w\) level the respective counts for a fixed zero label and a fixed nonzero label are
\(\binom{n-1}w(d-1)^w\) and
\(\binom{n-1}{w-1}(d-1)^{w-1}\), with out-of-range binomial terms interpreted as zero. Their difference telescopes over \(w<t\), giving
\[
 c_{i0}(F)-c_{ij}(F)=B_t+m_{i0}-m_{ij},\qquad
 B_t=\binom{n-1}{t-1}(d-1)^{t-1}\quad(t\ge1),
 \tag{9}
\]
and \(B_0=0\). Since \(m_{ij}\le B_t\), the difference is nonnegative. For \(t=0\) it is one, so no zero occurs. For \(1\le t\le n-1\), it can be zero only if \(m_{ij}=B_t\) and \(m_{i0}=0\). This means *all* weight-\(t\) strings with site \(i\) fixed to nonzero label \(j\) were selected, and no selected tie string has zero at \(i\).

There cannot be zero differences at two distinct sites \(i,l\). Indeed, if site \(i\) has a zero difference for label \(j\ne0\), all weight-\(t\) strings with that prescribed label at \(i\) are selected. Since \(t\le n-1\), there exists such a string with \(l\)-th coordinate zero (choose the remaining \(t-1\) nonzero positions among the other \(n-2\) sites). But a zero difference at site \(l\) would prohibit every tie-level selected string with zero at \(l\), contradiction.

Thus at most one **site** can have any zero difference, although several nonzero labels at that exceptional site may have zero differences. Every difference at every other site is a positive integer, hence at least one. Consequently the second term of (8) is at least \(d\sum_{l\ne i}s_l\) for some site \(i\), or at least \(d\delta\) if no site is exceptional. In either case (6) yields a lower bound \(d\delta/2\).

### 3.2. Negative-sign tie levels

For negative sign and a middle cut \((d-1)^n<k<N\), a reference maximizing set consists of all strings of weight \(>t\) and a nonempty selected part of weight \(t\), where \(1\le t\le n-1\). The lower bound on \(k\) excludes the highest weight level alone, while \(k<N\) excludes inclusion of the final single weight-zero string. Telescoping the same counts over \(w>t\) gives
\[
 c_{ij}(F)-c_{i0}(F)=B'_t+m_{ij}-m_{i0},\qquad
 B'_t=\binom{n-1}{t}(d-1)^t. \tag{10}
\]
Since \(m_{i0}\le B'_t\), zero is possible only if all weight-\(t\) strings with site \(i\) fixed to zero were selected, and no selected string at that level has nonzero label \(j\) at site \(i\).

Again there cannot be two distinct exceptional sites \(i,l\). All weight-\(t\) strings with zero at \(i\) include a string with prescribed nonzero label \(j_l\) at \(l\), because \(1\le t\le n-1\). A zero difference for that label at \(l\) would forbid it. Thus every coefficient at every site except possibly one is a positive integer, and the same polygon inequality (6) gives a lower bound \(d\delta/2\) on the second term of (8).

These arguments also apply to reference top sets with partially selected tie levels, which is crucial for covering *every* Ky Fan cut rather than just complete Hamming-level ranks.

**Lemma 2.** Put \(\gamma_{n,d}=d/n\). For every applicable middle cut of either sign,
\[
 K_k(\varepsilon H_0)-K_k(\varepsilon H_1)
       \ge \gamma_{n,d}\delta. \tag{11}
\]
Indeed take a maximizing \(F\) for \(\varepsilon H_1\) satisfying (7). The nonmaximizer alternative in (8) gives at least \(d\ge(d/n)\delta\). The maximizing alternative gives at least \(d\delta/2\ge(d/n)\delta\), by (9)–(10). This proves the lemma.

## 4. Uniform tensor-channel expansion and the away-from-product regime

For each site let \(\mathcal E_i\) be complete depolarization on that site and identity on the others, and \(\mathcal F_i=\mathrm{id}-\mathcal E_i\). On Hermitian matrices their trace-norm map bounds are \(1,2\), respectively, since the former is CPTP. Expand
\[
 D_{a,d}^{\otimes n}
 =\sum_{S\subseteq[n]}a^{|S|}
      \prod_{i\in S}\mathcal F_i\prod_{j\notin S}\mathcal E_j .
\]
The terms of order at least two applied to any Hermitian \(W\), for \(|a|\le1\), have operator norm at most
\[
 C_n u^2\|W\|_1,\qquad C_n=3^n,\quad u=|a|. \tag{12}
\]
This uses trace-norm contraction, \(\|\cdot\|\le\|\cdot\|_1\), and \(\sum_S 2^{|S|}=3^n\). The order-zero and order-one terms vanish exactly for a matrix of zero trace and all zero one-body reductions. The first-order terms on the pure input and pure product reference give
\[
 X=N^{-1}(I+a H_1)+R_X,\qquad
 Y=N^{-1}(I+a H_0)+R_Y,\quad
 \|R_X\|,\|R_Y\|\le C_n u^2 . \tag{13}
\]
The elementary rank-\(k\) variational principle implies
\[
 |K_k(A)-K_k(B)|\le k\|A-B\|
\]
for all Hermitian matrices. Equations (11)–(13) yield, on every middle cut,
\[
 K_k(Y)-K_k(X)\ge u\gamma_{n,d}\delta/N -2N C_n u^2.
\]
For \(\delta\ge1/4\) this is at least \(u\gamma_{n,d}\delta/(2N)\) provided
\[
 0<u\le\frac{\gamma_{n,d}}{16N^2 C_n}. \tag{14}
\]
This handles the away-from-product regime uniformly. As \(\delta\to0\), a remainder independent of impurity is insufficient. The remaining steps remove the potentially leading nonuniform error.

## 5. Near-product unitary block control (every local dimension)

Assume \(\delta\le1/4\). Write the pure input in its chosen marginal eigenbasis as
\[
 |\psi\rangle=c|0^n\rangle+v,\qquad c=\sqrt{1-e}>0,\quad
 \langle0^n|v\rangle=0,\quad e=\|v\|^2\le\delta .
\]
Here the global phase makes \(c>0\), and the last inequality is the union bound for having at least one nonzero local outcome. Let \(\rho_0=|0^n\rangle\langle0^n|\) and \(\rho_d\) be the computational dephasing of \(\rho\) (the subscript denotes dephasing, not dimension). It has the same diagonal one-body reductions and
\(\|\rho_d-\rho_0\|_1=2e\).

Write \(v=v_1+v_{\ge2}\) into the weight-one and higher-weight parts. For every site \(i\) and nonzero local label \(j\), the local off-diagonal marginal entry between zero and \(j\) vanishes. If \(\mathbf e_{ij}\) denotes the single-nonzero string with that label, then
\[
 c\,\overline{v_{\mathbf e_{ij}}}
    =-\sum_{x_{\hat i}\ne0}\psi_{0,x_{\hat i}}\,
                              \overline{\psi_{j,x_{\hat i}}}.
\]
By Cauchy–Schwarz the right side has magnitude at most \(e/2\): the two families of amplitudes are disjoint and consist entirely of nonvacuum strings, so their squared norms sum to at most \(e\). With \(n(d-1)\) weight-one coordinates in all, this yields
\[
 2c\|v_1\|\le\sqrt{n(d-1)}e. \tag{15}
\]

Separate the principal vacuum coherence:
\[
 W_0=c(|0^n\rangle\langle v_{\ge2}|+|v_{\ge2}\rangle\langle0^n|),
 \qquad R_0=\rho-\rho_d-W_0.
\]
Their trace-norm bounds are
\[
 \|W_0\|_1\le2\sqrt e,\qquad
 \|R_0\|_1\le(\sqrt{n(d-1)}+2)e. \tag{16}
\]
Indeed \(R_0\) consists of the vacuum–weight-one cross term controlled by (15) and the off-diagonal part of \(|v\rangle\langle v|\), of norm at most \(2e\). Both matrices have zero trace and zero one-body reductions: \(W_0\) connects strings differing at least two sites and \(\rho-\rho_d\) has zero one-body reductions. Hence with \(W=D_{a,d}^{\otimes n}(W_0)\), equation (12) gives
\[
 \|W\|\le2 C_n u^2\sqrt e,\qquad
 \|D_{a,d}^{\otimes n}(R_0)\|\le C_n(\sqrt{n(d-1)}+2)u^2e. \tag{17}
\]

The structural property of \(W\) is exact at all \(a\): it has no entries within a fixed Hamming-weight block. Indeed for each term \(|0^n\rangle\langle x|\) with \(|x|\ge2\), every changed coordinate \(i\) has matrix \(|0\rangle\langle x_i|\) with nonzero \(x_i\), multiplied by \(a\) by the local channel (its trace is zero); every other coordinate becomes diagonal. Thus any output matrix entry of this term joins a string with zeros on the changed coordinates to one with their prescribed nonzero values, with exactly the same remaining coordinates. Their weights differ by \(|x|\ge2\). This statement and its adjoint give the required zero structure throughout the equal-weight blocks. It applies in any local dimension, including when the nonzero local labels differ across strings.

The diagonal part has the expansion
\[
 D_{a,d}^{\otimes n}(\rho_d)=Y+\frac aN(H_1-H_0)+R_d,\qquad
 \|R_d\|\le2 C_n u^2e,
\]
using (12), equal marginals and \(\|\rho_d-\rho_0\|_1=2e\). Consequently set
\[
 Z=Y+\frac aN(H_1-H_0),\qquad
 X=Z+W+R,\qquad
 \|R\|\le B_{n,d}u^2 e,\quad
 B_{n,d}=C_n(\sqrt{n(d-1)}+4). \tag{18}
\]
The only potentially troublesome \(O(u^2\sqrt e)\) term is \(W\), and we remove it by an explicit unitary conjugation on the *actual* output, preserving its spectrum.

Provided \(0<u\le1/[2(d-1)]\), both \(\alpha,\beta\ge1/(2d)\). Distinct weight levels of \(Y\), with diagonal entries \(y_w=\alpha^{n-w}\beta^w\), are separated by at least
\[
 |y_{w+1}-y_w|=u\alpha^{n-w-1}\beta^w
       \ge g_{n,d}u,\qquad g_{n,d}=(2d)^{-(n-1)}. \tag{19}
\]
There is no assumption of distinct eigenvalues inside a weight level. Define a matrix \(L\) in the product basis by
\[
 L_{xy}=
   \begin{cases}
    -W_{xy}/(y_{|y|}-y_{|x|}),&|x|\ne|y|,\\
    0,&|x|=|y|.
   \end{cases} \tag{20}
\]
It is skew-adjoint, because \(W\) is Hermitian and denominators are real antisymmetric, and satisfies the exact commutator identity \([L,Y]=-W\) by the already shown support property of \(W\). The operator norm has the bound
\[
 \|L\|\le\|L\|_{\rm F}
     \le (g_{n,d}u)^{-1}\|W\|_{\rm F}
     \le K_{n,d}u\sqrt e,\qquad
 K_{n,d}=2 C_n\sqrt N/g_{n,d}. \tag{21}
\]
This uses the full finite-dimensional Frobenius bound, not an unproved dimension-free norm of the inverse commutator.

The diagonal matrix \(H_1-H_0\) has norm at most \(d\delta\), since each local difference \(d(\rho_i-|0\rangle\langle0|)\) has norm \(ds_i\). Hence (17)–(18) yield
\[
 \|X-Y\|\le u\,d\delta/N+2C_nu^2\sqrt e+B_{n,d}u^2e
 \le M_{n,d}u(\delta+u\sqrt e),\quad
 M_{n,d}=d+2C_n+B_{n,d}. \tag{22}
\]
The spectral identity \([L,Y]=-W\) cancels the leading off-block term in the unitary conjugation
\[
 X'=e^LXe^{-L}=X+[L,X]
       +\int_0^1(1-s)e^{sL}[L,[L,X]]e^{-sL}\,ds .
\]
The integral has norm at most \(2\|L\|^2\|X\|\le2K_{n,d}^2u^2e\), since \(e^L\) is unitary and \(X\) a density operator. By (21)–(22),
\(\|[L,X-Y]\|\le2K_{n,d}M_{n,d}u^2(\delta\sqrt e+u e)
 \le4K_{n,d}M_{n,d}u^2\delta\).
Thus
\[
 \|X'-Z\|\le L_{n,d}u^2\delta,\qquad
 L_{n,d}=B_{n,d}+4K_{n,d}M_{n,d}+2K_{n,d}^2. \tag{23}
\]
Here \(X'\) is unitarily equivalent to \(X\); the remainder is proportional to the actual impurity uniformly even for arbitrarily small \(e,\delta\). No uncontrolled \(u^2\sqrt\delta\) term survives.

## 6. Exact diagonal comparison and explicit interval

The entries of \(Z\) from (18) are
\[
 Z_x=y_{|x|}+\frac aN(H_1-H_0)_x .
\]
Change one coordinate \(i\) of \(x\) from zero to a nonzero label \(j\), obtaining \(x'\). The two entries obey
\[
 Z_x-Z_{x'}=
 \frac{a}{d^{n-1}}
 \left[
 (1+(d-1)a)^{n-|x|-1}(1-a)^{|x|}
    -(s_i+\lambda_{ij})
 \right]. \tag{24}
\]
This follows by subtracting adjacent product-weight eigenvalues and the local diagonal correction \(d(-s_i-\lambda_{ij})\). If \(u\le1/[2n(d-1)]\), the product factor in the brackets is at least
\[
 (1-(d-1)u)^{n-1}\ge1-(n-1)(d-1)u>1/2
\]
by Bernoulli's inequality. The second term is at most \(2s_i\le2\delta\le1/2\). Thus (24) has the strict sign of \(a\). For positive sign, a maximizing \(k\)-set \(F\) for the diagonal matrix \(Z\) contains every zero-replacement predecessor of every selected string; for negative sign it contains all replacements of a zero coordinate by a nonzero label for each selected string. In both cases the required coordinate injection (7) holds, without needing any ordering among nonzero labels.

The same comparison as (8) gives the exact identity
\[
 \begin{split}
 K_k(Y)-K_k(Z)=&\ K_k(Y)-\sum_{x\in F}y_{|x|}\\
 &+\frac{ud}{N}\sum_i\sum_{j>0}
           \lambda_{ij}\,\varepsilon(c_{i0}(F)-c_{ij}(F)).
 \end{split} \tag{25}
\]
If \(F\) does not maximize for \(Y\), exchanging at least one selected worse weight with a missing better weight increases the sum by at least \(g_{n,d}u\) by (19), and the second term is nonnegative. If \(F\) does maximize for \(Y\), its tie structure is exactly the one in §3 for \(\varepsilon H_0\) (both order weight levels in the same direction). For middle cuts we proved there that the sum with the factor \(d\) is at least \(d\delta/2\). With \(\delta\le1/4\) we obtain uniformly
\[
 K_k(Y)-K_k(Z)\ge u\,g'_{n,d}\delta,\qquad
      g'_{n,d}=\min(g_{n,d},d/(2N)).
 \tag{26}
\]
Combining (23), (26) and the rank-\(k\) norm perturbation bound, for all middle cuts,
\[
 K_k(Y)-K_k(X)
 \ge u g'_{n,d}\delta-N L_{n,d}u^2\delta
 \ge \tfrac12u g'_{n,d}\delta
 \quad\text{if }u\le g'_{n,d}/(2N L_{n,d}). \tag{27}
\]

Combining all regimes, the following entirely explicit constants suffice:
\[
 \boxed{\displaystyle
 a_{n,d}=\min\left\{\frac1{d^2-1},\
                 \frac1{2n(d-1)},\
                 \frac{\gamma_{n,d}}{16N^2 C_n},\
                 \frac{g'_{n,d}}{2N L_{n,d}}\right\},\qquad
 \eta_{n,d}=\min\left\{\frac{\gamma_{n,d}}{2N},
                              \frac{g'_{n,d}}2\right\}.} \tag{28}
\]
All constants \(N,d,n,C_n,\gamma_{n,d},B_{n,d},g_{n,d},K_{n,d},M_{n,d},L_{n,d},g'_{n,d}\) are specified above and finite; both displayed constants are strictly positive. The first term of the radius guarantees CP for both signs. The second ensures all used weight-gap and coordinate monotonicity bounds. The third and fourth ensure respectively the away- and near-product comparison. In the applicable middle cuts, (14) and (27) give exactly (3). The remaining cuts have the unconditional bounds (4)–(5). At \(a=0\) all outputs are maximally mixed. If \(\delta=0\) for a pure input, all its one-body marginals are pure and it is a product (alternatively \(e\le\delta=0\) above); product outputs have precisely the reference spectrum by local covariance.

The proof so far was for pure inputs. All matrix Ky Fan functions are convex, so for any density matrix decomposed as a finite convex combination of pure states, each exact upper partial-sum bound transfers to its channel output. Output traces agree. This proves (2) for all states; the quantitative bound was only asserted on pure states.

For \(d=2\), the prior identity
\[
 D_{-u,2}^{\otimes n}(\rho)
 =\sigma_y^{\otimes n}D_{u,2}^{\otimes n}(\rho^T)\sigma_y^{\otimes n}
\]
(up to convention of the same harmless global conjugation) follows from \(\sigma_y X^T\sigma_y=(\operatorname{Tr}X)I-X\). This is the qubit specialization of the known transpose-reduction relation [1, Eq. (114), 5]. Global transpose preserves positivity and local marginal eigenvalues, and the positive and negative product reference spectra agree by exchanging the two single-qubit eigenvalues. The positive estimate (3) covers \(k=1,\ldots,N-1\) in this case; the identity gives the same for negative sign. Thus every nonproduct pure qubit state has a strict deficit in every nontrivial partial sum in this high-noise interval.

## 7. Relation to the full majorization problem

The uniform error at a nearly product state is the key issue that must be resolved before converting the linearized inequality into an actual nonzero parameter interval for all inputs. The exact weight structure of the principal coherences and the small unitary (20) give error \(O(u^2\delta)\), not \(O(u^2\sqrt{\delta})\). The Hamming tie-level counting shows why the first-order deficit remains comparable to \(\delta\) on the appropriate cuts, including every tied cut. The prior maximum-output-norm theorem is used only to cover the top repeated-eigenvalue block for negative multipliers; the positive lower block follows directly from positivity. The other cuts require the new argument.

This is an all-state all-dimension theorem at an explicit nonzero interval for every fixed blocklength. It does not give a lower bound on \(a_{n,d}\) independent of \(n\); the crude radius (28) decreases rapidly and is not claimed optimal. Therefore it does not prove exact majorization at one arbitrary physical noise parameter simultaneously for every tensor power. It is not a resolution of AIM #1040 as stated, but establishes its complete all-state assertion in a genuine two-sided neighborhood of the completely depolarizing channel for every fixed \(n,d\). The structured companion [2] treats arbitrary parameter in stabilizer and orthogonally decomposable input classes by a different mechanism.

The original primary source [1] is arXiv:2609.37240v2 (November 13, 2026), which retains the exact conjecture in the Introduction and Discussion. Its Theorem 4 is a shifted log-determinant comparison and its main all-input result is approximate majorization, not exact high-noise order. The two-copy and three-qubit exact cases have earlier stronger all-parameter results [3–5]. King's maximal norm theorem [6] and the known product output purity rigidity [7] are explicitly credited. The full manuscript source of Eriksson [5] was directly read for its exact scope; it does not give this fixed-power all-dimension high-noise theorem. Initial targeted current searches for high-noise exact output majorization found [1] and adjacent norm results but not the present parameter-region theorem. An exact integer diagnostic `DepolarizingHighNoise-DaryHammingTie-ExactIntegerDiagnostic-20270101.py` independently counts strict weight levels and the two-site incompatible tie subsets: PASS 60 weight/sign levels, 3,000 distinct-site incompatibility tests and 27,126 exhaustive partial-tie sets. It is a diagnostic only; §§3–6 prove all dimensions and tensor powers. The full proof was independently reconstructed in three cold mathematical reviews with no identified gap. Direct primary, current literature, and broad registry checks included the cited exact two-copy/three-qubit result; no matching all-state fixed-power high-noise theorem was identified. The known exact special cases are not claimed as new.

## References

[1] Z. Song, X. Wang, M. Tomamichel, K. Fang, *Approximate majorization and high-order capacity of quantum depolarizing channels*, [arXiv:2609.37240v2](https://arxiv.org/abs/2609.37240v2), November 13, 2026, Introduction Eq. (2), Theorem 4, Eq. (114), Discussion. AIM problem 1040 reproduces the full exact conjecture.

[2] *Exact depolarizing-output majorization for every stabilizer state and every orthogonally decomposable pure state*, companion, 2027; [immutable manuscript](https://github.com/blakestone-x/math/blob/7d9129260bdd0058f5dc6ae0c94aa93407cc8c6c/Quantum-Information/SongWangTomamichelFang-DepolarizingOutputMajorization-ExactStabilizerAllTensorPowers-OrthogonalTensorGHZ-FullCP-20270101/paper.pdf), full CP-range structured classes.

[3] A. Fujiwara, T. Hashizume, *Additivity of the capacity of depolarizing channels*, Phys. Lett. A 299, 469–475 (2002), [doi:10.1016/S0375-9601(02)00735-1](https://doi.org/10.1016/S0375-9601(02)00735-1). Earlier two-copy majorization.

[4] Z. Song, L. Chen, *A counterexample to the strong spin alignment conjecture*, J. Math. Phys. 67, 112202 (2026), three-qubit compatible alignment consequence (as directly discussed in [5]).

[5] L. Eriksson, *Exact Depolarizing Channel Output Majorization and Three-Qubit Spin Alignment*, December 17, 2026, [doi:10.5281/zenodo.25710135](https://doi.org/10.5281/zenodo.25710135), AIRR ARR-2026-154SP63TGV9F7VES v1, [full manuscript source](https://github.com/lluiseriksson/depolarizing-majorization-spin-alignment-lean4/blob/main/paper/main.tex). Exact two-copy full CP range and three-qubit full CP range, plus prior spin-alignment literature.

[6] C. King, *The capacity of the quantum depolarizing channel*, IEEE Trans. Inf. Theory 49, 221–229 (2003), [arXiv:quant-ph/0204172](https://arxiv.org/abs/quant-ph/0204172), Eq. (2) full CP multiplier range and Theorem 3 multiplicative maximal output Schatten \(p\)-norm; the \(p\to\infty\) consequence is used solely in (5).

[7] A. W. Harrow, A. Montanaro, *Testing product states, quantum Merlin-Arthur games and tensor optimization*, J. ACM 60 (2013), [arXiv:1001.0017](https://arxiv.org/abs/1001.0017), §6 product output purity and rigidity.


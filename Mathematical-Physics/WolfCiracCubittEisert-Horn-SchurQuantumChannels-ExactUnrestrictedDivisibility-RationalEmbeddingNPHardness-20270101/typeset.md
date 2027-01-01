# Markovian embedding remains NP-hard on real Schur channels, and arbitrary divisible paths do not enlarge the nonsingular Schur class

Blake Stone — 1 January 2027

## Abstract

We consider a quantum channel that preserves every computational-basis population and multiplies each coherence by one complex scalar. Even when the correlation matrix is real, strictly positive definite and has no zero entries, deciding whether the channel is the unit-time element of a Lindblad semigroup is NP-hard. The reduction is from PARTITION, uses rational input matrices of polynomial description length, and has an explicit positive feasibility margin in the underlying finite integer-branch Gram test. Moreover, for these channels allowing completely unrestricted time-dependent completely positive dynamics on the original system does not enlarge the class: a continuous completely positive divisible evolution exists if and only if a time-independent diagonal Lindblad generator exists. This equivalence also holds for the usual closure of arbitrarily fine channel products whenever the channel is invertible. We separately characterize singular endpoints of continuous divisible paths, using the connected components of the nonzero coherence graph. The proof uses the rigidity of perfect transmission of a complete orthogonal alphabet, the geometry of entrywise logarithms and a rank-one imaginary matrix completion encoding of PARTITION. Classical entrywise infinite-divisibility theory and established general-channel embedding complexity are expressly credited.

## 1. Statements and scope

For a Hermitian positive semidefinite matrix $C\in M_d(\mathbb C)$ with $C_{ii}=1$, put $\Phi_C(X)=C\circ X$, with entrywise multiplication in the displayed basis. This is a completely positive trace-preserving (CPTP) map: a Gram factorization of $C$ provides diagonal Kraus operators, and its Choi matrix on the span of $|ii\rangle$ is $C$ up to the chosen normalization. It is invertible on the full matrix space precisely when every entry of $C$ is nonzero. We call $C$ a correlation matrix.

We distinguish three notions.

1. A homogeneous embedding is $\Phi_C=e^{\mathcal L}$ for a finite-dimensional GKLS (Lindblad) generator on the same system, with no restriction on its form.
2. A continuous divisible path is a continuous family of CPTP maps $\Lambda_t$, $0\le t\le1$, $\Lambda_0=\mathrm{id}$ and $\Lambda_1=\Phi_C$, for which for every $s\le t$ there exists a CPTP propagator $V_{t,s}$ satisfying $\Lambda_t=V_{t,s}\Lambda_s$. Neither differentiability nor a continuous choice of propagators is assumed. This definition permits singular maps at finite time.
3. Infinitesimal divisibility in the closure sense of Wolf and Cirac [1, Definition 14] permits limits of channels admitting arbitrarily fine exact decompositions into CPTP factors near the identity. By their theorem on the structure of such maps, this is the closure of finite products of homogeneous Markovian channels. We will use only this closure consequence, not a compactness assertion for arbitrary paths at singular endpoints.

Let $C$ have no zero entries. A Hermitian logarithm lift means a Hermitian matrix $L$ with $L_{ii}=0$ and $e^{L_{ij}}=C_{ij}$ entrywise. Write $\mathbf1$ for the vector of ones. A Hermitian matrix is conditionally positive if $x^*Lx\ge0$ whenever $\mathbf1^*x=0$.

**Theorem 1 (unrestricted path rigidity).** For a correlation matrix with no zero entries, the following statements are equivalent:

(a) $\Phi_C$ has a homogeneous embedding;

(b) $\Phi_C$ has a continuous divisible path, allowing arbitrary non-Schur intermediate channels and arbitrary CPTP propagators on the same system;

(c) $\Phi_C$ is infinitesimally divisible in the closure sense;

(d) $C$ has a conditionally positive Hermitian logarithm lift.

Whenever the conditions hold, one can choose in (a) a diagonal Hamiltonian and diagonal Lindblad operators. This same generator yields a continuously differentiable path in (b).

In (d) one can equivalently first choose an anchor $0$, gauge the correlation matrix by a diagonal unitary to make all $C_{i0}$ positive real, and look for a positive semidefinite Hermitian matrix $G$ of size $d-1$ with

$$
 G_{ii}=-2\log|C_{i0}|,\qquad
 \Re G_{ij}=\log|C_{ij}|-\log|C_{i0}|-\log|C_{j0}|,
 \qquad
 \Im G_{ij}\equiv\arg C_{ij}\pmod {2\pi}.
 \tag{1}
$$

Here and below the phase on the right is the one after this anchor gauge. Each imaginary entry has only finitely many possibilities, because $|G_{ij}|^2\le G_{ii}G_{jj}$. If all entries of $C$ are positive real, the test is simply the conditionally positive real logarithm criterion: no integers are needed.

**Theorem 2 (singular continuous endpoints).** For arbitrary $C$, including zero entries, a continuous divisible path in the sense of 2 exists if and only if the relation $i\sim j$ defined by $C_{ij}\ne0$ is an equivalence relation and every diagonal correlation block has a conditionally positive Hermitian logarithm lift. Any such endpoint also belongs to the closure of homogeneous diagonal Markovian channels. No converse for the larger closure class at singular endpoints is required or claimed.

**Theorem 3 (complexity under severe restrictions).** Given an exactly specified rational real symmetric strictly positive definite correlation matrix $C$, all of whose entries are nonzero, deciding whether any of (a)–(d) holds is NP-hard under polynomial-time many-one reductions. One may impose additionally that all off-diagonal signs are positive except the edges of one star, whose center is not the anchor. Our construction has strictly positive feasible eigenvalue margin for the anchored Gram test on YES inputs, and a strict infeasibility margin for its finitely many integer branches on NO inputs. The margin can be bounded below by a rational of polynomial bit length in the PARTITION input. This is an exact rational-input hardness result; it is not a claim of strong NP-hardness, NP membership, or a dimension-independent diamond-norm promise gap.

The historical context is Wolf–Cirac's arbitrary-dimensional continuous evolution framework [1] and Cubitt–Eisert–Wolf's general embedding complexity theorem [2]. Classical Horn–Schoenberg theory already characterizes infinitely divisible entrywise positive correlation matrices [3]. The new statements here are the unrestricted-intermediate rigidity and the signed, rational, population-preserving NP-hardness construction. The latter does not follow merely by restricting an arbitrary-channel NP-hard decision problem to this special subclass. Existing results about arbitrary exact channel roots or specific indivisible rank-two Schur maps are different: root order sets allow a common repeated factor rather than arbitrary continuous completely positive dynamics, and individual nondivisibility examples do not classify the entire Schur class.

## 2. Logarithms and diagonal generators

First verify the finite branch test and the sufficiency statements directly.

For a logarithm lift $L$ with $L_{ii}=0$, set $G_{ij}=L_{ij}-L_{i0}-L_{0j}$ for $i,j\ne0$. For $z\in\mathbb C^{d-1}$, extend it by $x_0=-\sum_{i\ne0}z_i$. Then $x^*Lx=z^*Gz$. Consequently conditional positivity of $L$ is equivalent to positivity of this Gram matrix. A diagonal unitary conjugation of the output replaces $C_{ij}$ by $e^{i(\theta_i-\theta_j)}C_{ij}$; it replaces $L$ by its sum with $i(\theta_i-\theta_j)$, which is identically zero on the conditional quadratic form. We may thus gauge $C_{i0}$ positive. After adding a further imaginary coboundary with phases multiples of $2\pi$, choose $L_{i0}=\log C_{i0}$, real. Formula (1) follows, and conversely any $G$ satisfying (1) defines a conditionally positive lift.

For completeness, positivity of $G$ provides vectors $v_i$ with $G_{ij}=\langle v_j,v_i\rangle$, where the convention is linear in $v_i$; put $v_0=0$. For the un-gauged lift there exist real $h_i$ such that

$$
 L_{ij}=\langle v_j,v_i\rangle-\frac12(\|v_i\|^2+\|v_j\|^2)+i(h_j-h_i).
 \tag{2}
$$

Indeed the real part of $L_{i0}$ is $-\|v_i\|^2/2$, and its imaginary part is a coboundary. Choose diagonal Lindblad operators $D_a$ with coordinate $i$ equal to the $a$-th component of $v_i$ and diagonal Hamiltonian with entries $h_i$. Their generator

$$
 \mathcal L(X)=-i[H,X]+\sum_a(D_aXD_a^*-\tfrac12D_a^*D_aX-\tfrac12XD_a^*D_a)
$$

acts diagonally on matrix units by $\mathcal L(E_{ij})=L_{ij}E_{ij}$. Hence $e^{t\mathcal L}=\Phi_{\exp^\circ(tL)}$ for every $t\ge0$. This proves (d)$\Rightarrow$(a) and all the obvious implications into (b),(c). It also proves the classical sufficiency of the conditional entrywise logarithm criterion without invoking abstract infinite-divisibility theory. The finite bound on imaginary branches follows from the $2\times2$ principal minors of $G$. If $C$ is real positive, $G$ may be replaced by $\Re G=(G+\bar G)/2$, positive semidefinite, with exactly the same real part and with zero imaginary phase; there is no branch obstruction. The signed case is quite different.

## 3. Every divisible endpoint preserving a complete classical alphabet has Schur evolution in a moving basis

Let $P_i=|i\rangle\langle i|$. Suppose a continuous divisible path ends at a Schur channel. Since $\Phi_C(P_i)=P_i$, contractivity of trace distance under the propagator $V_{1,t}$ implies

$$
 2=\|P_i-P_j\|_1\le\|\Lambda_t(P_i)-\Lambda_t(P_j)\|_1\le2\quad(i\ne j).
 \tag{3}
$$

Two density matrices have trace distance 2 if and only if their supports are orthogonal. There are exactly $d$ nonzero states on a $d$-dimensional output, so all their supports are one dimensional. We have therefore obtained continuous pairwise orthogonal rank-one projections $\Lambda_t(P_i)$. They admit continuous orthonormal frame vectors $u_i(t)$, with $u_i(0)=|i\rangle$: subdivide the compact interval so that each projection varies in operator norm by less than $1/2$, and on each subinterval normalize its projection of the previously chosen initial vector. Orthogonality is automatic. At $t=1$ each vector differs from $|i\rangle$ only by phase, so multiplying each frame column by a continuous scalar phase equal to one at zero lets us impose $U_0=U_1=I$, where $U_t$ is the unitary with these columns.

The moving-basis channel $\Psi_t=\operatorname{Ad}_{U_t^*}\Lambda_t$ fixes all $P_i$. Any CPTP map fixing them has diagonal Kraus operators: for each $i$ the positive sum $\sum_a K_aP_iK_a^*=P_i$ forces $K_a|i\rangle$ into the line $\mathbb C|i\rangle$. Thus $\Psi_t=\Phi_{C(t)}$ for a continuous correlation matrix path, $C(0)=\mathbf1\mathbf1^*$, $C(1)=C$.

Moreover for any $s\le t$, the transformed propagator $\operatorname{Ad}_{U_t^*}V_{t,s}\operatorname{Ad}_{U_s}$ fixes every $P_i$ by its action on $\Psi_s(P_i)=P_i$. It too is Schur, say with correlation matrix $D(t,s)$. Thus

$$
 C(t)=D(t,s)\circ C(s),\qquad D(t,s)\succeq0,\quad D_{ii}(t,s)=1.
 \tag{4}
$$

No invertibility or regularity of the original propagators has entered. This is why arbitrary intermediate quantum control does not evade the logarithm test, provided the final channel preserves the complete classical alphabet in the system of the same dimension. The dimension is important: an ancilla carried through the evolution could store extra information, and is not part of this theorem.

If every entry of the final $C$ is nonzero, the magnitudes $|C_{ij}(t)|$ are nonincreasing by (4), with a strictly positive lower bound. In particular $D_{ij}(t,s)=C_{ij}(t)/C_{ij}(s)$ is unique and tends uniformly to 1 as $|t-s|\to0$.

We now prove the logarithm assertion without assuming differentiability or bounded variation of the original phase. Anchor 0 and choose a continuous real argument of each nonvanishing $C_{i0}(t)$ on the interval, initially zero. Conjugate the moving frame by these scalar phases so that the anchor entries become positive real throughout. This may change the final endpoint by a diagonal gauge only, which does not affect conditional positivity by Section 2. In this gauge the increment matrix in (4) has real nonnegative anchor entries $D_{i0}$, and the same ratio formula.

Let $a_i=D_{i0}\in[0,1]$. A Gram representation of $D$ by unit vectors, decomposed into the anchor direction and its perpendicular complement, yields

$$
 |1-D_{ij}|
 \le 1-a_ia_j+\sqrt{(1-a_i^2)(1-a_j^2)}
 \le 2[(1-a_i)+(1-a_j)].
 \tag{5}
$$

For any partition $0=t_0<\dots<t_m=1$ write $D_k=D(t_k,t_{k-1})$ in this gauge. The sum over all intervals of $1-a_i$ is bounded by

$$
 \sum_k(1-a_{i,k})\le\sum_k-\log a_{i,k}
       =-\log|C_{i0}(1)|<\infty.
 \tag{6}
$$

This is independent of the partition; (5) implies the same bound for the sum of the largest entrywise deviation of $D_k$ from 1.

Choose partitions with mesh tending to zero. On sufficiently fine partitions the principal logarithms $\ell_k$ of the entries of $D_k$ are Hermitian lifts with zero diagonal, since every entry is close to 1. Uniformly,

$$
 \max_{ij}|(\ell_k)_{ij}-(D_{k,ij}-1)|
             \le c\max_{ij}|D_{k,ij}-1|^2.
 \tag{7}
$$

The sum of the right sides tends to 0 by (5),(6) and the maximum deviation tending to zero. The sums of $\ell_k$ remain bounded entrywise by the same two estimates. Their entrywise exponential equals the final anchored $C$, by (4), regardless of phase branch choices. Passing to a convergent subsequence gives a Hermitian lift $L$ of this endpoint. Since for every $x$ with $\mathbf1^*x=0$ we have $x^*(D_k-\mathbf1\mathbf1^*)x\ge0$, (7) gives $x^*Lx\ge0$. Undo the diagonal gauge to prove (b)$\Rightarrow$(d).

In particular, this proof applies to arbitrary continuous CP-divisible paths, not just solutions of bounded time-local master equations. It also avoids assigning a total variation to an arbitrary initial Hamiltonian phase path; only the anchored dissipative deviations in (6) need have finite total variation.

## 4. Closure of arbitrarily fine products: the invertible case

We include the following compactness argument because a closure of time-dependent embeddings need not, just by definition, have an exact continuous divisible path. The important assumption here is invertibility of the target superoperator.

Suppose invertible CPTP $\Phi$ is a limit of products of homogeneous Lindblad channels $\Phi^{(n)}=\prod_{j=1}^{m_n}e^{\mathcal L_{n,j}}$. This is the approximating form supplied by Wolf–Cirac [1, Theorem 16] for any infinitesimally divisible channel in their closure sense. Conversely products of this form are certainly infinitesimally divisible themselves, by slicing each exponential into sufficiently small equal time steps.

Write every $\mathcal L_{n,j}$ as Hamiltonian plus dissipator with traceless Lindblad operators. Such a representation is always possible by subtracting $\operatorname{tr}D_a/d$ from each Lindblad operator and incorporating the resulting cross terms into the Hamiltonian commutator. With finitely many Lindblad operators $D_a$, the dissipator $\mathcal D$ satisfies

$$
 \operatorname{Tr}_{\mathrm{super}}\mathcal D=-d\sum_a\|D_a\|_{\rm HS}^2,\qquad
 \|\mathcal D\|_{\mathrm{HS}\to\mathrm{HS}}\le2\sum_a\|D_a\|_{\rm HS}^2.
 \tag{8}
$$

For the first identity use $\operatorname{Tr}_{\mathrm{super}}(X\mapsto AXB)=\operatorname{tr}A\,\operatorname{tr}B$; the Hamiltonian commutator has supertrace zero. For the norm bound use $\|D_a\|_{\rm op}^2\le\|D_a\|_{\rm HS}^2$ in each of the three terms. These facts are independent of the choice of normalized matrix-unit basis.

View each product as a piecewise constant generator path over intervals of length one. Remove the Hamiltonian by interaction picture: if $U(t)$ solves the piecewise Hamiltonian ODE, the new generator is the dissipator conjugated by $\operatorname{Ad}_{U(t)}$. Conjugation preserves the supertrace and the Hilbert–Schmidt norm; at each time it remains a GKLS generator, hence gives CPTP propagators. These assertions also follow by piecewise approximation of the time-continuous generator and finite-dimensional ODE stability.

The total integrated dissipator norm is bounded by

$$
 \frac2d\int -\operatorname{Tr}_{\mathrm{super}}\mathcal D(t)\,dt
 =\frac2d(-\log\det\Phi^{(n)}).
 \tag{9}
$$

Here determinants are positive for products of exponentials, and $\det\Phi>0$ since it is their nonzero limit. The right sides are uniformly finite. Every CPTP map has Hilbert–Schmidt operator norm at most a dimension-dependent constant, by finite-dimensional compactness. The interaction-picture channel path is therefore Lipschitz when parametrized by its accumulated dissipator norm bound in (8); zero-length intervals are constant and can be deleted. Place all paths on the same fixed compact clock interval by continuing them constantly after their individual final accumulated times. This gives a family of uniformly Lipschitz channel-valued paths, all starting at the identity.

Arzelà–Ascoli gives a uniformly convergent subsequence. For any fixed $s\le t$, compactness of CPTP propagators for the approximating path gives a subsequential limiting propagator with the same factorization for the limiting pair. The definition of continuous divisible path only requires existence for each pair, so this is sufficient. Along another subsequence the removed final unitaries converge to a unitary $U$. The endpoint of the limiting path is $\operatorname{Ad}_{U^*}\Phi$. Appending a continuous unitary path from $I$ to $U$ on a second time interval gives a continuous divisible path ending at $\Phi$ (concatenation preserves factorization). Rescale to unit time.

Applied to $\Phi=\Phi_C$ with no zero entries, this proves (c)$\Rightarrow$(b) and finishes Theorem 1. It does not need a bound on the number of dissipative steps or a global bound on their Hamiltonian parts, and it is valid for arbitrary invertible channels as the compactness assertion used here. We do not extrapolate (9) to singular limits, where the determinant cost can diverge.

## 5. The singular support condition for actual continuous paths

Use the moving-frame reduction (3),(4), which also applies when the endpoint has zero entries. The nonzero relation is symmetric and reflexive. We show it is transitive.

Suppose $C_{ij}(1)$ and $C_{jk}(1)$ are nonzero. If $C_{ik}(1)=0$, let $t_*>0$ be the first zero of $C_{ik}(t)$; such a first zero exists by continuity and the initial value 1. The other two entries are uniformly bounded away from zero for every $t$, by monotonicity. For each $s<t_*$ the full three-index restriction is nonvanishing up to time $s$. Apply the argument of Section 3 just to this three-dimensional correlation matrix path and its principal propagator matrices. Its conditional logarithm Gram provides the Euclidean-distance interpretation

$$
 \sqrt{-2\log|C_{ab}(s)|}=\|v_a-v_b\|
$$

for the three indices, by (2), which applies to the real part regardless of phases. The triangle inequality supplies a uniform upper bound for the $ik$ distance from the bounded $ij,jk$ distances. As $s\uparrow t_*$ this contradicts $C_{ik}(s)\to0$. Thus the nonzero graph consists of disjoint complete components.

Restrict (4) to one component. All final entries there are nonzero; Section 3 gives a conditionally positive lift of its terminal block. This proves necessity in Theorem 2.

Conversely, choose a diagonal Markovian path within each component from its lift, using (2) separately. A single diagonal Lindblad generator on the whole space extends these generators: take the direct sum of the Gram-vector spaces for the different components, with each index assigned its own block vector and all unused components zero, and choose the individual diagonal Hamiltonian values. This preserves the chosen block dynamics and yields some globally nonzero correlations for finite time. Independently multiply its correlation matrix by the block-dephasing matrix which is 1 within every component and $e^{-g(t)}$ between components, where $g(t)=t/(1-t)$ for $t<1$ and $e^{-g(1)}=0$. This block-dephasing matrix is a correlation matrix, since it is a convex combination of the all-ones matrix and the block indicator matrix. Its increments use factor $e^{-(g(t)-g(s))}$ for $t<1$, and at $t=1$ use zero between blocks. They are all correlation matrices. The product is a continuous divisible path with terminal block matrix $C$. Alternatively let $g(1)=M$ in a homogeneous generator by adding the block-dephasing generator of rate $M$ for the whole unit interval. The resulting homogeneous diagonal channels converge to $C$ as $M\to\infty$. This proves all statements of Theorem 2.

## 6. NP-hardness of the exact real rational Schur embedding test

### 6.1. PARTITION and padding

We reduce the usual binary-encoded PARTITION problem: given positive integers $a_1,\dots,a_m$, decide if there are signs $s_j\in\{-1,1\}$ with $\sum_j a_js_j=0$. This is the classical NP-complete problem [4]. We use a padding which preserves the answer and gives uniform control of correlations below.

Let $M=1+\sum_j a_j$ and append an even number of copies of $M$ large enough that the resulting list $w=(w_1,\dots,w_n)^T$ has $n\ge100$ and at least two appended copies. One can take exactly 100 copies. Then $w_j>0$ and

$$
 \|w\|^2\ge 2\max_j w_j^2,\qquad
 \sum_j w_j s_j=0\quad\Longleftrightarrow\quad
 \text{the original PARTITION has a solution},
 \tag{10}
$$

where the second equivalence concerns existence of signs. Indeed if the sum on the appended positions is nonzero, its absolute value is at least $2M$ because their number is even; this exceeds the sum of all original weights. The appended signs must cancel, and they can always be chosen to do so. Both $n$ and the binary description lengths of the weights are polynomial in the original input size.

We now specify an auxiliary real positive definite Gram matrix on one special coordinate $\star$ and $n$ item coordinates. In addition the eventual correlation matrix has one anchor coordinate 0, distinct from them, so dimension $d=n+2$. Let $m_0>0$ be a rational number computed so that

$$
 (n+\tfrac12)\pi^2<m_0^2<(n+\tfrac32)\pi^2.
 \tag{11}
$$

Such a rational with polynomial bit length and a polynomial-time construction is obtained, for example, by approximating $\pi\sqrt{n+1}$ to absolute error less than $1/(100n)$ with rational arithmetic. The elementary estimates $3<\pi<4$ and $n\ge100$ show the error suffices. Put

$$
 e=\frac1{100m_0\|w\|^2},\qquad
 P=I_n-\frac{ww^T}{\|w\|^2},\qquad
 R=\begin{pmatrix}m_0&0\\0&m_0P+e I_n\end{pmatrix}.
 \tag{12}
$$

These are exactly rational. All eigenvalues of $R$ are between $e$ and $m_0+e$. Prescribe signs $b_{\star j}=b_{j\star}=-1$ for every item $j$; all other signs off the diagonal, including all anchor entries, are $+1$. In this section $b_{ij}$ denotes these signs only, not a logarithm lift.

Define a real (in general nonrational) reference correlation matrix $C^*$ by

$$
 C^*_{ii}=1,\quad C^*_{i0}=C^*_{0i}=\exp(-R_{ii}/2)\quad(i\ne0),\quad
 C^*_{ij}=b_{ij}\exp\left(R_{ij}-\frac{R_{ii}+R_{jj}}2\right)
        \quad(i,j\ne0,\ i\ne j).
 \tag{13}
$$

At this stage it is vital to check that $C^*$ is a valid correlation matrix even on a NO instance.

### 6.2. Strict correlation positivity independent of the signs

From (10), every item diagonal $R_{jj}\ge m_0/2+e$, and the special diagonal is $m_0$. Thus each anchor magnitude is at most $e^{-m_0/4}$. Between two distinct items, $R_{ij}=-m_0w_iw_j/\|w\|^2\le0$ and both diagonals at least $m_0/2$, so their magnitude is at most $e^{-m_0/2}$. Between special and item the off-diagonal entry of $R$ is zero and the mean of the two diagonals is at least $3m_0/4$, giving at most $e^{-3m_0/4}$. All off-diagonal magnitudes are therefore at most $e^{-m_0/4}$.

For $n\ge100$, $m_0>3\sqrt n$ by (11). The function $(n+1)e^{-3\sqrt n/4}$ decreases for $n\ge100$ and at 100 is less than $1/8$. Indeed its logarithmic derivative is $1/(n+1)-3/(8\sqrt n)<0$ on that range, and $101e^{-7.5}<1/8$. Hence every off-diagonal absolute row sum is less than $1/8$. Gershgorin's estimate gives $C^*\succ(7/8)I$ irrespective of whether any partition exists. Also all magnitudes are bounded below by $\exp(-2(m_0+e))$ since $|R_{ij}|\le m_0+e$ and each diagonal is bounded above by $m_0+e$; this lower bound will make rational rounding efficient.

### 6.3. Exact integer-branch feasibility before and after rounding

The anchor of (13) is positive real. Its anchored logarithm Gram candidates have the form $R+iS$, where $S$ is real skew symmetric and the special row entries satisfy $S_{\star j}\in\pi(2\mathbb Z+1)$; all other off-diagonal entries of $S$ are in $2\pi\mathbb Z$. We prove the same characterization of feasibility for every real symmetric matrix $\widetilde R$ with

$$
 \|\widetilde R-R\|_{\rm op}\le e/4.
 \tag{14}
$$

This will cover rational approximation of $C^*$.

If $\widetilde R+iS\succeq0$, write $z=(S_{\star1},\dots,S_{\star n})^T$ for the real special-row vector. For any real vector $x$ in the item block, positive semidefiniteness applied to the two-dimensional restriction spanned by the special basis vector and $(0,x)$ gives

$$
 |(\widetilde R_{\star,\mathrm{items}}+iz^T)x|^2
 \le\widetilde R_{\star\star}\, x^T\widetilde R_{\rm items,items}x .
 \tag{15}
$$

The imaginary item-item terms vanish in a real quadratic form, and the modulus squared on the left dominates $(z^Tx)^2$; this is why arbitrary phases on the other items cannot avoid the reduction. From (12),(14), testing $x=z$ in (15) yields

$$
 \|z\|^2\le (m_0+e/4)(m_0+5e/4)<(n+2)\pi^2.
 \tag{16}
$$

The last inequality uses (11), $m_0 e=1/(100\|w\|^2)\le1/100$, and $e<1$. Each of the $n$ entries is an odd multiple of $\pi$, and one of magnitude at least $3\pi$ would give $\|z\|^2\ge(n+8)\pi^2$. Hence every entry is exactly $\pi s_j$ with $s_j=\pm1$.

Next test $x=w$ in (15). Since $Pw=0$,

$$
 \pi^2\left(\sum_j s_jw_j\right)^2
 \le (m_0+e/4)(5e/4)\|w\|^2
 =\tfrac1{80}(1+e/(4m_0))<1.
 \tag{17}
$$

The weighted sign sum is an integer, so it must vanish. Equations (10),(17) show that feasible Gram branches imply a YES instance of the original PARTITION. This necessity proof is insensitive to all possible values of the other integer phase branches.

Conversely, if signs $s\in\{\pm1\}^n$ have $s^Tw=0$, choose the special row $z=\pi s$ and all item-item entries of $S$ equal to zero. On the real line spanned by $w$ in the item space, the Hermitian matrix $R+iS$ has eigenvalue $e$. On the orthogonal complement of $w$ in the items, together with the special coordinate, the diagonal blocks are $m_0$ and $(m_0+e)I$; the imaginary cross block has norm $\pi\sqrt n$. Thus the minimum eigenvalue on this subspace is at least $m_0-\pi\sqrt n$. By (11),

$$
 m_0-\pi\sqrt n>\frac{\pi^2/2}{m_0+\pi\sqrt n}>
 \frac1{10\sqrt n}>e.
 \tag{18}
$$

The middle bound follows from $m_0<4\sqrt{n+3/2}<5\sqrt n$ and $\pi\sqrt n<4\sqrt n$; the last follows from $\|w\|^2\ge n$ and $m_0>3\sqrt n$. Consequently $R+iS\succeq eI$ and by (14) $\widetilde R+iS\succeq(3e/4)I$. This establishes robust equivalence, even though some branch phases are exactly at the principal-logarithm sign ambiguity.

There is also an explicit quantitative NO separation in eigenvalue form. If $\widetilde R+iS$ were bounded below by $-e/4$ rather than positive semidefinite, then $R'=\widetilde R+(e/4)I$ has $\|R'-R\|_{\rm op}\le e/2$. The same estimates (16),(17), with $e/2$ instead of $e/4$, still hold (the product in (16) is $(m_0+e/2)(m_0+3e/2)$ and in (17) it is $(m_0+e/2)(3e/2)\|w\|^2<1$). They again imply a partition. Thus on NO instances every Gram branch has minimum eigenvalue less than $-e/4$. On YES instances at least one branch has minimum eigenvalue at least $3e/4$. The explicit gap is not necessarily inverse-polynomial as a real number in the input bit count, but its negative logarithm is polynomial, exactly what rational precision requires.

### 6.4. Polynomial-time rational correlation output

It remains to produce actual rational input $C$, not a formula involving an exact real exponential.

For each off-diagonal magnitude $|C_{ij}^*|$, pick a positive rational approximation with the prescribed sign and relative error at most

$$
 \rho=\frac{e}{100(n+1)}.
 \tag{19}
$$

Maintain exact symmetry and set $C_{ii}=1$ exactly. The lower bound on magnitudes from Section 6.2 and $m_0=O(\sqrt n)$ show that it suffices to approximate each exponential to absolute error

$$
 \exp(-2(m_0+e))\,\frac{e}{100(n+1)}.
$$

The number of binary digits needed is $O(\sqrt n+\log\|w\|+\log n)$, polynomial in the PARTITION description. This precision can be achieved by elementary rational arithmetic in polynomial time: approximate $e^x$ for a rational $x$ of magnitude $O(\sqrt n)$ by its Taylor polynomial after scaling $x$ by an integer power of two to $[-1,1]$, use the alternating or absolute exponential remainder bound, then square the rational approximation the corresponding logarithmic number of times while rounding with guard digits. Equivalently the direct Taylor series with $O(\sqrt n+\log(1/\rho))$ terms and suitable guard digits suffices by the factorial remainder; intermediate numerator and denominator lengths remain polynomial. No oracle for arbitrary reals is required. The same standard rational arithmetic supplies (11), e.g. through a Machin arctangent expansion for $\pi$ and bisection for the square root.

By (19) the absolute log error in any magnitude is at most $2\rho$. Reconstruct the anchored real Gram matrix $\widetilde R$ from (1) using these rational $C$. Every entry off the diagonal differs from its reference $R$ value by at most $6\rho$ and every diagonal by at most $4\rho$. The operator norm difference is at most $(n+1)6\rho<e/4$, by the maximum row-sum bound. Thus (14) holds. There has been no phase rounding: all entries are real of exactly prescribed nonzero sign and all anchor entries are exactly positive. The correlation remains strictly positive definite, since its off-diagonal absolute row sums are less than $(1+\rho)/8<1/4$. All output rational entries have polynomial-length binary representations.

We have constructed in polynomial time a rational real strictly positive definite correlation matrix with no zero entries such that its Gram-branch feasibility is equivalent to the original PARTITION answer, with the stated margins. By Theorem 1 this is equivalently unrestricted homogeneous Lindblad embedding, unrestricted continuous CP-divisible embedding, or infinitesimal divisibility in the closure sense. That proves Theorem 3.

## 7. Some consequences and limitations

1. For a nonsingular Schur endpoint preserving the complete classical alphabet, population transfer or coherent rotations during a time-dependent Markovian implementation are not a way around the logarithmic phase constraints at the endpoint. In the moving orthonormal frame all propagators are Schur. The endpoint always admits a time-independent diagonal implementation whenever it admits any continuous CP-divisible implementation on the same system.

2. The obstruction can be purely in the signs. In the reduction, the unsigned matrix obtained by replacing all entries by their magnitudes always satisfies the logarithm criterion: its anchored Gram is $\widetilde R$, which is positive definite by (12),(14). Only the signed star entries distinguish YES and NO. Thus entrywise attenuations may be fully compatible with Gaussian-style Euclidean dephasing geometry while the accumulated phase constraints have computationally hard consistency.

3. The obstruction is not a search over arbitrary matrix logarithms of a superoperator with degenerate eigenvalues. Our unrestricted-path theorem eliminates that issue even for degenerate Schur spectra: the only necessary combinatorial variables are the scalar phase branches in (1). This gives a finite exact mathematical feasibility characterization; for exact arbitrary rational inputs at the boundary, we make no claim that transcendental comparisons or NP membership are settled.

4. The full-rank correlation condition $C\succ0$ in the complexity construction is separate from invertibility of the channel, which is here guaranteed by nonzero entries. Both conditions hold. The theorem does not depend on any semiclassical or asymptotic approximation, and it does not address non-Markovian dynamics with hidden extra dimensions, approximate divisibility over an enlarged system, or the complexity of arbitrary singular targets.

5. In the positive-real subcase no sign phase search is needed, and the familiar entrywise logarithm conditional-positivity test suffices. This is not a claim of a novel Schoenberg theorem; the new complexity is driven by real negative correlations.

## 8. Inverse-polynomial branch gap via exact-one-of-three satisfiability

The PARTITION construction is already enough for exact rational-input NP-hardness. This section strengthens its numerical margin to an inverse polynomial in the dimension, in the anchored logarithm Gram test rather than in a distance between physical channels.

**Theorem 4.** The reduction in Theorem 3 may be chosen so that on YES instances at least one Gram branch in (1) has minimum eigenvalue at least $1/(3000d)$, and on NO instances every branch has minimum eigenvalue less than $-1/(3000d)$. All correlation output entries are real nonzero rationals of polynomial bit length; all off-diagonal entries are positive except the star from the special index to the item indices, as before. In particular the promise problem of feasibility of (1), restricted to valid real rational correlation inputs with this inverse-polynomial YES/NO margin, is NP-hard. No assertion about inverse-polynomial absolute channel-distance separation is made.

### 8.1. Clause constraints as a nullspace

Use Schaefer's exactly-one-of-three satisfiability problem [6]: each constraint is the relation $\{(1,0,0),(0,1,0),(0,0,1)\}$ on three Boolean variables, and all variables occur positively. Its NP-completeness is a classical exact result. Repeated variables within a constraint, if allowed, do not affect the construction below; the row norm bound is given accordingly.

Introduce one reference sign coordinate $s_{\rm ref}$ in addition to one sign coordinate for every variable. A clause on variables $i,j,k$ is encoded by

$$
 s_i+s_j+s_k+s_{\rm ref}=0,\qquad s_\ell\in\{-1,1\}.
 \tag{20}
$$

These homogeneous sign equations have a solution if and only if the Boolean instance is satisfiable: multiply all signs by the reference sign to arrange $s_{\rm ref}=1$, and represent TRUE by $+1$ and FALSE by $-1$. Equation (20) then says exactly one of the three occurrences is TRUE. Conversely any satisfying assignment gives a solution with reference sign 1. Pad with unused sign coordinates, which can be arbitrary and do not change feasibility, until the total number $n$ of item coordinates, including the reference, is at least 1024. Let $A$ be the integer matrix of clause rows. Every row $a$ has $\|a\|^2\le10$, since it is the sum of a reference unit vector and at most three variable unit vectors, which can coincide. In fact with distinct variables the squared norm is 4. The reference is never a formula variable.

Let $P$ be the real orthogonal projection onto $\ker A$. It is exactly rational and has a polynomial-time rational representation: choose a maximal independent set of rows of $A$ by rational Gaussian elimination, forming the full row rank matrix $B$. Then $P=I-B^T(BB^T)^{-1}B$ (and $P=I$ if there are no rows). The entries of $BB^T$ are integers of magnitude at most 10. Its nonsingular determinant and all adjugate entries have binary length polynomial in $n$ by Hadamard's determinant bound; intermediate rational elimination can use fraction-free elimination or exact determinant numerators and denominators. Thus computing the entire projection takes polynomially many bit operations and yields polynomial-length rational entries. We need no nonzero lower bound on individual projection diagonals.

Choose the rational $m_0$ by (11) and now put

$$
 e=\frac1{100m_0},\qquad
 R=\begin{pmatrix}m_0&0\\0&m_0P+eI_n\end{pmatrix}.
 \tag{21}
$$

Retain the same anchor, special index, sign star, and definition (13) of $C^*$. Its magnitudes are again all at least $\exp[-2(m_0+e)]$. Unlike Section 6, we cannot use item diagonal lower bounds from (10); a different positivity argument is needed.

### 8.2. All reference matrices are strictly positive definite

First consider only the anchor and all $n$ item coordinates, not the special coordinate. Their correlations are positive and are generated by the real Gram matrix $G=m_0P+eI_n$ relative to the anchor. Set

$$
 \delta=\frac{e}{2(n+1)},\qquad G_0=G-\delta(I_n+\mathbf1\mathbf1^T)\succeq(e/2)I_n.
 \tag{22}
$$

Indeed $\|I_n+\mathbf1\mathbf1^T\|_{\rm op}=n+1$. The real Gram matrix $G_0$ defines a positive semidefinite Gaussian correlation matrix $K$ on the anchor and items, by formula (2) with zero phases and real Gram vectors. Equivalently this follows from the diagonal Lindblad construction in Section 2.

The removed real anchored Gram $\delta(I_n+\mathbf1\mathbf1^T)$ comes from assigning an orthogonal vector of squared length $\delta$ to each of the $n+1$ labels, including the anchor, and taking differences relative to the anchor. Its Gaussian correlation has every off-diagonal value $e^{-\delta}$ and every diagonal one. Since Gaussian exponents add, the actual unsigned anchor/item correlation block in $C^*$ is

$$
 C_{\rm base}=(1-e^{-\delta})I_{n+1}+e^{-\delta}K\succeq(\delta/2)I_{n+1},
 \tag{23}
$$

where $1-e^{-\delta}\ge\delta/2$ for $0<\delta<1$. This works even if some projection diagonals are zero.

Add the special coordinate, of diagonal 1. Its correlations with the base are $e^{-m_0/2}$ to the anchor and $-\exp[-(m_0+G_{jj})/2]$ to each item; thus the vector $c$ of those entries satisfies $\|c\|\le\sqrt{n+1}e^{-m_0/2}$. This is smaller than $\delta/4$ for every $n\ge1024$. For an explicit check use $3\sqrt n<m_0<5\sqrt n$ and $\delta=e/[2(n+1)]$, so $\delta/4>1/[4000\sqrt n(n+1)]$. The function $4000\sqrt n(n+1)^{3/2}e^{-3\sqrt n/2}$ is decreasing on $n\ge1024$ by its logarithmic derivative and at 1024 is less than one (for instance $\sqrt{1024}=32$, $1025<2048$, and $e^{48}>2^{48}$ already suffice). Adding this off-diagonal vector to the block diagonal matrix with special diagonal 1 changes operator norm by exactly $\|c\|$. Therefore

$$
 C^*\succeq(\delta/4)I_d
 \tag{24}
$$

for every input, whether or not its clause system is satisfiable. The star signs do not compromise validity of the correlation input.

### 8.3. Quantitative feasibility

Again consider every branch with $\|\widetilde R-R\|_{\rm op}\le e/4$ and the special row $z_j\in\pi(2\mathbb Z+1)$. The norm estimate (16) holds with the new $R,e$ because $P$ is an orthogonal projection and $m_0e=1/100$. Thus positivity forces every $z_j=\pi s_j$ for signs $s_j$.

For every clause row $a$ we have $Pa=0$. Applying (15) with $x=a$ gives

$$
 \pi^2(s^Ta)^2\le(m_0+e/4)(5e/4)\|a\|^2
 \le \tfrac18(1+e/(4m_0))<1.
 \tag{25}
$$

Integrality gives $s^Ta=0$ for every row. Therefore feasible branches imply satisfiability. Conversely a satisfying sign vector has $Ps=s$, so the same choice $z=\pi s$ and zero imaginary item-item entries yields minimum eigenvalue at least $e$ for the unrounded Gram, exactly as in (18): on the complement of $\ker A$ in the item space the eigenvalue is $e$, and on the kernel together with the special index use the cross norm $\pi\sqrt n$. Since $m_0-\pi\sqrt n>1/(10\sqrt n)>e$, perturbing by at most $e/4$ gives minimum eigenvalue at least $3e/4$.

On NO instances if any branch had minimum eigenvalue at least $-e/4$, then adding $eI/4$ changes the real Gram by at most $e/2$ from $R$. The norm forcing of $\pm\pi$ remains valid as in Section 6.3, and the clause test would give $(m_0+e/2)(3e/2)\|a\|^2\le(3/20)(1+e/(2m_0))<1$, again a contradiction. Thus every branch has minimum eigenvalue strictly below $-e/4$. Since $e=1/(100m_0)>1/(500\sqrt n)$, the gap magnitude $e/4$ is greater than $1/(2000\sqrt n)>1/(3000d)$. All constants are independent of clause count and satisfiability.

### 8.4. Rounding into real rational correlation matrices

Use the exact same polynomial-precision exponent approximation as Section 6.4, but now require relative error at most

$$
 \rho=\frac{e}{100(n+1)^2}.
 \tag{26}
$$

This leaves all phases exactly fixed, and the anchored real Gram perturbation has norm at most $6(n+1)\rho<e/4$. Since $C^*$ is a correlation matrix, its entry magnitudes are at most 1, so the absolute row-sum difference of the rounded matrix from $C^*$ is at most $(n+1)\rho=e/[100(n+1)]<\delta/8$. Positivity (24) is preserved, indeed $C\succeq(\delta/8)I_d$. The lower bound on magnitudes and $m_0=O(\sqrt n)$ again ensure only polynomially many binary digits. The $n\times n$ rational projection has polynomial bit length even if some exact eigenvalues or diagonals are small; it is computed exactly before any exponential approximation. All output entries have nonzero prescribed signs.

The resulting real rational Schur channel is therefore a YES or NO instance with the promised inverse-polynomial Gram-branch separation of Theorem 4. This proves the stronger gap reduction.

A consequence is that even the following finite promise test is NP-complete in the usual promise sense: given rational real nonzero correlation matrix with positive anchor and the guarantee that either some anchored phase branch has minimum eigenvalue at least $1/(3000d)$ or all have minimum eigenvalue at most $-1/(3000d)$, decide which occurs. Hardness is proved above. For the promise membership in NP, a YES certificate lists the integers specifying the skew entries in (1). Positivity of the feasible branch bounds each imaginary entry by $\sqrt{G_{ii}G_{jj}}$. If every rational input entry is encoded with at most $b$ bits, then $-\log|C_{ij}|=O(b)$ and all feasible branch integers have magnitude $O(b+1)$. Thus the list is polynomial length. Given the certificate, approximate each real logarithm and $\pi$ by rational values with entrywise error $o(1/d^2)$ (including the multiplication by the certified bounded integers). Ordinary binary arithmetic computes these logarithms and $\pi$ in polynomial time to this precision: for the logs scale positive rationals into $[1,2]$ and use the absolutely convergent atanh series, whose ratio is at most $1/3$, together with the integer multiple of $\log 2$. For sufficiently small fixed error constants the operator-norm approximation error is below $1/(12000d)$. Positivity of the rational Hermitian approximation can be tested exactly in polynomial time by Gaussian elimination with inertia (or via the real symmetric doubled matrix). On a YES promised instance some certificate passes strictly; no certificate can pass on a NO promised instance. This does not imply NP membership for the exact zero-gap embedding problem. Nor does it make a claim about an inverse-polynomial gap in diamond norm or strong NP-hardness under a separately defined numerical encoding.


## References and attribution

[1] M. M. Wolf and J. I. Cirac, Dividing Quantum Channels, Communications in Mathematical Physics 279 (2008), 147–168, arXiv:math-ph/0611057, https://arxiv.org/abs/math-ph/0611057. Definition 14 and Theorem 16 supply the closure approximation by finite products of Markovian channels used in Section 4. Their general structural theorem and exact qubit classification are prior. Our compactness estimate at nonsingular limits and perfect-alphabet specialization are proved explicitly.

[2] T. S. Cubitt, J. Eisert and M. M. Wolf, The Complexity of Relating Quantum Channels to Master Equations, Communications in Mathematical Physics 310 (2012), 383–418, arXiv:0908.2128v2, https://arxiv.org/abs/0908.2128. General Markovian channel embedding NP-hardness, logarithm branch methods, robust formulations and fixed-dimension approximation algorithms are prior. The present reduction is for the restricted, explicitly population-preserving real rational Schur class and for unrestricted time-dependent embeddability as well.

[3] R. A. Horn, The theory of infinitely divisible matrices and kernels, Transactions of the American Mathematical Society 136 (1969), 269–286; R. Bhatia, Infinitely divisible matrices, American Mathematical Monthly 113 (2006), 221–235. Classical positive-entry Hadamard logarithm/conditional positivity and related complex lift theory are prior. We supply the elementary anchored representation in Section 2 and do not claim the scalar-logarithm criterion itself as new.

[4] M. R. Garey and D. S. Johnson, Computers and Intractability: A Guide to the Theory of NP-Completeness, Freeman, 1979, problem SP12 (PARTITION).

[5] M. C. Caro and B. R. Graswald, Necessary criteria for Markovian divisibility of linear maps, arXiv:2009.06666, https://arxiv.org/abs/2009.06666. Higher-dimensional necessary inequalities for infinitesimal divisibility are adjacent general results; the present theorem is an exact subclass characterization.

The novelty is scoped to the combination of the unrestricted-moving-basis equivalence, the invertible closure transfer, and the exact polynomial rational-input hardness within the signed Schur subclass. It is not the first embedding criterion, the first general embedding NP-hardness proof, or an assertion that all channels can be treated by an entrywise logarithm. The proof here uses no result about current open physical realizability in larger environments.

[6] T. J. Schaefer, The complexity of satisfiability problems, Proceedings of the Tenth Annual ACM Symposium on Theory of Computing (STOC 1978), 216–226, DOI:10.1145/800133.804350. The introduction explicitly defines the positive ternary exactly-one relation and the corresponding ONE-IN-THREE SATISFIABILITY problem, and lists it as NP-complete. Direct author paper copy: https://www.khoury.northeastern.edu/home/lieber/courses/csg260/f06/materials/papers/max-sat/p216-schaefer.pdf .


Independent mathematical reviews and a root reconstruction checked the nonsingular path, closure and singular cases, rational sign-star reduction and the inverse-polynomial SAT promise gap. Exact output diagnostics accompany the manuscript. The mathematical scope and comparison with classical sources remain as stated.

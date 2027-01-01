# Gap-independent variance comparison for reversible component chains via an exact triangular factorization

Blake Stone — January 1, 2027

## Abstract

For arbitrary finitely many reversible Markov kernels with a common stationary distribution and a uniform lower spectral margin, we prove a multiplicative comparison of stationary asymptotic variances for a full deterministic sweep and the same number of random updates, with constants independent of the spectral gaps themselves. An exact triangular operator factorization simultaneously represents the deterministic sweep's defect, norm loss and variance. Its norm-gap consequence is an alternative direct derivation of the spectral comparisons of Kwon's October 2026 follow-up (whose proof already uses a common lower spectral margin, and explicitly removes the Gibbs-comparator hypothesis for positive-semidefinite kernels). A finite two-coordinate example shows that the earlier local-contraction hypothesis can fail entirely, and another shows the lower spectral assumption cannot simply be omitted.

## 1. Source, precise assumptions, and statements

Kwon, Jones and Qin [KJQ, arXiv:2604.23229v1, §1 equation (1)] compare random and deterministic component-wise MCMC under
\[
\|K_i-P_i\|\le\lambda_0<1
\tag{1}
\]
for every local reversible update $K_i$ and corresponding conditional Gibbs projection $P_i$. Their results extend the Gibbs solidarity principle. Their Theorem 4.4 compares asymptotic variances by an additive error bound depending on the product of the two chain spectral gaps. Kwon's subsequent October 2026 article [K], Theorems 1.1 and 1.2, obtains sharper norm-gap cost comparisons. Its actual proofs in §5 use only the lower bound on each local spectrum, inherited there from (1), and §5.3 explicitly gives the positive-semidefinite case without (1). Thus the common lower spectral margin and gap solidarity under it are already direct consequences of that argument. We derive an operator factorization under this same weaker spectral hypothesis and use it to prove a gap-independent multiplicative comparison of the variances.

Let $\pi$ be a probability measure and let $K_1,\ldots,K_d$ be $\pi$-reversible Markov operators on $L^2(\pi)$, with $d\ge1$. In particular each is a self-adjoint contraction preserving constants and the mean-zero closed subspace $\mathcal H=L^2_0(\pi)$. All operators below are restricted to $\mathcal H$; the trivial space requires no conclusions. Assume a common lower spectral bound
\[
 - (1-\alpha) I\le K_i\le I,\qquad 0<\alpha\le1 .
\tag{2}
\]
Every positive-semidefinite reversible kernel satisfies this with $\alpha=1$, as does any reversible kernel made lazy by averaging with identity with weight $1/2$. In the setting (1), condition (2) follows with $\alpha=1-\lambda_0$ since $P_i$ is a positive-semidefinite projection. But (2) allows zero local conditional gaps, as shown in §6.

Define the random scan and sweep operators, respectively,
\[
 R=\frac1d\sum_{i=1}^d K_i,\qquad P=K_d\cdots K_1.
\]
An arbitrary prescribed order is covered by relabelling the kernels. In keeping with [KJQ, §1], the absolute norm gap of a possibly nonreversible operator $Q$ is $\eta_Q=1-\|Q\|$ on $\mathcal H$. Also put $\gamma=1-\sup\operatorname{spec}(R)$, the usual one-sided spectral gap of the self-adjoint kernel $R$. By (2), $\gamma\ge\eta_R$ and
\[
\eta_R\ge \min(\gamma,\alpha)\ge \tfrac{\alpha}{2}\gamma .
\tag{3}
\]
The last inequality uses $\gamma\le2$. Thus $\gamma=0$ iff $\eta_R=0$.

**Proposition 1 (norm-gap consequence of the factorization).** Under (2), let $b=1+(2-\alpha)(d-1)$. Then
\[
\frac{\alpha d}{2b^2}\gamma
\ \le\ \eta_P\ \le\ \frac{4d}{\alpha}\gamma.
\tag{4}
\]
Consequently, for every sweep order,
\[
\frac{\alpha}{8d}\eta_R
\ \le\ \eta_P\ \le\ \frac{8d}{\alpha^2}\eta_R.
\tag{5}
\]
In particular every one of these absolute gaps is positive simultaneously, even if all but a subset of the individual updates fail to have positive conditional spectral gaps. The source setting of (1) is a special case.

**Theorem 2 (multiplicative asymptotic-variance comparison).** If the equivalent gaps are positive, let
\[
 E=\sum_{i=1}^d(I-K_i)=d(I-R).
\]
Write $V_Q$ for the stationary asymptotic variance operator on $\mathcal H$:
\[
\langle f,V_Q f\rangle
=\|f\|^2+2\sum_{m\ge1}\operatorname{Re}\langle f,Q^m f\rangle .
\]
This is well-defined by the norm gaps. For $P$ and the $d$-step random kernel $R^d$ one has
\[
 \alpha E^{-1}
 \ \le\ V_P\
 \le\ 2(1+4b^2/\alpha^2) E^{-1},
\tag{6}
\]
\[
 \frac{\alpha}{4}(I+E^{-1})
 \ \le\ V_{R^d}\
 \le\ \frac2\alpha(I+E^{-1}).
\tag{7}
\]
In particular
\[
\boxed{
 \frac{\alpha^2}{2(1+(2-\alpha)d)}V_{R^d}
 \ \le\ V_P\
 \le\ \frac8\alpha(1+4b^2/\alpha^2)V_{R^d}.}
\tag{8}
\]
These are quadratic-form inequalities simultaneously for every $f\in L^2_0(\pi)$. They compare observations at sweep endpoints, as does [KJQ, §4]. Their constants do not deteriorate as either chain gap decreases to zero with fixed $d,\alpha$. We do not assert deterministic scan is always better, or that these particular polynomial factors are optimal.

The norm-gap estimate above is included to make the variance argument self-contained. It is not asserted as an improvement on [K, Theorems 1.1–1.2, §5.3], whose direct lower-spectrum argument yields sharper constants. The older Gibbs comparison results [CLM, GM] concern products of orthogonal projections and are important special-case antecedents. In particular, the charging argument for products of projections in [GM, Thm. 1.3] already gives the order-$d$ lower comparison of a systematic sweep gap with the random gap. The quantum detectability/union-bound literature [Gao] also contains the converse type of estimate for products of projections. Andrieu [Andrieu] treats asymptotic-variance comparison for two-factor random and systematic samplers, using a phase-lifted inhomogeneous-chain embedding. Our contribution is the exact triangular operator representation and explicit gap-independent variance comparison in (6)–(8) for arbitrary finite families of reversible contractions satisfying (2), not the already established spectral comparison mechanism. The factorization below is an elementary operator identity inspired by triangular splitting, not a claim of first discovery of Gauss–Seidel algebra.

## 2. Exact block factorization

The proof applies on an arbitrary real or complex Hilbert space $\mathcal H$, to self-adjoint contractions satisfying (2). Use the nonnegative self-adjoint square roots
\[
D_i=(I-K_i)^{1/2},\qquad
J:\mathcal H\longrightarrow\mathcal H^d,\quad Jx=(D_i x)_{i=1}^d.
\]
Thus $E=J^*J$. Define the bounded unit lower-triangular operator matrix on $\mathcal H^d$
\[
B_{ii}=I,\qquad B_{ij}=D_iD_j\ (i>j),\qquad B_{ij}=0\ (i<j),
\quad S=\operatorname{diag}(I+K_i).
\tag{9}
\]
This is invertible, even in infinite dimension, because its strictly lower triangular part is nilpotent of index at most $d$. Exact self-adjoint identities give
\[
 B+B^*=JJ^*+S,\qquad \alpha I\le S\le2I .
\tag{10}
\]
Indeed the off-diagonal blocks are those of $JJ^*$, and its diagonal plus $S$ equals $2I$. For every vector $h$,
\[
\operatorname{Re}\langle h,Bh\rangle\ge(\alpha/2)\|h\|^2,\qquad
\|B^{-1}\|\le2/\alpha .
\tag{11}
\]
The inverse bound follows by Cauchy–Schwarz and invertibility. Since $\|D_i\|^2\le2-\alpha$, the strictly lower block part has norm at most $(2-\alpha)(d-1)$: apply the triangle inequality blockwise, then use the Euclidean operator norm bound by the square root of the product of maximum row and column sums of the scalar strictly lower matrix with entries $2-\alpha$. Hence $\|B\|\le b$.

Fix $x\in\mathcal H$ and let $x_0=x$, $x_i=K_i x_{i-1}$. Define dynamic defects $h_i=D_i x_{i-1}$. The identity $x_i=x_{i-1}-D_i h_i$ yields
\[
 h_i=D_ix-\sum_{j<i}D_iD_jh_j,\qquad h=B^{-1}Jx.
\tag{12}
\]
Summing the changes gives $x-Px=\sum_i D_i h_i$. Also
\[
 \|x_{i-1}\|^2-\|x_i\|^2
 =\langle x_{i-1},(I-K_i^2)x_{i-1}\rangle
 =\langle h_i,(I+K_i)h_i\rangle ,
\]
since $D_i$ commutes with $K_i$ by the self-adjoint functional calculus. Telescoping, followed by polarization, proves the exact identities
\[
 I-P=J^*B^{-1}J,\qquad
 I-P^*P=J^*B^{-*}S B^{-1}J.
\tag{13}
\]
Here $B^{-*}=(B^{-1})^*$. No commutativity between distinct kernels is used.

## 3. Gap bounds

Let $G=I-P^*P$. From (10), (12), and $\|B\|\le b$,
\[
 \langle x,Gx\rangle\ge\alpha\|h\|^2
 \ge\frac{\alpha}{b^2}\|Jx\|^2.
\tag{14}
\]
For the reverse inequality, a direct energy estimate is sharper than simply applying $\|B^{-1}\|$:
\[
 \langle x,Gx\rangle
 =2\operatorname{Re}\langle x,(I-P)x\rangle-\|(I-P)x\|^2
 \le 2|\langle Jx,h\rangle|
 \le 2\|Jx\|\sqrt{\langle x,Gx\rangle/\alpha}.
\]
This identity is valid also when the defect vanishes; in the positive case divide by its square root to obtain
\[
 \frac{\alpha}{b^2}E\le G\le\frac4\alpha E .
\tag{15}
\]
The infimum of the quadratic forms over unit vectors gives $\inf G=1-\|P\|^2$ and $\inf E=d\gamma$. Therefore
\[
 \frac{\alpha d}{b^2}\gamma
 \le 1-\|P\|^2\le\frac{4d}{\alpha}\gamma .
\tag{16}
\]
Since $1-\|P\|\le1-\|P\|^2\le2(1-\|P\|)$, (4) follows. We have $b\le2d$ and (3), giving (5). This argument uses no inverse of $E$ and remains valid when gaps vanish, in particular without any ergodicity assumption. The reverse Cauchy–Schwarz step is the same energy estimate as the sharper proof of [K, Theorem 1.1, Eqs. (33)–(37)]; the block factorization provides the additional operator identity used below.

## 4. A gap-independent variance bound

Assume now the gaps are positive. Then $E=d(I-R)$ is bounded, strictly positive and has bounded inverse, while $I-P$ is boundedly invertible by its Neumann series. Put
\[
 T=JE^{-1/2},\qquad M=T^*B^{-1}T.
\]
The operator $T:\mathcal H\to\mathcal H^d$ is an isometry, since $T^*T=I$; its range is closed and the corresponding orthogonal projection is $TT^*$. By (13),
\[
 I-P=E^{1/2} M E^{1/2},
\]
so $M$ is invertible. Define $L=B^{-1}TM^{-1}$. It has two exact identities
\[
 T^*L=I,\qquad BL=TM^{-1}.
\tag{17}
\]
For any $y\in\mathcal H$, write $Ly=Ty+w$ with $w\perp\operatorname{ran}T$, using the first of (17). The second says that $B(Ty+w)$ belongs to $\operatorname{ran}T$. Taking its inner product with $w$ gives
\[
 \frac{\alpha}{2}\|w\|^2
 \le\operatorname{Re}\langle w,Bw\rangle
 =-\operatorname{Re}\langle w,BTy\rangle
 \le b\|w\|\|y\|.
\]
Thus $\|w\|\le (2b/\alpha)\|y\|$. Orthogonality and the isometry property yield
\[
 I\le L^*L\le(1+4b^2/\alpha^2)I .
\tag{18}
\]
This estimate does not use the magnitude of either chain gap.

For a contraction $Q$ with norm $<1$ on $\mathcal H$, stationarity and the absolutely convergent covariance sum give
\[
 V_Q=(I-Q)^{-1}+(I-Q^*)^{-1}-I
     =(I-Q^*)^{-1}(I-Q^*Q)(I-Q)^{-1}.
\tag{19}
\]
The last identity follows by multiplying on the left and right by $I-Q^*$ and $I-Q$, respectively. It holds even for nonnormal $Q$. In particular the asymptotic variances are nonnegative; when $Q$ has a strict norm gap they are positive on nonzero vectors. The stationary central limit theorem also holds for each square-integrable centered observable, by the summability criterion quoted in [KJQ, Theorem 4.1]; the present result concerns the variance itself.

Inserting (13) and the factorization of $I-P$ into (19) gives the exact formula
\[
 V_P=E^{-1/2}M^{-*}T^*B^{-*}SB^{-1}TM^{-1}E^{-1/2}
     =E^{-1/2}L^*SL E^{-1/2}.
\tag{20}
\]
Together (10), (18), and (20) give (6). The derivation neither replaces $P$ by its symmetrization nor compares resolvents by factor norms that depend on a gap.

## 5. The equally many random updates

The spectrum of $R$ belongs to $[-1+\alpha,1-\gamma]$. For real spectral value $r$ put $e=d(1-r)>0$. The spectral variances of $R^d$ and $E^{-1}$ are
\[
 \varphi_d(r)=\frac{1+r^d}{1-r^d},\qquad e^{-1}.
\]
If $0\le r<1$, then $\varphi_d(r)\ge1$ and $\varphi_d(r)\ge1/e$, since $1-r^d\le d(1-r)$. Also $r^d\le \exp(-e)\le (1+e)^{-1}$, so $\varphi_d(r)\le2(1+1/e)$. Thus
\[
 \tfrac12(1+1/e)\le\varphi_d(r)\le2(1+1/e)
 \qquad (r\ge0).
\]
If $r<0$, then $|r|^d\le1-\alpha$, so
\[
 \alpha/2\le\alpha/(2-\alpha)\le\varphi_d(r)
 \le(2-\alpha)/\alpha\le2/\alpha.
\]
Here $e=d(1-r)\ge1$, hence $1+1/e\le2$. Across both regions we have
\[
 \frac\alpha4(1+1/e)\le\varphi_d(r)\le\frac2\alpha(1+1/e).
\]
The self-adjoint spectral calculus proves (7).

Finally $E\le (2-\alpha)dI$ by (2). Thus $I+E^{-1}\le(1+(2-\alpha)d)E^{-1}$, by multiplying the scalar inequality by $E^{-1}$ (or spectral calculus). The upper comparison in (7) and the lower comparison in (6) give the lower inequality of (8). The lower comparison in (7) and the upper comparison in (6) give its upper inequality. This proves the gap-independent multiplicative comparison for every observable and every scan order.

## 6. Exact diagnostic examples and sharp scope

Take two binary coordinates $x,y$, with uniform distribution on $\{0,1\}^2$. Let $K_1$ resample $x$ uniformly when $y=0$ and otherwise leave the state unchanged; let $K_2$ resample $y$ uniformly at each state. These are reversible component kernels. Both are orthogonal projections on $L^2(\pi)$, and in particular satisfy (2) with $\alpha=1$. The range of $K_1$ contains nonconstant functions supported on $y=1$ that vary with $x$ and have conditional mean zero over $x$, since that conditional update is identity there. Consequently $\|K_1-P_1\|=1$ for the ordinary conditional Gibbs projection $P_1$. Thus (1) fails.

Nevertheless their random scan is an irreducible reversible finite-state chain: resampling $y$ can always move to $y=0$, where $x$ can be changed, and one may then return to either $y$ value. The random scan is positive semidefinite, hence has a positive absolute gap. Proposition 1 and Theorem 2 apply. The point is not that either kernel has an individual gap on the whole space (component kernels typically have invariant functions), but that a conditional gap may fail even on the subspace where the exact Gibbs update would erase the function.

A strictly positive lower spectral margin cannot be dropped without another condition. On the same binary uniform product, let $K_1$ deterministically flip $x$ and let $K_2$ resample $y$. On the orthonormal mean-zero basis
\[
f_x=(-1)^x,\quad f_y=(-1)^y,\quad f_{xy}=(-1)^{x+y},
\]
$K_1$ has diagonal eigenvalues $(-1,1,-1)$ and $K_2$ has $(1,0,0)$. Thus $R$ has eigenvalues $(0,1/2,-1/2)$, with $\eta_R=1/2$. But $P$ has eigenvalues $(-1,0,0)$, with $\eta_P=0$. This is an exact two-component counterexample to removing all local aperiodicity or negative-spectrum control. Even a positive random-scan absolute gap alone does not guarantee a positive sweep absolute gap.

All conclusions of Proposition 1 and Theorem 2 require only (2), not individual block gap conditions, product-space structure, or conditional Gibbs comparators. No conclusion for arbitrary reversible kernels with spectrum touching $-1$ is inferred. The stationary comparison is at sweep endpoints and does not assert the same ratio for every phase-aware observation convention in a time-inhomogeneous process.

## References

[KJQ] Youngwoo Kwon, Galin Jones, Qian Qin, *Solidarity of Spectral Gaps for Component-Wise Markov Chains*, arXiv:2604.23229v1. https://arxiv.org/html/2604.23229v1

[K] Youngwoo Kwon, *Cost Comparisons for Random and Deterministic Scans in Component-Wise Markov Chains*, arXiv:2610.01121v1, October 1, 2026, Theorems 1.1–1.2, §5 proofs and §5.3 positive-semidefinite case. https://arxiv.org/html/2610.01121v1

[GM] Jason Gaitonde, Elchanan Mossel, *Comparison Theorems for the Mixing Times of Systematic and Random Scan Dynamics*, SODA 2026, arXiv:2410.11136v2, especially Theorem 1.3. https://arxiv.org/html/2410.11136v2

[CLM] Iwona Chlebicka, Krzysztof Łatuszyński, Błażej Miasojedow, *Solidarity of Gibbs samplers: the spectral gap*, Ann. Appl. Probab. 35 (2025), 142–157.

[Gao] Jingliang Gao, *Quantum union bounds for sequential projective measurements*, Phys. Rev. A 92 (2015), 052331. The projective-measurement estimate is a classical precedent for the converse loss bound.

[Andrieu] Christophe Andrieu, *On random- and systematic-scan samplers*, Biometrika 103 (2016), 719–726. https://research-information.bris.ac.uk/en/publications/on-random-and-systematic-scan-samplers/


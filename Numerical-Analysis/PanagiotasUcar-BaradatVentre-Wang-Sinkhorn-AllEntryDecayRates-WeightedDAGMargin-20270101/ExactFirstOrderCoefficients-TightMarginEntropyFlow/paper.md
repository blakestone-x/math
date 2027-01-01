# Exact inverse-time coefficients and first-order error cancellation for arbitrary Sinkhorn matrix scaling

Blake Stone — January 1, 2027

## Abstract

A preceding fixed-instance rate theorem gives the exponential decay of cross-density entries under alternating Sinkhorn normalization and the polynomial exponents of every other vanishing entry by a weighted minimum-norm margin problem. We now identify the exact coefficient of $1/k$ for every entry, including the positive-limit entries, for arbitrary positive prescribed marginals, including infeasible and unequal-total cases. For each same-density component graph, the coefficients on tight margin edges uniquely minimize a relative-entropy functional over the face of optimal margin multipliers. The total coefficient of disappearing mass is exactly the squared weighted norm of the margin vector. Not every tight edge has positive coefficient: a four-by-four example has a vanishing $1/k$ coefficient on an edge whose logarithmic power exponent is exactly one. The first-order internal offsets follow from finite-dimensional linear equations, and the extrapolation $2N_{2k}-N_k$ cancels the leading error to $o(1/k)$ for the entire column-normalized matrix, with an identical result for the alternating row-normalized matrix.

## 1. Setup and antecedent

Use the notation and iteration convention of [S], the pinned preceding paper:
\[
N_0=C_c(A),\qquad M_k=R_r(N_k),\qquad N_{k+1}=C_c(M_k).
\]
Here $A$ is any finite nonnegative matrix without zero rows or columns and $r,c$ are arbitrary positive row and column marginal vectors, with no feasibility or equal-total assumption. Write $N_*,M_*$ for the two limits of the classical pair-limit theorem used in [S], and let $p(k)=N_k1$. The positive support of $N_*$ has bipartite connected components $\alpha$, with rows $I_\alpha$ and columns $J_\alpha$. Put
\[
R_\alpha=\sum_{i\in I_\alpha}r_i,\quad
D_\alpha=C_\alpha=\sum_{j\in J_\alpha}c_j,\quad
\rho_\alpha=C_\alpha/R_\alpha,\quad d_\alpha=-\log\rho_\alpha .
\]
The limiting row sums $p^*_i$ of $N_*$ equal $\rho_\alpha r_i$ for $i\in I_\alpha$. The cumulative row-log factors $x_i(k)$ satisfy [S, Eq. (2)]
\[
x_i(k+1)=x_i(k)+\log(r_i/p_i(k)),\qquad
N_{k,ij}=c_j A_{ij}e^{x_i(k)}/Z_j(k),\quad
Z_j(k)=\sum_l A_{lj}e^{x_l(k)} .
\tag{1}
\]
Define $y_\alpha(k)=R_\alpha^{-1}\sum_{i\in I_\alpha}r_i x_i(k)$ and $\eta_i(k)=x_i(k)-y_\alpha(k)$. In particular the within-component offsets have weighted mean zero.

We recall exactly the rate inputs from [S], Theorems 1–2 and their proofs:
1. Every original positive cross-component entry has zero limit. If its endpoints have different densities its mass decays exponentially. Within each equal-density group, the graph of directed cross edges $\alpha\to\beta$ (rows to columns) is acyclic.
2. For every original positive entry from $\alpha$ to $\beta$,
\[
N_{k,ij}=\kappa_{ij}(k)e^{y_\alpha(k)-y_\beta(k)},\quad
\kappa_{ij}(k)\to\kappa_{ij}>0 .
\tag{2}
\]
All offsets $\eta_i(k)$ converge to finite constants $\eta_i^*$, with error $O(1/k)$, and both entire matrices converge to their respective limits with error $O(1/k)$.
3. Fix an equal-density group with at least one directed cross-component edge. Combine the original edges between the same endpoints into one edge $e=(\alpha,\beta)$, set 
\[
a_e(k)=\sum_{(i,j)\in e}\kappa_{ij}(k),\quad
a_e=\lim a_e(k)>0,\quad
v_e=D^{-1/2}(\mathbf e_\beta-\mathbf e_\alpha),
\]
where $D$ is the diagonal matrix of the $D_\alpha$ in the group. For $z_k=D^{1/2}(y(k)-dk)$, the exact expansion [S, Eq. (19)] reads
\[
z_{k+1}=z_k+\sum_e a_e(k)e^{-v_e^Tz_k}v_e+\varepsilon_k .
\tag{3}
\]
The error in (3) consists of a quadratic Taylor remainder in $p(k)-p^*$ and exponentially small cross-density terms. The weighted minimum-norm margin problem is
\[
\widehat z=\arg\min_z\frac12\|z\|^2
\quad\text{subject to }v_e^Tz\ge1\text{ for every }e.
\tag{4}
\]
It has a unique solution, and [S, Eq. (22)] gives
\[
z_k=\widehat z\log k+O(\sqrt{\log k}),\qquad
e^{-v_e^Tz_k}=O(1/k).
\tag{5}
\]
The same theorem also gives $O(1/k)$ total cross mass in both matrices. These inputs already address exact powers and the order of convergence, but they do not identify the coefficients of $1/k$.

We strengthen (5) into exact convergence of every rescaled mass and every rescaled entry error. We work in the fixed-input, iteration-number limit, not the distinct low-temperature limit for strictly positive cost matrices considered by Schubr [Sch, Lemma 2.3] and the earlier stationary entropic central-path literature cited there.

## 2. Entropy selection on the tight margin graph

Fix one equal-density class with cross edges, and call an edge tight if $v_e^T\widehat z=1$. Denote their set by $\mathcal T$ and the matrix with columns $v_e$ for $e\in\mathcal T$ by $V$. Define the compact convex set
\[
\Lambda=\{\lambda\in\mathbb R_{\ge0}^{\mathcal T}: V\lambda=\widehat z\}.
\tag{6}
\]
This is nonempty by the KKT conditions for (4) (strict feasibility follows by multiplying any feasible point by two). Every feasible $\lambda$ satisfies
\[
\sum_{e\in\mathcal T}\lambda_e=\|\widehat z\|^2,
\tag{7}
\]
by taking the inner product with $\widehat z$. The relative-entropy function
\[
\mathcal E(\lambda)=\sum_{e\in\mathcal T}
   \left[\lambda_e\log(\lambda_e/a_e)-\lambda_e+a_e\right]
\tag{8}
\]
is continuous and strictly convex on the nonnegative orthant with $0\log0=0$. It has a unique minimizer $\lambda^*$ on $\Lambda$.

**Theorem 1 (exact cross coefficients).** For each equal-density cross edge $e=(\alpha,\beta)$, set $\lambda_e^*$ to be the value from (8) if tight and zero otherwise. Then
\[
 \lim_{k\to\infty}k\sum_{(i,j)\in e}N_{k,ij}=\lambda_e^*,\qquad
 \lim_{k\to\infty}kN_{k,ij}=\frac{\kappa_{ij}}{a_e}\lambda_e^*
 \quad((i,j)\in e).
\tag{9}
\]
Different-density cross edges have coefficient zero. The row-normalized coefficient on an edge from $\alpha$ is $1/\rho_\alpha$ times the column-normalized coefficient. In particular the total coefficient for a density class is exactly
\[
 \sum_e\lambda_e^*=\|\widehat z\|^2
 =\sum_\alpha D_\alpha m_\alpha^2,\qquad
 m_\alpha=\widehat z_\alpha/\sqrt{D_\alpha}.
\tag{10}
\]
Unlike the distribution of coefficients between edges, this total depends only on the margin problem, not on the positive entry values of $A$ once the component graph and marginals are fixed. A tight edge has positive coefficient if and only if it can have positive mass in any feasible multiplier vector (6). In particular, zero coefficient can coexist with logarithmic decay exponent one.

### 2.1 Stronger perturbation bound

For a column $j$ of a component $\beta$, the internal normalized denominator is
\[
s_j(\eta(k))=\sum_{l\in I_\beta} A_{lj}e^{\eta_l(k)} .
\]
It is positive at the limit. The exact internal normalization identity in [S, Eq. (30c)] implies
\[
 Z_j(k)e^{-y_\beta(k)}
 = \frac{s_j(\eta(k))}{1-\sum_{l\notin I_\beta}N_{k,lj}/c_j}.
\tag{11}
\]
The off-diagonal cross fraction is $O(1/k)$ and the internal offsets differ from their limits by $O(1/k)$. Smoothness at a positive denominator gives
\[
 \kappa_{ij}(k)=\kappa_{ij}+O(k^{-1}),\qquad
 a_e(k)=a_e+O(k^{-1})
\tag{12}
\]
by (1), (2), and (11). Also the description of the error in (3), together with the full matrix $O(1/k)$ bound of [S], gives $\varepsilon_k=O(k^{-2})$ (enlarging the constant to absorb exponentially small terms). These sharper bounds are crucial; mere convergence of the coefficients and summability of arbitrary errors would not by themselves justify the next argument.

### 2.2 A slow convex optimization

Set $u_k=z_k-\widehat z\log k$ for $k\ge1$. For every tight edge let
\[
 X_e(k)=a_e e^{-v_e^Tu_k}.
\]
By (5), $X_e(k)=O(1)$. For a slack edge $\Delta_e=v_e^T\widehat z-1>0$, (5) implies
\[
 a_e(k)e^{-v_e^T z_k}=O(k^{-1-\Delta_e/2})
\tag{13}
\]
eventually: the factor $\exp(O(\sqrt{\log k}))=k^{o(1)}$. Since there are finitely many edges, choose a common strictly positive $\delta\le1$ no larger than all $\Delta_e/2$ for slack edges (if none exist take $\delta=1$). By (3), (12), (13), and $\log(1+1/k)=1/k+O(k^{-2})$, 
\[
 u_{k+1}=u_k-\frac1k\nabla\Phi(u_k)+r_k,\quad
 \Phi(u)=\sum_{e\in\mathcal T}a_e e^{-v_e^Tu}+\widehat z^T u,
 \quad \|r_k\|=O(k^{-1-\delta}).
\tag{14}
\]
In particular $\sum_k\|r_k\|<\infty$ and $u_{k+1}-u_k=O(1/k)$, since the tight variables $X_e(k)$ are bounded.

The function $\Phi$ is bounded below, even if its infimum is not attained. To prove this choose any $\lambda^0\in\Lambda$, express its linear part as $\widehat z^Tu=\sum_e\lambda^0_e v_e^Tu$, and minimize each scalar function
\[
a_e e^{-t}+\lambda^0_e t,\qquad t\in\mathbb R.
\]
For $\lambda^0_e=0$ the function is nonnegative; otherwise its continuous convex function has a finite minimum attained at $t=\log(a_e/\lambda^0_e)$. Summing gives a finite lower bound. The Hessian of $\Phi$ along every late step segment in (14) is uniformly bounded, because the exponentials $X_e(k)$ are bounded and each argument changes by $O(1/k)$. Its gradient is bounded at each iterate and changes by $O(1/k)$ between iterates. Taylor's formula in (14) now gives
\[
 \Phi(u_{k+1})-\Phi(u_k)
 \le-\frac{\|\nabla\Phi(u_k)\|^2}{k}+C(\|r_k\|+k^{-2}).
\]
The positive error terms are summable, so the lower bound for $\Phi$ yields
\[
\sum_k \frac{\|\nabla\Phi(u_k)\|^2}{k}<\infty .
\tag{15}
\]

In fact $\nabla\Phi(u_k)\to0$. If a fixed positive norm threshold occurred infinitely often, the $O(1/k)$ change bound would keep the norm above half that threshold throughout a following interval of fixed positive harmonic length (take the interval through the largest index for which the harmonic sum from its start is at most a sufficiently small constant). Every sufficiently late such interval then contains harmonic weight bounded below by another fixed positive constant. Select infinitely many disjoint such intervals by successively choosing a spike beyond the end of the previous interval. This contradicts (15). Thus
\[
V X(k)\to\widehat z.
\tag{16}
\]

### 2.3 Entropy projection without strictly positive multipliers

Let $\lambda$ be any cluster point of the bounded nonnegative vectors $X(k)$. By (16), $\lambda\in\Lambda$. For any fixed $y\in\Lambda$ there is an exact identity at every $k$:
\[
\sum_{e\in\mathcal T}(y_e-\lambda_e)\log(X_e(k)/a_e)
 =-u_k^TV(y-\lambda)=0.
\tag{17}
\]
Along the subsequence defining this cluster point, the log is finite in the limit for all edges with $\lambda_e>0$. If $\lambda_e=0$, its log tends to $-\infty$ and its coefficient in (17) is nonnegative. Therefore no edge with $\lambda_e=0$ can have $y_e>0$, since that would make the sum tend to $-\infty$ while all other terms remain bounded above. Because $y$ was arbitrary, $\lambda$ is positive on every edge used by any feasible multiplier vector.

Restrict to this common feasible support and take limits in (17). We obtain the first-order identity
\[
 \sum_e (y_e-\lambda_e)\log(\lambda_e/a_e)=0
 \qquad(y\in\Lambda),
\tag{18}
\]
with all infeasibly supported coordinates identically zero omitted. The remaining coordinates of $\lambda$ are positive, so the left side is the directional derivative of (8). Convexity proves $\lambda$ minimizes (8); strict convexity gives $\lambda=\lambda^*$. Thus the whole bounded sequence $X(k)$ converges to $\lambda^*$ and its support has exactly the stated property. This argument does not presume a finite dual optimizer for $\Phi$, or strict complementarity of the margin program.

For tight edges the actual rescaled aggregate mass is $(a_e(k)/a_e)X_e(k)$, hence has the same limit by (12). Slack edges vanish after rescaling by (13), and different-density edges vanish exponentially by [S]. Equation (2) gives the individual coefficients in (9), using $\kappa_{ij}(k)\to\kappa_{ij}$. Row normalization multiplies by $r_i/p_i(k)\to1/\rho_\alpha$. Finally (7) is (10). This completes the proof.

## 3. Exact first-order coefficients of retained entries

Let $G^{\rm off}_{ij}$ be the rescaled cross coefficient from (9), set zero at original zero entries and at retained entries for now. We provide explicit finite linear equations for the retained-entry coefficients.

Fix a component $I=I_\alpha,J=J_\alpha$. Define the internal normalized matrix and its marginal map by
\[
 P_{ij}(\eta)=\frac{c_j A_{ij}e^{\eta_i}}{\sum_{l\in I}A_{lj}e^{\eta_l}},\qquad
 \widetilde p_i(\eta)=\sum_{j\in J}P_{ij}(\eta).
\]
Then $P^*=P(\eta^*)=N_{*,I,J}$ and $\widetilde p^*=p^*|_I$. Let $\mathcal P_\alpha$ denote projection subtracting the $r_i$-weighted mean. The derivative $J_\alpha$ on that weighted mean-zero space of the internal update
\[
T_\alpha(\eta)=\mathcal P_\alpha(\eta-\log(\widetilde p(\eta)/r|_I))
\]
is the strict contraction proved in [S, §4.1]:
\[
 J_\alpha=\operatorname{diag}(p^*|_I)^{-1}B_\alpha,\qquad
 (B_\alpha)_{il}=\sum_{j\in J}P^*_{ij}P^*_{lj}/c_j.
\tag{19}
\]
On the mean-zero space it is self-adjoint positive semidefinite in the weighted Euclidean norm and all eigenvalues are strictly below one. A one-row component has zero mean-zero space and all subsequent equations there are interpreted as zero-dimensional equations.

Define incoming column and outgoing row coefficients and their internal correction:
\[
 \ell_j=\sum_{l\notin I}G^{\rm off}_{lj},\quad
 o_i=\sum_{j\notin J}G^{\rm off}_{ij},\quad
 h_i=o_i-\sum_{j\in J}P^*_{ij}\ell_j/c_j.
\tag{20}
\]
The exact internal column scaling identity and (9) imply
\[
 p_i(k)=\widetilde p_i(\eta(k))+\frac{h_i}{k}+o(1/k).
\tag{21}
\]
Indeed the internal column is $P(\eta(k))$ times one minus its incoming cross fraction, whose expansion is $1-\ell_j/(k c_j)+o(1/k)$; the outgoing contribution is $o_i/k+o(1/k)$. The limit $P(\eta(k))\to P^*$ suffices in that product.

Apply the exact log update (1), subtract the component mean, and use (21). The positive limit $p^*_i$ permits the first-order logarithm expansion. Since the already known error $e_k=\eta(k)-\eta^*$ is $O(1/k)$, smooth linearization of $T_\alpha$ gives
\[
 e_{k+1}=J_\alpha e_k+\frac{b_\alpha}{k}+o(1/k),\qquad
 b_\alpha=-\mathcal P_\alpha\operatorname{diag}(p^*|_I)^{-1} h.
\tag{22}
\]
Set $w_k=k e_k$, which is bounded. Multiplying by $k+1$ gives
\[
w_{k+1}=J_\alpha w_k+b_\alpha+o(1)
\]
(the extra $J_\alpha w_k/k$ tends to zero). By strict contraction the sequence converges to the unique fixed point: subtract the fixed point, iterate the inequality $\|w_{k+1}-w\|\le\theta\|w_k-w\|+o(1)$ with $\theta<1$, and take limsup of bounded terms. Consequently
\[
 w_\alpha=\lim k(\eta(k)-\eta^*)=(I-J_\alpha)^{-1}b_\alpha
 \quad\text{on the weighted mean-zero space}.
\tag{23}
\]

Define a matrix $G$ by taking $G=G^{\rm off}$ on all cross and zero entries, and on internal blocks using
\[
 \boxed{G_{ij}=P^*_{ij}
 \left(w_{\alpha,i}-\sum_{l\in I}P^*_{lj}w_{\alpha,l}/c_j-\ell_j/c_j\right)}
 \quad(i\in I,j\in J).
\tag{24}
\]
Indeed the derivative of $P_{ij}$ at $\eta^*$ in direction $w_\alpha$ is the first two terms in brackets times $P^*_{ij}$, by explicit differentiation, and multiplication by the incoming cross factor contributes the last. Equations (9), (23), (24) therefore prove
\[
                 N_k=N_*+G/k+o(1/k)
\tag{25}
\]
entrywise and in any norm on the fixed finite matrix space. For the other half of the alternating pair put $g_i=\sum_j G_{ij}$. Row normalization and the positive denominators $p_i^*$ yield 
\[
 M_k=M_*+H/k+o(1/k),\qquad
 H_{ij}=\frac{r_i}{p_i^*}\left(G_{ij}-\frac{N_{*,ij}}{p_i^*}g_i\right).
\tag{26}
\]
This explicitly identifies also the signed leading changes of positive-limit entries. All formulas allow unequal totals and different limiting density classes. If no class has a same-density cross edge, then all cross coefficients in (9) are zero, (23) is zero, and (25), (26) are consistent with the exponential case of [S].

**Corollary 2 (first-order extrapolation).** For every matrix in the stated setting,
\[
 2N_{2k}-N_k=N_*+o(1/k),\qquad
 2M_{2k}-M_k=M_*+o(1/k).
\tag{27}
\]
This follows immediately by substituting (25) and (26). The extrapolants keep the normalized column or row marginals exactly, respectively, by linearity, and preserve all structural zeros, but individual entries can be negative. We do not claim they are admissible transport plans, nor an explicit stopping threshold, nor a uniform faster power exponent. In particular the cancellation conclusion applies when the class contains tight edges of zero coefficient; it does not require finite residual potentials.

## 4. Two exact diagnostic fixtures

Both fixtures have unit prescribed row and column sums, unit diagonal and no original positive entries other than the diagonal and the listed cross entries. The unique feasible limit is the identity: the two source row coordinates have their own columns with sole support on that row; all their mass is already consumed there, so all outgoing cross entries vanish. Each fine component is a singleton with weight 1 and density 1. In both examples the margin solution is
\[
m=\widehat z=(-1/2,-1/2,1/2,1/2).
\]
It is feasible. In the first example it has KKT multipliers $(1/2,0,1/2)$ on the listed edges, and in the second $(1/4,1/4,1/4,1/4)$, establishing the minimum-norm claim. Every listed edge is tight, and $\|\widehat z\|^2=1$.

**Fixture A (tight edge with zero coefficient).** Put cross entries equal to one at $(1,3),(1,4),(2,4)$. The constraints $V\lambda=\widehat z$ imply
\[
 \lambda_{13}=\lambda_{24}=1/2,\quad \lambda_{14}=0:
\]
the third component has only incoming edge $(1,3)$, the second component has only outgoing edge $(2,4)$, and the first component's total outgoing flow is $1/2$. Thus $kN_{k,13},kN_{k,24}\to1/2$ while $kN_{k,14}\to0$. Nevertheless [S, Eq. (7)] gives logarithmic exponent exactly one for $(1,4)$, as it is tight. The convergence of the scaled quantities need not be fast.

**Fixture B (genuine entropy selection).** Put the cross weights
\[
 (A_{13},A_{14},A_{23},A_{24})=(a,b,c,d)>0 .
\]
The limiting component offsets are zero and their normalized internal denominators are one, so the $a_e$ in (8) are exactly these weights. The balance equations require
\[
\lambda_{13}=\lambda_{24}=t,\quad
\lambda_{14}=\lambda_{23}=1/2-t,\qquad 0\le t\le1/2.
\]
The minimizer is interior (each coordinate can be positive), and differentiation of (8) along this line gives
\[
 \frac{t^2}{(1/2-t)^2}=\frac{ad}{bc},\qquad
 t=\frac12\frac{\sqrt{ad}}{\sqrt{ad}+\sqrt{bc}}.
\]
Hence the four limiting coefficients have cross ratio exactly that of the original cross entries. For weights $(1,4,9,16)$ the exact values are $(1/5,3/10,3/10,1/5)$. The row/column flow constraints alone would leave a line segment of admissible coefficients; this fixture tests the entropy selection rather than just mass balance. The diagnostic script furnished separately evaluates the two recursions through one million sweeps. The two exact solutions above are analytic and do not depend on numerical extrapolation.

## 5. Relation to preceding work

The exponential-loss direction and primal-dual implicit-bias literature, including Soudry et al. [Sou] and Ji–Telgarsky [JT], is a substantive antecedent for the use of exponential potentials and the margin-program dual. We make no novelty claim for generic maximum-margin implicit bias or entropy duality. The present refinement concerns the exact fixed-input alternating matrix normalization coefficients, with varying coefficients and error terms controlled by [S], possibly zero tight multipliers, and explicitly reconstructed first-order coefficients of both limiting matrices. Wang [W] supplies the sharp $O(1/k)$ feasible-marginal and reverse-entropy rate, while [S] gives the prior all-entry exponents and two-limit rate dichotomy used here. Schubr [Sch] analyzes the positive-temperature equilibrium coefficients and simultaneous small-temperature iteration scales, a different limit from the fixed-input support-shrinking $k\to\infty$ setting here.

## References

[S] Blake Stone, *Exact exponential and logarithmic decay rates of every entry under Sinkhorn scaling*, January 1, 2027. Immutable preceding theorem: https://github.com/blakestone-x/math/blob/c60d332fdb14fc5d0ee0d48b6ba302a57bc4c763/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/paper.md

[W] Guillaume Wang, *Sharp O(1/k) convergence rate for the Sinkhorn algorithm via a local analysis*, arXiv:2606.28973v1. https://arxiv.org/html/2606.28973v1

[Sou] Daniel Soudry, Elad Hoffer, Mor Shpigel Nacson, Suriya Gunasekar, Nathan Srebro, *The Implicit Bias of Gradient Descent on Separable Data*, JMLR 19 (2018). https://www.jmlr.org/papers/v19/18-188.html

[JT] Ziwei Ji, Matus Telgarsky, *Characterizing the implicit bias via a primal-dual analysis*, ALT 2021, PMLR 132, 772–804. https://proceedings.mlr.press/v132/ji21a.html

[Sch] Scott Schubr, *Sinkhorn scaling on linear and logarithmic time scales*, Luminary Research Archive LO-2026-0892 v1, especially §2.2 Lemma 2.3 and Eq. (2.6). https://research.luminaryoddities.org/LO-2026-0892/v/1/read


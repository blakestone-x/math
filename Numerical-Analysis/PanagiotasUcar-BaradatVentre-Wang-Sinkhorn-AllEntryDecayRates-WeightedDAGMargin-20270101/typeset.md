# Exact exponential and logarithmic decay rates of every entry under Sinkhorn scaling

Blake Stone — January 1, 2027

## Abstract

For an arbitrary finite nonnegative matrix with no zero row or column and arbitrary positive prescribed row and column marginals, we determine the linear and logarithmic asymptotic growth rates of the usual cumulative Sinkhorn scaling multipliers, including the infeasible case. The classical alternating-normalization limit decomposes into positive-support components with constant row-density ratios. Entries crossing distinct density classes decay exponentially at an explicit ratio; within a density class every vanishing entry has an exact polynomial decay exponent determined by a weighted minimum-norm margin problem on a directed acyclic graph. In particular every entry that vanishes in the limit is \(O(1/k)\) after \(k\) iterations. The proof strengthens the limit decomposition by using summability of the squared marginal errors and a self-contained asymptotic analysis of an exponential-gradient iteration with converging coefficients and summable perturbations. For bipartite matching this proves, with a quantitative rate, the empirical observation left open by Panagiotas and Uçar in 2020: edges not contained in any maximum-cardinality matching vanish under Sinkhorn scaling, even for graphs with no perfect matching. It also gives a complete dichotomy for convergence of the full matrices to their two limits: exponential convergence if all vanishing entries connect different density classes, and exact order \(1/k\) otherwise. This extends the sharp feasible-marginal rate due to Qu–Galichon–Gao–Ugander and Wang to a complete fixed-instance matrix-rate law, including infeasible inputs and unequal marginal totals. The same rate law determines all finite exponential and logarithmic growth exponents of normalized Fitness–Complexity scores. No uniform polynomial-in-input-size bound on the hidden constants is asserted.

## 1. Setup and statement

Let \(A\in\mathbb R_{\ge0}^{n\times m}\) have no zero row or column. Let \(r_i>0\), \(c_j>0\) be the prescribed row and column marginals, with totals \(R=\sum_i r_i\), \(C=\sum_j c_j\). We permit \(R\ne C\). A row normalization \(R_r\) multiplies row \(i\) by \(r_i\) divided by its current row sum; a column normalization \(C_c\) is defined symmetrically. Starting with column normalization, use exactly the convention of Hayashi–Hirai–Sakabe [HHS, Eq. (2.6)]:
\[
 N_0=C_c(A),\qquad M_k=R_r(N_k),\qquad N_{k+1}=C_c(M_k),
 \qquad p_i(k)=\sum_j N_{k,ij}.
\tag{1}
\]
For clarity, \(p(k)\) consists of the row sums of the **column-normalized** matrix. All positive entries of \(A\) remain positive at every finite iteration.

A canonical cumulative row-log vector \(x(k)\) for this convention is given by
\[
 x_i(0)=0,\quad x_i(k+1)=x_i(k)+\log(r_i/p_i(k)),\quad
 Z_j(k)=\sum_l A_{lj}\exp x_l(k),\quad
 N_{k,ij}=c_j A_{ij}\exp x_i(k)/Z_j(k).
\tag{2}
\]
This is proved by immediate substitution into the two normalizations; the cumulative column multipliers with this convention are \(c_j/Z_j(k)\). All logarithms are natural.

The classical Sinkhorn pair-limit theorem (Csiszár–Tusnády [CT], Gietl–Reffel [GR], Aas [Aas], HHS Theorem 2.10) gives \(M_k\to M_*\), \(N_k\to N_*\), and \(p(k)\to p_*=N_*1\). Their two limits are not necessarily equal. Form the bipartite graph on the rows and columns with edges \(N_{*,ij}>0\). Let its connected components be \(\alpha\), with row set \(I_\alpha\) and column set \(J_\alpha\). Define
\[
 R_\alpha=\sum_{i\in I_\alpha}r_i,\quad
 C_\alpha=\sum_{j\in J_\alpha}c_j,\quad
 \rho_\alpha=C_\alpha/R_\alpha,\quad
 d_\alpha=-\log\rho_\alpha,\quad
 D_\alpha=C_\alpha.
\tag{3}
\]
Every row and every column is in such a component; this is proved below using the positive marginals and the known limit. These are the fine positive-support components, not just the larger equal-density classes. HHS Theorem 3.6 gives a combinatorial description by refining principal-partition blocks. We will use the actual components of the limit directly, rather than reprove that description.

For an original positive entry \(A_{ij}>0\) with \(i\in I_\alpha,j\in J_\beta\), call \(\alpha\to\beta\) a cross-component edge if \(\alpha\ne\beta\). On the components with one fixed value of \(\rho\), define the directed graph of such edges having both endpoints in that class. Repeated original positive edges between the same components can be combined into one directed edge. Each graph is acyclic, as proved below.

In each fixed-density class separately, define the unique number vector \(m=(m_\alpha)\) solving
\[
 \boxed{\ \min\ \frac12\sum_\alpha D_\alpha m_\alpha^2
      \quad\text{subject to }m_\beta-m_\alpha\ge1
           \quad\text{for every same-density edge }\alpha\to\beta.\ }
\tag{4}
\]
If there are no such edges, put \(m_\alpha=0\) on that class. The acyclicity makes the constraints feasible by topological ordering, and the strictly positive weights make the minimizer unique.

**Theorem 1 (exact rate law).** For every specified matrix and positive marginals as above, as \(k\to\infty\) the following hold.

* For every \(i\in I_\alpha\), \(x_i(k)=d_\alpha k+m_\alpha\log k+O(\sqrt{\log k})\). For every \(j\in J_\beta\), \(\log(c_j/Z_j(k))=-d_\beta k-m_\beta\log k+O(\sqrt{\log k})\).
* For \(A_{ij}>0\) in \(I_\alpha\times J_\beta\),
\[
 \log N_{k,ij}
   =(d_\alpha-d_\beta)k+(m_\alpha-m_\beta)\log k
       +O(\sqrt{\log k}).
\tag{5}
\]
The same formula holds for \(M_{k,ij}\).
* If \(\alpha=\beta\), then \(N_{k,ij}\) converges to a strictly positive value, and so does \(M_{k,ij}\). If \(\alpha\ne\beta\) then the limits are zero. Every cross-component edge has \(\rho_\alpha\ge\rho_\beta\). If strict inequality holds, the exact exponential rate is
\[
 \lim_{k\to\infty}N_{k,ij}^{1/k}
       =\lim_{k\to\infty}M_{k,ij}^{1/k}
       =\rho_\beta/\rho_\alpha<1.
\tag{6}
\]
If \(\rho_\alpha=\rho_\beta\) the exact polynomial exponent is
\[
 \lim_{k\to\infty}\frac{-\log N_{k,ij}}{\log k}
  =\lim_{k\to\infty}\frac{-\log M_{k,ij}}{\log k}
  =m_\beta-m_\alpha\ge1.
\tag{7}
\]
* Every vanishing original entry is \(O(1/k)\), and their total mass is \(O(1/k)\) in either sequence. This last estimate is proved separately from (5); (5) alone with its error term would only give \(k^{-1+o(1)}\) for exponent 1.

All constants in the error estimates may depend on the fixed matrix and marginals. If marginals are rational, (3) is rational, (4) is an ordinary strictly convex rational quadratic program, and its minimizing \(m\) has rational entries (solve the stationarity equations on an independent tight constraint set). The law uses only the fine component structure and prescribed marginals, not the positive numerical values in \(A\). In light of the support-based partition theorem [HHS, Theorem 3.6], these leading rates are combinatorial even when the positive entries vary. We make no claim of a finite, input-uniform convergence threshold or of computational complexity for approximating the current iterates to these rates.

## 2. The antecedent convergence theorem and summable error

We state precisely the classical information-geometric input. The source Hayashi–Hirai–Sakabe, *Finding Hall blockers by matrix scaling*, [arXiv:2204.07425](https://arxiv.org/pdf/2204.07425), §2.2 explicitly permits \(R\ne C\). Define \(\mathcal R,\mathcal C\) to be the nonnegative matrices supported on \(A\) with row sums \(r\), column sums \(c\), respectively. For their entropy notation let
\[
 \mathsf D(P\|Q)=\sum_{ij}P_{ij}\log(P_{ij}/Q_{ij})
\]
with the standard zero conventions. When the totals differ this need not be nonnegative; the lower bound \(\mathsf D(P\|Q)\ge C\log(C/R)\) for \(P\in\mathcal C,Q\in\mathcal R\) follows from log-sum. The source's convergence Theorem 2.10 gives the limit pair \((M_*,N_*)\) minimizing \(\mathsf D(N\|M)\) on \(\mathcal R\times\mathcal C\). Its Lemma 2.12 says that
\[
 \mathsf D(N_k\|M_k)=\mathsf D(p(k)\|r)
   =\sum_i p_i(k)\log(p_i(k)/r_i),\quad
 \mathsf D(N_*\|M_*)=\mathsf D(p_*\|r)=\min_{p\in\mathcal P}\mathsf D(p\|r),
\tag{8}
\]
where \(\mathcal P=\{N1:N\in\mathcal C\}\). This is also immediate from row normalization and the block-sum entropy identity. The source's Theorem 2.10 and the block-diagonal limit structure in Theorem 3.6 are important prior results; we do not claim them as new.

A crucial summability fact, stronger than merely applying the displayed rate in HHS Lemma 2.9, is already implicit in their five-point inequality. In §2.2, Proof of Lemma 2.9 (printed pp. 7–8), they give for \(k\ge1\)
\[
 0\le \mathsf D(N_k\|M_{k-1})-\mathsf D(N_*\|M_*)
 \le\mathsf D(N_*\|M_{k-1})-\mathsf D(N_*\|M_k).
\tag{9}
\]
In addition \(\mathsf D(N_k\|M_k)\le \mathsf D(N_k\|M_{k-1})\), since \(M_k\) minimizes the divergence for fixed \(N_k\) over \(\mathcal R\). Telescoping (9) yields
\[
 \sum_{k\ge1}\bigl[\mathsf D(p(k)\|r)-\mathsf D(p_*\|r)\bigr]<\infty.
\tag{10}
\]
Indeed the initial divergence is finite because \(M_0\) is positive on the entire original support, and the final divergence is bounded below by the log-sum bound. Each summand is nonnegative by (8). This is precisely the summation *before* dividing by \(k\) in the source proof; no unproved rate theorem is introduced.

The marginal minimizer \(p_*\) has every coordinate positive. For example \(p(0)\in\mathcal P\) has every coordinate positive because \(A\) has no zero row. If a minimizing coordinate were zero, mixing the minimizer with \(p(0)\) by a small factor \(\varepsilon>0\) would introduce a strictly negative term asymptotic to \(c'\varepsilon\log\varepsilon\), \(c'>0\), while the change in the originally positive coordinates is \(O(\varepsilon)\). This contradicts minimality. The objective is strictly convex on \(\mathcal P\), so \(p_*\) is unique.

Every coordinate of \(p\in\mathcal P\) lies in \([0,C]\). At positive coordinates the Hessian of the function in (8) is \(\operatorname{diag}(1/p_i)\), at least \(I/C\). Its Taylor inequality along the segment from \(p_*\) to \(p(k)\), together with nonnegativity of the first-order term at the minimizer, gives
\[
 \mathsf D(p(k)\|r)-\mathsf D(p_*\|r)
       \ge\frac1{2C}\|p(k)-p_*\|_2^2 .
\]
The segment is positive since both endpoints are positive. From (10),
\[
                  \sum_{k\ge0}\|p(k)-p_*\|_2^2<\infty.
\tag{11}
\]
This consequence of the classical telescope is the source of a summable nonlinear error in our later expansion.

The column marginals of \(N_*\) are the strictly positive \(c_j\), and its row marginals \(p_{*i}\) are all strictly positive. Thus every vertex belongs to a positive-support component. The limit of the row-normalization relation gives
\(M_{*,ij}=r_iN_{*,ij}/p_{*i}\). Every column of \(M_*\) is positive in sum because the same is true of \(N_*\) and all row factors are positive. Taking the limit of the next column normalization \(N_{k+1}=C_c(M_k)\) is therefore also legitimate. For every edge \(N_{*,ij}>0\), writing \(q_{*j}=\sum_iM_{*,ij}\), it follows that
\[
                  p_{*i}/r_i=c_j/q_{*j}.
\tag{12}
\]
Thus this ratio is constant on each connected component \(\alpha\). Summing its row and column totals in that component identifies the constant as \(\rho_\alpha\) in (3).

## 3. Internal log offsets and the density-oriented graph

For each fine component define the weighted row-log mean
\[
 y_\alpha(k)=R_\alpha^{-1}\sum_{i\in I_\alpha}r_i x_i(k).
\tag{13}
\]
All the differences \(x_i(k)-y_\alpha(k)\), \(i\in I_\alpha\), converge to finite constants. Indeed if rows \(i,l\) share a column \(j\) along positive-limit edges, (2) gives
\[
 \exp(x_i(k)-x_l(k))=
 \frac{N_{k,ij}A_{lj}}{N_{k,lj}A_{ij}},
\]
which tends to a strictly positive finite limit. Row pairs in one connected bipartite component can be linked by such shared-column steps. Hence every within-component row-log difference converges. Taking their fixed weighted mean proves the claim, which also covers singleton row sets.

For \(j\in J_\beta\), take any row \(l\in I_\beta\) for which \(N_{*,lj}>0\). Equation (2) then gives
\[
 Z_j(k)e^{-y_\beta(k)}
   =\frac{c_j A_{lj}\exp(x_l(k)-y_\beta(k))}{N_{k,lj}}
   \longrightarrow z_j>0.
\tag{14}
\]
For any original positive entry \(A_{ij}>0\), \(i\in I_\alpha,j\in J_\beta\), we conclude
\[
 N_{k,ij}=\kappa_{ij}(k)\exp(y_\alpha(k)-y_\beta(k)),
 \qquad \kappa_{ij}(k)\longrightarrow\kappa_{ij}>0 .
\tag{15}
\]
In particular any positive original entry inside the same component has positive limit, and every cross-component entry has zero limit by definition of the components.

By (2),(12) the one-step increment in each \(x_i\) tends to \(d_\alpha=-\log\rho_\alpha\). Its Cesàro average and (13) give
\[
 y_\alpha(k)/k\to d_\alpha .
\tag{16}
\]
If \(A_{ij}>0\) crosses from \(\alpha\) to \(\beta\), (15),(16) show that \(d_\alpha-d_\beta\le0\); otherwise the entry would be unbounded, although it is always at most \(c_j\). Thus \(\rho_\alpha\ge\rho_\beta\). When this is strict, (15),(16) already show exponentially small mass, namely \(N_{k,ij}=\exp(-(d_\beta-d_\alpha)k+o(k))\). In particular the sequence of cross-density masses is summable.

When the densities are equal, every cross-component edge satisfies \(y_\alpha(k)-y_\beta(k)\to-\infty\) by (15) and its zero limit. If a directed cycle existed in a same-density class, summing those differences along it would give identically zero, whereas every term tends to negative infinity. This proves acyclicity. The conclusions so far use the qualitative pair limit and ordinary averaging only. They generalize the classical upper-triangular block depiction without assuming a particular choice of block ordering.

## 4. Exponential-gradient dynamics on the same-density DAG

Fix one density value \(\rho\) and index all components of that value, including isolated ones. Set \(\tilde y_\alpha(k)=y_\alpha(k)-d_\alpha k\), so the same linear drift has been removed throughout the class. Write \(a_{\alpha\beta}(k)\) for the sum of \(\kappa_{ij}(k)\) in (15) over the original entries from component \(\alpha\) to component \(\beta\). For each existing same-density edge this is strictly positive and converges to a strictly positive finite limit \(a_{\alpha\beta}\). There are finitely many such edges.

The expansion of the mean update (13), using the exact log update (2) and \(p_{*i}=\rho r_i\), gives
\[
 \begin{aligned}
 \tilde y_\alpha(k+1)-\tilde y_\alpha(k)
 &= -\frac1{R_\alpha}\sum_{i\in I_\alpha}r_i
                  \log(1+(p_i(k)-p_{*i})/p_{*i})\\
 &= -\frac1{D_\alpha}\sum_{i\in I_\alpha}(p_i(k)-p_{*i})
                         +\epsilon^0_\alpha(k).
 \end{aligned}
\tag{17}
\]
For all sufficiently large \(k\), the Taylor remainder has magnitude at most a fixed constant times \(\sum_i(p_i(k)-p_{*i})^2\), because all \(p_{*i}>0\) and \(p_i(k)\to p_{*i}\). The remainder sequence is absolutely summable by (11); any finite initial portion can be included.

There is an exact balance equation for the sum in (17). Since \(D_\alpha=C_\alpha=\sum_{j\in J_\alpha}c_j\) and every \(N_k\) has these fixed column sums,
\[
 \sum_{i\in I_\alpha}(p_i(k)-p_{*i})
     =\sum_{\beta\ne\alpha}\!\!\sum_{i\in I_\alpha,j\in J_\beta}N_{k,ij}
      -\sum_{\beta\ne\alpha}\!\!\sum_{i\in I_\beta,j\in J_\alpha}N_{k,ij}.
\tag{18}
\]
Cross-density entries in this formula are exponentially small as proved in §3, so all their contributions form another absolutely summable error. Same-density entries have \(y_\alpha-y_\beta=\tilde y_\alpha-\tilde y_\beta\). For the column vector \(\tilde y\) on the fixed density group, let \(D\) be the diagonal matrix with components \(D_\alpha\). Define
\[
 z_k=D^{1/2}\tilde y(k),\qquad
 v_{\alpha\beta}=D^{-1/2}(e_\beta-e_\alpha).
\]
With \(e_\alpha\) the usual standard basis, substitute (15),(18) into (17) to obtain the exact update
\[
 z_{k+1}=z_k+\sum_{(\alpha,\beta)}a_{\alpha\beta}(k)
                    e^{-v_{\alpha\beta}\cdot z_k}v_{\alpha\beta}
                      +\epsilon_k,
 \qquad \sum_{k\ge0}\|\epsilon_k\|<\infty.
\tag{19}
\]
The sign is important: positive mass outside the component reduces its row-log mean, whereas incoming mass increases it, so the vector points from the earlier to the later component in the directed graph. The actual coefficients come from (15), and are not held constant prematurely.

If the class has no edges, (19) immediately gives a bounded convergent vector and the conclusion \(m=0\) there. Otherwise the directed acyclic graph gives a vector \(v\) with \(v_{\alpha\beta}\cdot v\ge 1\) for every edge (assign increasing topological numbers and multiply by \(D^{1/2}\)). Denote by \(\widehat z\) the unique minimum Euclidean norm vector meeting all those inequalities. Its coordinates \(\widehat z_\alpha/\sqrt{D_\alpha}\) are exactly the vector \(m\) of (4). In addition,
\[
       e^{-v_{\alpha\beta}\cdot z_k}
        = \exp(y_\alpha(k)-y_\beta(k))\longrightarrow0
\tag{20}
\]
since each such positive entry of \(A\) vanishes.

We supply a self-contained general lemma for (19). It is related in spirit to the max-margin implicit bias for logistic/exponential losses (Soudry et al.; Ji–Telgarsky), but we give the proof allowing the varying positive coefficients and summable errors that actually arise in scaling.

**Lemma 2 (asymptotic direction for an exponential-gradient iteration).** Let \(v_1,\ldots,v_J\in\mathbb R^q\) be nonempty and strictly linearly separable in the sense that some \(z\) satisfies \(v_j\cdot z\ge1\) for all \(j\). Suppose
\[
 z_{k+1}=z_k+\sum_j a_j(k)e^{-v_j\cdot z_k}v_j+\epsilon_k,\quad
 a_j(k)\to a_j\in(0,\infty),\quad
 \sum_k\|\epsilon_k\|<\infty,\quad
 e^{-v_j\cdot z_k}\to0\quad\text{for every }j.
\tag{21}
\]
Let \(\widehat z\) minimize \(\|z\|^2/2\) subject to \(v_j\cdot z\ge1\). Then
\[
 e^{-v_j\cdot z_k}=O(1/k)\quad\text{for each }j,\qquad
 z_k=\widehat z\log k+O(\sqrt{\log k}).
\tag{22}
\]
The bounded initial segment of the iteration is irrelevant.

**Proof.** First remove the summable errors. Put \(E_k=\sum_{\ell<k}\epsilon_\ell\), so \(E_k\) converges and is bounded. Replace \(z_k\) by \(z_k-E_k\) and replace the coefficients by \(a_j(k)e^{-v_j\cdot E_k}\); they still converge to strictly positive finite limits, and the exponential terms still tend to zero. There is now no error term. Adding the bounded sequence \(E_k\) at the end changes neither assertion, so rename the variables and assume exact update with no error.

Let \(F(z)=\sum_j a_j e^{-v_j\cdot z}\), where now \(a_j\) denotes the eventual coefficient limits. On the sequence \(F_k=F(z_k)\to0\). Because \(v_j\cdot\widehat z\ge1\),
\[
 \langle-\nabla F(z_k),\widehat z\rangle\ge F_k,\qquad
 \|\nabla F(z_k)\|\ge F_k/\|\widehat z\|.
\tag{23}
\]
Here \(\|\widehat z\|>0\) since there is at least one constraint. The exact step \(w_k=z_{k+1}-z_k\) has norm \(O(F_k)\) and
\(\|w_k+\nabla F(z_k)\|=o(F_k)\), because there are finitely many converging positive coefficients. On the segment from \(z_k\) to \(z_k+w_k\), the Hessian norm of \(F\) is at most \(C_1F_k\exp(C_2\|w_k\|)=O(F_k)\), by differentiating the finite exponential sum. Taylor's formula gives
\[
 F_{k+1}\le F_k+\nabla F(z_k)\cdot w_k+O(F_k\|w_k\|^2)
 \le F_k-c F_k^2
\tag{24}
\]
for some \(c>0\) and all sufficiently large \(k\): the inner product is \(-\|\nabla F(z_k)\|^2+o(F_k^2)\), and the remainder is \(O(F_k^3)\). Since \(F_{k+1}>0\), taking reciprocals yields \(F_{k+1}^{-1}-F_k^{-1}\ge c\). Therefore \(F_k=O(1/k)\); each individual exponential is at most \(F_k/\min_j a_j\). In particular for some constant \(C_3\),
\[
                  v_j\cdot z_k\ge\log k-C_3\quad(j=1,\ldots,J),
                  \qquad \|w_k\|=O(1/k).
\tag{25}
\]

To identify the exact direction, the finite convex quadratic program for \(\widehat z\) has a strictly feasible point by rescaling a feasible point. Its KKT conditions give nonnegative multipliers \(\lambda_j\), with \(\lambda_j=0\) unless \(v_j\cdot\widehat z=1\), and
\[
                         \widehat z=\sum_j\lambda_j v_j.
\tag{26}
\]
For \(b_k=z_k-\widehat z\log k\), from (25),(26) we have
\[
 \langle b_k,\widehat z\rangle
    =\sum_j\lambda_j(v_j\cdot z_k-\log k)\ge-C_3\sum_j\lambda_j.
\tag{27}
\]
Also, because \(v_j\cdot\widehat z\ge1\),
\[
 \begin{aligned}
 \langle b_k,w_k\rangle
 &\le\sum_j a_j(k)e^{-v_j\cdot z_k}(v_j\cdot z_k-\log k)\\
 &=k^{-1}\sum_j a_j(k)e^{-u_{j,k}}u_{j,k}
      \le C_4/k,\qquad u_{j,k}=v_j\cdot z_k-\log k .
 \end{aligned}
\tag{28}
\]
The last inequality is valid even when \(u\) is negative, since \(ue^{-u}\le 1/e\) for every real \(u\), and the coefficients are positive and bounded for all large \(k\). Write \(b_{k+1}=b_k+w_k-\widehat z\log(1+1/k)\). Squaring and using (25),(27),(28) gives
\[
 \|b_{k+1}\|^2\le\|b_k\|^2+C_5/k+O(1/k^2).
\]
Summing yields \(\|b_k\|=O(\sqrt{\log k})\), proving (22) after adding back the bounded error shift. \(\square\)

Apply Lemma 2 to (19),(20) separately in every density class. We obtain
\[
 y_\alpha(k)=d_\alpha k+m_\alpha\log k+O(\sqrt{\log k}).
\tag{29}
\]
The bounded within-component differences proved in §3 imply the same formula for \(x_i(k)\), and (14) gives the opposite formula for the column logs. Equations (15),(29) yield (5); multiplication of \(N_{k,ij}\) by \(r_i/p_i(k)\to r_i/p_{*i}>0\) gives the same formula for \(M_k\). This also gives (6),(7). More strongly Lemma 2's first assertion yields \(O(1/k)\) for same-density cross-component entries directly, through (15),(19); distinct-density entries were already exponentially small. There are finitely many entries, so their total mass is \(O(1/k)\). This completes the proof of Theorem 1.

### 4.1 Exact convergence-rate dichotomy for the entire matrices

The entry decay analysis also determines the *matrix* rate of convergence to the two limits, not only the multipliers or vanishing coordinates. This addresses an explicit question appearing in Baradat–Ventre, *Convergence of the Sinkhorn algorithm when the Schrödinger problem has no solution*, [arXiv:2207.02977v2, §5.2, p. 23](https://arxiv.org/pdf/2207.02977v2#page=23), published DOI10.5802/afst.1800. They describe the convergence rate in the approximately scalable but not scalable case as unknown, and their Proposition 25 recovers a linear rate **after** restricting the reference matrix to the limiting support. Since that paper, Qu–Galichon–Gao–Ugander [QGGU, Proposition 3, arXiv:2310.00260] obtained a lower order \(\Omega(1/k)\) in the merely approximately scalable case, and Wang [W, arXiv:2606.28973v1, Theorem 1.1, June 2026] established the matching \(O(1/k)\) rate for the marginal error and dual suboptimality in the feasible entropy-regularized transport case. Their sharp feasible-marginal rate and the classical linear convergence of exactly scalable matrices are direct antecedents. Wang's local analysis also uses the interaction DAG and treats in-support/off-support entries separately; this is a close methodological antecedent. Here our complete dichotomy treats the actual full-matrix norm and both marginal errors for the original unmodified iterates for every fixed input, including the genuinely infeasible case, where two different limits occur. We do not claim a first sharp rate for the feasible marginal error, or a stronger uniform iteration-complexity constant than Wang.

For clarity, write \(\|B\|_1=\sum_{ij}|B_{ij}|\) for the entrywise matrix norm, and \(q(k)=M_k^\top1\), \(q_*=M_*^\top1\) for the columns of the row-normalized iterates.

**Theorem 2 (whole-matrix dichotomy).** In the setup of Theorem 1, if there are no cross-component edges between components of equal density, there exist constants \(C_0,c_0>0\) (depending on the fixed instance) such that
\[
 \|N_k-N_*\|_1+\|M_k-M_*\|_1
       +\|p(k)-p_*\|_1+\|q(k)-q_*\|_1
       \le C_0e^{-c_0k}.                                             \tag{30a}
\]
Otherwise every one of these four nonnegative errors is \(\Theta(1/k)\). In particular in the merely approximately scalable but not exactly scalable case the rate of convergence of the original scaled matrix is exactly \(\Theta(1/k)\).

**Proof.** First we prove the stronger lower bound for the total same-density cross mass whenever one such edge exists. In the proof of Lemma 2 after removal of summable errors, \(\|w_k\|\le C F_k\) and \(F_k\to0\). Its finite exponential definition gives
\[
  |F_{k+1}-F_k|\le C' F_k\|w_k\|
       \exp(C''\|w_k\|)\le C'''F_k^2
\]
for all large \(k\), by integrating the gradient along the step, or applying the mean value theorem to each exponential. In particular \(F_{k+1}\ge F_k/2\) for sufficiently large \(k\), and
\[
 F_{k+1}^{-1}-F_k^{-1}
    \le 2C'''.
\]
Summing this inequality, and using the \(O(1/k)\) upper bound in Lemma 2, yields
\[
                              F_k=\Theta(1/k).                     \tag{30b}
\]
This is the loss on a fixed density group with at least one edge. The actual total same-density cross mass in \(N_k\) is \(\sum_e a_e(k)e^{-v_e\cdot z_k}\) before removal of the summable error. After that removal it is \(\sum_e \tilde a_e(k)e^{-v_e\cdot(z_k-E_k)}\), where \(\tilde a_e(k)\) converges to the strictly positive coefficient in \(F\). Consequently it is bounded above and below by positive constant multiples of \(F_k\) for all large \(k\). This proves \(\Theta(1/k)\) total same-density cross mass in \(N_k\). The row factors \(r_i/p_i(k)\) are bounded away from zero and infinity eventually, so the same holds for \(M_k\) on those edges. All these entries vanish in the limits, giving lower bounds of order \(1/k\) for each whole-matrix error.

We now prove upper bounds for the remaining, positive-limit entries. Fix a fine component \(\alpha\), abbreviated \(I,J\), and write \(\eta_i(k)=x_i(k)-y_\alpha(k)\), \(i\in I\). By (13), \(\sum_{i\in I}r_i\eta_i(k)=0\) and by §3 these coordinates converge to a vector \(\eta^*\) in that hyperplane. Define the internal column-normalized matrix for any \(\eta\) by
\[
 P_{ij}(\eta)=\frac{c_j A_{ij}e^{\eta_i}}{\sum_{l\in I}A_{lj}e^{\eta_l}},
       \quad i\in I,\ j\in J,\qquad
 \tilde p_i(\eta)=\sum_{j\in J}P_{ij}(\eta).
\]
All denominators and row sums are positive, because each row and column of the component has a positive-limit edge. The actual internal matrix \(N_{k,I,J}\) is obtained from \(P(\eta(k))\) by multiplying each column \(j\) by \(1-\sum_{l\notin I}N_{k,lj}/c_j\). Hence their entrywise norm difference is bounded by the total incoming cross mass. The actual \(p_i(k)\) additionally includes outgoing cross mass. Put \(h_k\) equal to the total cross-component mass of \(N_k\). Thus
\[
 \|N_{k,I,J}-P(\eta(k))\|_1\le h_k,\qquad
       \|p(k)|_I-\tilde p(\eta(k))\|_1\le 2h_k.                    \tag{30c}
\]
Limits in (30c) give \(P(\eta^*)=N_{*,I,J}\), \(\tilde p_i(\eta^*)=p_{*i}=\rho_\alpha r_i\). Define the weighted orthogonal projection \(\mathcal P_\alpha\) to the row-meanzero hyperplane by subtracting the \(r_i\)-weighted mean. The internal log-update map is
\[
 T(\eta)=\mathcal P_\alpha
      \bigl(\eta-\log(\tilde p(\eta)/r|_I)\bigr).
\]
The vector logarithm is entrywise. This map fixes \(\eta^*\) because \(\tilde p_i(\eta^*)/r_i\) is constant on the component. Equation (2) and (30c), with positive lower bounds on the actual and internal row sums near their limits, give the exact perturbed relation
\[
                  \eta(k+1)=T(\eta(k))+O(h_k).                    \tag{30d}
\]
All norms here are fixed finite-dimensional norms, so constants for log Lipschitz continuity and the projection are finite.

At \(\eta^*\), write \(p^*=\tilde p(\eta^*)\) and \(P^*=P(\eta^*)\). The derivative of \(\tilde p_i\) with respect to \(\eta_l\) is
\[
 \delta_{il}p^*_i-B_{il},\qquad
                  B_{il}=\sum_{j\in J}P^*_{ij}P^*_{lj}/c_j .
\]
Thus the derivative of \(\eta-\log(\tilde p(\eta)/r|_I)\) is \(J_0=\operatorname{diag}(p^*)^{-1}B\). The matrix \(B\) is symmetric positive semidefinite, and \(B1=p^*\) because each \(P^*\) column sums to \(c_j\). Hence \(J_0\) is row stochastic, self-adjoint and positive semidefinite in the weighted Euclidean norm with weights \(p^*_i\), which is a constant multiple of the \(r_i\)-weighted norm. It preserves their meanzero hyperplane. Its eigenvalue 1 is simple if there is more than one row, since the graph on rows sharing a positive column is connected (this follows from the definition of the fine bipartite component), and \(J_0\) is a nonnegative irreducible stochastic matrix. This simplicity can also be seen from the quadratic form of \(I-J_0\), a sum of nonnegative edge differences. Its other eigenvalues lie in \([0,1)\). Therefore the derivative of \(T\) on the meanzero space, which agrees there with \(J_0\) (the projection acts as the identity), has operator norm strictly below 1. This is the usual local stochastic Gram contraction for Sinkhorn on one support component. When the component has just one row, the meanzero subspace is zero and there is nothing to prove.

The derivative of \(T\) is continuous in this finite-dimensional neighborhood. Consequently some convex neighborhood of \(\eta^*\) in the hyperplane has a Lipschitz constant \(\theta_\alpha<1\) in the weighted Euclidean norm. The previously established convergence \(\eta(k)\to\eta^*\) puts all sufficiently late iterates there. Relation (30d) and the mean value estimate give
\[
 \|\eta(k+1)-\eta^*\|
       \le\theta_\alpha\|\eta(k)-\eta^*\|+C_\alpha' h_k .           \tag{30e}
\]
Theorem 1 proved \(h_k=O(1/k)\), and if there are no equal-density cross edges then §3 actually gives \(h_k=O(e^{-ck})\) for some \(c>0\) (zero mass trivially satisfies it as well). Iterating (30e) proves correspondingly \(O(1/k)\) or exponential convergence of the internal row offsets. For the first assertion, split the convolution sum at \(k/2\) to use a geometric bound for the early part and \(O(1/k)\) for the late part; for the second, choose a common rate factor strictly larger than both \(\theta_\alpha\) and \(e^{-c}\) but still less than one. Since \(P(\eta)\) is smooth and locally Lipschitz, (30c) now proves the same rates for the entire \(N_k\). Row normalization is locally Lipschitz near \(N_*\) because each \(p_{*i}>0\), giving the corresponding \(M_k\) estimate. Both \(p(k)\) and \(q(k)\) are linear marginals of these matrices, so their upper bounds follow as well.

For completeness, the marginal errors themselves have the matching lower bound in the equal-density-edge case. Take one density class with such an edge. On its acyclic graph assign topological numbers \(t_\alpha\) increasing by at least one along every same-density edge, and give them value zero outside that class. Multiply (18) by \(t_\alpha\) and sum in the class. The same-density terms give \(-\sum_{e=(\alpha,\beta)}(t_\beta-t_\alpha) N_k(e)\), where \(N_k(e)\) denotes the total mass on that edge between components. The cross-density terms are exponentially small, including those connecting to other classes. The magnitude is therefore at least the total same-density cross mass of that class minus exponentially small error, which by (30b) is bounded below by \(c/k\) for some positive \(c\) eventually. The left side is at most \((\max_\alpha|t_\alpha|)\|p(k)-p_*\|_1\) in magnitude, proving its lower bound. For \(M_k\), use that its row sums are \(r\) and the total of \(q_*\) on \(J_\alpha\) is \(R_\alpha\). The exact analogous balance is
\(\sum_{j\in J_\alpha}(q_j(k)-q_{*j})=\hbox{incoming cross mass}-\hbox{outgoing cross mass}\).
The same topological test, now with reversed sign and \(M_k(e)\), proves the \(q(k)\) lower bound.

Finally when \(A\) is approximately scalable with the prescribed row and column marginals, \(N_*=M_*\) and \(p_*=r\) by the known pair limit, so every density is 1. If it is exactly scalable, the limiting support equals the original support; there is no cross-component edge. If it is merely approximately scalable, some original positive edge must vanish. One can see the latter directly from HHS Theorem 3.6, or from the convergent internal log offsets (13)–(15): if none vanished, there would be no cross-component edge, and the finite limiting offsets and column factors (14) would give a positive diagonal scaling on each component with the exact prescribed marginals and all the original edges. This contradicts failure of exact scalability. Thus the merely approximately scalable case has an equal-density cross edge and falls precisely in the \(\Theta(1/k)\) alternative. The theorem is proved. \(\square\)

This extends the sharp feasible marginal-rate results of QGGU and Wang and the earlier Baradat–Ventre support-restricted linear convergence analysis to the full-matrix dichotomy for the **original** algorithm even in the nonscalable regime. It says exactly when a nonscalable pair of limits can still be approached exponentially: only cross-density edges disappear. Local linear convergence on an already scalable support is classical (including [BV, Proposition 25] after deleting the vanishing edges), but the proof above controls the perturbation from retaining those edges. As previously, there is no assertion of a bound polynomial in the input encoding for the instance-dependent constants, or that the exponential rate is uniform over the scalable-support components.

## 5. Bipartite maximum matchings: the empirical observation with a rate

Panagiotas and Uçar, *Engineering Fast Almost Optimal Algorithms for Bipartite Graph Matching*, ESA 2020, DOI [10.4230/LIPIcs.ESA.2020.76](https://doi.org/10.4230/LIPIcs.ESA.2020.76), [actual paper p. 76:20](https://drops.dagstuhl.de/storage/00lipics/lipics-vol173-esa2020/LIPIcs.ESA.2020.76/LIPIcs.ESA.2020.76.pdf#page=20), discuss scaling sparse bipartite graphs without perfect matchings. They report empirically that the algorithm tends to zero out entries that cannot be put into a maximum-cardinality matching, and explicitly leave a theoretical demonstration open. In 2024 the HHS decomposition became a direct route to their qualitative observation, as shown here. The stronger result of our rate law is the quantitative decay and the two-scale classification; the basic component decomposition is not an original claim.

**Corollary 3.** Take \(r_i=c_j=1\), so a rectangular as well as a square bipartite graph is permitted. For any positive entry whose edge belongs to no maximum-cardinality matching of the original support graph, both \(N_{k,ij}\) and \(M_{k,ij}\) are \(O(1/k)\). The total scaled mass on all these edges is \(O(1/k)\). Every such edge has the exact exponential or polynomial exponent of (6),(7). This also covers graphs with no perfect matching.

**Proof.** Delete isolated vertices first, since they never belong to a matching and cannot be normalized. For a component \(\alpha\) the limit submatrix \(N_*\) has row sums \(\rho_\alpha=|J_\alpha|/|I_\alpha|\) and column sums 1. Scale that submatrix by \(\min(1,1/\rho_\alpha)\), obtaining a fractional matching with all row and column sums at most one, of total weight \(\min(|I_\alpha|,|J_\alpha|)\). All positive-limit entries are positive in this fractional matching. By integrality of the bipartite matching polytope, it is a convex combination of maximum-cardinality integral matchings of the component: each constituent matching has cardinality at most the displayed weight, and the weighted average equals that weight, so every positive-weight constituent has the maximum size. In particular every positive-limit edge in each component belongs to one such matching.

The sum of these component maxima is a global maximum for the original graph. For a vertex cover take all **rows** in components with \(\rho_\alpha\ge1\), and all **columns** in components with \(\rho_\alpha<1\). Its size equals \(\sum_\alpha\min(|I_\alpha|,|J_\alpha|)\). It covers every within-component edge. An uncovered cross-component edge would go from a component with \(\rho_\alpha<1\) to a component with \(\rho_\beta\ge1\), contradicting \(\rho_\alpha\ge\rho_\beta\) proved in §3. It is therefore a vertex cover of the whole support graph. The union of the componentwise maximizing matchings reaches its size, proving maximal cardinality (by the elementary weak vertex-cover bound, without any need for a further optimality theorem).

Thus any edge with positive limit belongs to a global maximum matching, by choosing a component maximum that contains it and arbitrary other component maxima. Every edge belonging to no such matching must be a vanishing cross-component edge. The rate and total mass conclusions follow from Theorem 1. \(\square\)

The converse of the qualitative observation is false: some edges contained in a maximum matching also vanish. For example take the \(3\times5\) support in which row 1 has columns 1,2,3 and rows 2,3 each have columns 3,4,5. All three rows can be matched using row 1–column 3. However column normalization requires \(p_1\ge2\) from columns 1,2 alone. The feasible marginal \(p_*=(2,3/2,3/2)\) uniquely minimizes \(\sum_i p_i\log p_i\): for fixed \(p_1\), convexity balances the other two, and for \(p_1\ge2>5/3\) the balanced objective strictly increases. Hence in the limit all mass of row 1 comes from columns 1,2 and its allowed edge to column 3 vanishes. Here it vanishes exponentially with base \( (3/2)/2=3/4\). Adding a disjoint component of three rows adjacent to one new column makes the example square \(6\times6\) with no perfect matching; the same cross edge still belongs to a maximum matching yet vanishes. This emphasizes the distinction between the finer density/face limit and the maximum-matching support alone.

## 6. Examples and checks of the rate law

For the upper triangular \(2\times2\) matrix
\[
 A=\begin{pmatrix}1&1\\0&1\end{pmatrix},\quad r=c=(1,1),
\]
the limit is the identity, with two components of density 1 and weights \(D_\alpha=1\). The one constraint in (4) gives \(m_1=-1/2,m_2=1/2\). The vanishing upper-right entry has exponent 1. In fact if \(q_k=\exp(x_1(k)-x_2(k))\), exact normalization gives \(q_{k+1}=q_k/(1+2q_k)\), \(q_0=1\), so \(q_k=1/(2k+1)\) and \(N_{k,12}=1/(2k+2)\). This proves the general total \(O(1/k)\) decay order cannot be improved uniformly across all fixed matrices even when there is a perfect matching.

For the \(3\times3\) upper triangular all-ones matrix (ones in every position on or above the diagonal, zero elsewhere), the limit is again the identity. Its same-density DAG has edges \(1\to2,2\to3,1\to3\). The unique minimum norm solution of (4) is \(m=(-1,0,1)\). Thus the entries in positions \((1,2),(2,3)\) have exponent 1, whereas \((1,3)\) has exponent 2. More generally for the \(n\times n\) upper triangular all-ones matrix, the diagonal limit has equal weights and the margin constraints include all successive differences at least 1. The centered arithmetic progression \(m_i=i-(n+1)/2\) minimizes the norm: write \(m_i=m_i^0+d_i\) with \(d_i\) nondecreasing. The term \(\sum_i m_i^0d_i\ge0\) is the ordinary increasing-sequence covariance (their centered first sequence has zero sum), and \(\sum_i d_i^2\ge0\). Thus every entry at distance \(j-i\) above the diagonal has exact power \(j-i\). This illustrates why the vanishing level is not captured by a single worst-case \(1/k\) upper bound.

When densities differ, the example in §5 gives an exact exponential base \(3/4\) in an allowed but vanishing edge, and the remaining within-component entries stay positive. These examples are analytic consequences and tests of the sign and normalization of (4)–(7); no computational sampling is needed for their validity.

## 7. Fitness–Complexity rates on arbitrary bipartite matrices

The Fitness–Complexity iteration of economic complexity is closely related. The precise equivalence with Sinkhorn is established in *Equivalence between the Fitness-Complexity and the Sinkhorn-Knopp algorithms*, [DOI 10.1088/2632-072X/ad2697](https://doi.org/10.1088/2632-072X/ad2697). Pugliese–Zaccaria–Pietronero, *On the convergence of the Fitness-Complexity Algorithm*, [arXiv:1410.0249v2](https://arxiv.org/pdf/1410.0249v2), 2014, §§3.2–3.3 explicitly analyze power and exponential convergence in several ordered matrix families, and §3.4 tests broader predictions numerically. These are substantive antecedents to the interpretation here; the new result is the general per-component exponent problem (4), not the observation that power and exponential decay can both occur.

To state a precise formulation, take \(r_i=c_j=1\) and normalize a positive vector by its arithmetic mean (any fixed positive normalization weights would give the same exponents). Let the positive Fitness and Complexity scores \(f,q\) follow the sequential pair update
\[
 q_j(k)\ \propto\ \left(\sum_i A_{ij}/f_i(k)\right)^{-1},\qquad
 f_i(k+1)\ \propto\ \sum_j A_{ij}q_j(k),
\tag{30}
\]
where each vector is normalized separately. From (2), \(\exp x_i(k+1)=\bigl(\sum_j A_{ij}/Z_j(k)\bigr)^{-1}\) when these marginals equal one, so
\[
 f_i(k)\propto e^{-x_i(k)},\qquad q_j(k)\propto Z_j(k)^{-1}.
\tag{31}
\]
One may start with any positive \(f\); this merely chooses a different finite initial row-log vector. The entire proof of Theorem 1 works with any such vector, since it replaces \(A\) by a positive row scaling with identical support, and all inputs and estimates remain valid.

Let \(d_{\min}=\min_\alpha d_\alpha\), and \(m_{\min}=\min\{m_\alpha:d_\alpha=d_{\min}\}\). The finite vector normalizer in each of (31) has logarithm \(-d_{\min}k-m_{\min}\log k+O(\sqrt{\log k})\), since every component contains both rows and columns, each has the expansion (29), and a finite sum is bounded by its maximum times its number of terms. Hence for every row in component \(\alpha\) and every column in component \(\beta\),
\[
 \begin{aligned}
 \log f_i(k)&=(d_{\min}-d_\alpha)k+
                     (m_{\min}-m_\alpha)\log k+O(\sqrt{\log k}),\\
 \log q_j(k)&=(d_{\min}-d_\beta)k+
                     (m_{\min}-m_\beta)\log k+O(\sqrt{\log k}).
 \end{aligned}
\tag{32}
\]
This specifies the exact exponential and logarithmic power exponents of the normalized scores for arbitrary finite nonnegative input with nonzero margins. Negative first exponent gives exponential decay, and when that exponent is zero a negative second exponent gives polynomial decay with the indicated logarithmic exponent. If both exponents vanish the conclusion is only subpolynomial on the log scale; we do not assert a positive limit or eventual ranking in that case.

In the commonly used *simultaneous* update, calculate the next Fitness from the old Complexity, and the next Complexity from the old Fitness. Eliminating the other vector gives two-step recursions. Each even or odd Fitness subsequence is exactly (30) with a positive starting seed, so (32) holds along those subsequences when indexed by their number of full two-step updates. Complexity subsequences follow analogously by one update from the corresponding Fitness subsequence. Re-expressing in the count of simultaneous steps divides the coefficients of \(k\) by two and changes the \(\log k\) term by at most an additive constant. This conclusion concerns the sequential/simultaneous variants just defined, not other damped or nonlinear economic complexity algorithms.

## 8. Sources, scope and priority

* [PU] I. Panagiotas and B. Uçar, *Engineering Fast Almost Optimal Algorithms for Bipartite Graph Matching*, ESA 2020, pp. 76:1–76:23, DOI10.4230/LIPIcs.ESA.2020.76. Actual p. 76:20 explicitly reports the disallowed-maximum-matching observation and leaves theoretical demonstration open.
* [HHS] K. Hayashi, H. Hirai, K. Sakabe, *Finding Hall blockers by matrix scaling*, Mathematics of Operations Research 49(4) (2024), 2166–2179, https://arxiv.org/pdf/2204.07425 . Actual §2.2 Eqs. (2.6)–(2.9), Proposition 2.8, proof of Lemma 2.9 p.8, Theorem 2.10 and Lemma 2.12; §3 Theorems 3.4/3.6 give the refined DM/parametric partition and Sinkhorn limits. We explicitly use their entropy telescope and limit theorem.
* [BV] A. Baradat and E. Ventre, *Convergence of the Sinkhorn algorithm when the Schrödinger problem has no solution*, arXiv:2207.02977v2, https://arxiv.org/pdf/2207.02977v2 ; Annales de la Faculté des sciences de Toulouse, DOI10.5802/afst.1800. Actual §5.2, p.23, records the then-unknown original merely approximately scalable rate; Proposition 25 proves exponential convergence after restriction to the limiting support. The later sharp feasible-rate results [QGGU,W] precede this work; our Theorem 2 extends the rate classification to the original unmodified infeasible iterates.
* [QGGU] Z. Qu, A. Galichon, W. Gao, J. Ugander, *On Sinkhorn's Algorithm and Choice Modeling*, Operations Research, 2026, arXiv:2310.00260, https://arxiv.org/pdf/2310.00260 . Actual §5.3/Proposition 3 p.29 gives the order \(\Omega(1/k)\) for a vanishing entry in the weakly scalable but not directly scalable case; §5.4/Theorem 4 gives the sharp linear contraction spectrum in the exactly scalable setting.
* [W] G. Wang, *Sharp \(O(1/k)\) convergence rate for the Sinkhorn algorithm via a local analysis*, arXiv:2606.28973v1, June 2026, https://arxiv.org/pdf/2606.28973 . Actual §1 assumes feasibility and Theorem 1.1 establishes the matching marginal upper rate; §3 uses the DM interaction DAG and local analysis, and §4 distinguishes further questions. His preceding arXiv:2604.26265 gave an almost-sharp log-loss bound. Both are explicitly credited. Our nonscalable two-limit setting is not the entropically penalized unbalanced Sinkhorn variant mentioned in that paper's conclusion.
* [Aas] E. Aas, *Limit points of the iterative scaling procedure*, Annals of Operations Research 215 (2014), 15–23, DOI10.1007/s10479-013-1416-2. Earlier block structure of these limits.
* [CT] I. Csiszár and G. Tusnády, *Information geometry and alternating minimization procedures*, Statistics and Decisions, Supplement Issue 1 (1984), 205–237. [GR] C. Gietl and S. Reffel, iterative proportional fitting as alternating minimization, 2013, as referenced in HHS §2.2. Classical information-geometric convergence/three-, four-, five-point identities.
* D. Soudry et al., *The implicit bias of gradient descent on separable data*, Journal of Machine Learning Research 19(70) (2018), https://jmlr.org/papers/v19/18-188.html ; Z. Ji and M. Telgarsky, *The implicit bias of gradient descent on nonseparable data*, arXiv:1803.07300. Classical maximum-margin implicit-bias phenomena are credited; Lemma 2 supplies a self-contained derivation specifically allowing converging positive coefficients, summable perturbations, and the exact \(O(1/k)\) needed here.
* E. Pugliese, A. Zaccaria and L. Pietronero, *On the convergence of the Fitness-Complexity Algorithm*, arXiv:1410.0249v2, https://arxiv.org/pdf/1410.0249v2 , especially §§3.2–3.4; and *Equivalence between the Fitness-Complexity and the Sinkhorn-Knopp algorithms*, DOI10.1088/2632-072X/ad2697. Special power/exponential rates and the equivalence are antecedents, not claims of originality.

The contribution is the exact entry-wise linear and logarithmic asymptotics, the weighted DAG margin characterization, the separate summable-error descent argument giving \(O(1/k)\) on every disappearing entry, and the complete whole-matrix convergence-rate dichotomy. The matching application follows qualitatively from the existing limit structure; our quantitative strengthening uses the new rate analysis. It is not asserted that all maximum-matching-allowed edges survive, or that the algorithm supplies a practically efficient cutoff for arbitrary supports. For already exactly scalable matrices, classical linear convergence is an antecedent; our result mainly concerns disappearing entries of nonscalable or merely approximately scalable matrices and the nontrivial behavior of their multipliers. We do not claim an exact positive leading prefactor multiplying the polynomial or exponential rates: the \(O(\sqrt{\log k})\) error on the logarithmic scale permits subpower corrections. No claims about zero prescribed marginals (unless zero rows/columns are removed first), unbounded infinite matrices, or multi-marginal tensors are made.

Own exact source-ID queries (2204.07425 and ESA.2020.76) found no matching existing paper. Direct primary historical/current search found the HHS, Aas and Baradat–Ventre decomposition/limit theorems, the sharp feasible marginal-rate results of QGGU and Wang, the Fitness–Complexity special-rate results, and general implicit-bias literature cited above; no exact general weighted-DAG entry-rate characterization or complete infeasible two-limit rate dichotomy was found. Independent registry and adversarial source review requested before publication.

# Which matroids have a weight-uniform normalized covariance gap?

Blake Stone — 31 December 2026

## Abstract

A sharp normalized covariance inequality for weighted subsets of prescribed cardinality was recently established by Cesari and Colomboni, resolving a conjecture of Anari, Haqi and Ma. We establish the exact structural boundary for extending this kind of inequality from uniform matroids to arbitrary matroids. After removing deterministic coordinates and the null directions corresponding to matroid components, a finite matroid admits a strictly positive lower normalized covariance bound uniformly over its positive external fields if and only if every connected component is a uniform matroid. The statement remains valid when arbitrary fixed strictly positive coefficients are assigned to the bases before applying the external field. For a connected nonuniform matroid a two-level external field on a proper circuit flat makes the smallest positive normalized eigenvalue decay as the reciprocal of the weight ratio. Conversely, every fixed matroid admits a lower bound of this order in terms of the full external weight ratio. The necessity uses the rank geometry of matroid faces, including the simultaneous survival of fluctuating coordinates on both sides of a suitable flat. This is a classification of the normalized covariance property, not a correlated-rounding impossibility theorem.

## 1. Definition and statement

Let \(M\) be any finite matroid on \(E\), with nonempty base family \(\mathcal B\). Fix strictly positive real coefficients \((a_B)_{B\in\mathcal B}\). For a positive external field \(w=(w_i)_{i\in E}\), consider the probability
\[
 \Pr_w(B)=\frac{a_B\prod_{i\in B}w_i}{\sum_{A\in\mathcal B}a_A\prod_{i\in A}w_i}
 \qquad(B\in\mathcal B).
\]
The ordinary external-field law has all \(a_B=1\). Write \(X_i=1_{\{i\in B\}}\), \(\Sigma=\operatorname{Cov}(X)\), \(v_i=\operatorname{Var}(X_i)\), and \(D=\operatorname{diag}(v)\). All these quantities depend on \(w\), with the coefficients fixed. Loops and coloops are deterministic, and no other coordinates are deterministic, since the law has full base support.

Let \(\mathcal C\) be the connected-component partition of \(M\), with singleton loops and coloops included. The sum of the coordinates on each component is its rank and is deterministic. For \(z\in\mathbb R^E\) define
\[
 Q_D(z)=\sum_{C\in\mathcal C}\inf_{b\in\mathbb R}\sum_{i\in C}
          v_i(z_i-b)^2.
 \tag{1}
\]
Singleton deterministic components contribute zero. On any other component \(C\), put \(V_C=\sum_{i\in C}v_i>0\). Its contribution in (1) is exactly
\[
 \sum_{i\in C}v_i z_i^2-
       \frac{(\sum_{i\in C}v_i z_i)^2}{V_C}.
\]
No ratio \(0/0\) is used.

Define the normalized covariance gap as
\[
 \lambda(M,a,w)=\inf_{Q_D(z)>0}\frac{z^{\mathsf T}\Sigma z}{Q_D(z)}.
 \tag{2}
\]
If all coordinates are deterministic we interpret this gap as \(+\infty\), so statements about a lower bound are vacuous. Otherwise this is the smallest positive eigenvalue of \(D^{-1/2}\Sigma D^{-1/2}\) on the nondeterministic coordinates; the kernel assertion is proved below. Equivalently it is the optimal constant in \(\Sigma\succeq \lambda Q_D\), interpreting the right side as a quadratic form.

Let \(b_M=|\mathcal B|\), \(a_-=\min_B a_B>0\), \(a_+=\max_B a_B\), \(n=|E|\), and \(W=\max_i w_i/\min_i w_i\) for nonempty \(E\).

**Theorem.**

1. For every finite matroid \(M\) and every fixed strictly positive coefficient array \(a\),
\[
 \inf_{w_i>0}\lambda(M,a,w)>0
 \quad\Longleftrightarrow\quad
 M\text{ is a direct sum of uniform matroids}.
 \tag{3}
\]
This includes singleton loops and coloops as uniform rank-zero and full-rank singleton summands. In the affirmative case \(\lambda(M,a,w)\ge a_-/a_+\) for every \(w\), in particular \(\lambda\ge1\) for the ordinary external-field law. The coefficient \(1\) for ordinary uniform-matroid laws is the sharp theorem of Cesari–Colomboni, not a new result here.

2. For every \(M\) with at least one nondeterministic coordinate (hence \(n\ge2\)), all strictly positive \(a,w\) satisfy
\[
 \lambda(M,a,w)\ge
 \frac{8a_-}{a_+b_M^2(n-1)^2W}.
 \tag{4}
\]
The constant is not optimized. In particular the reciprocal order in the external-field ratio is sufficient for every finite matroid.

3. If \(M\) is connected and nonuniform, there exists a nonempty proper flat \(F\subsetneq E\), depending only on \(M\), such that the field
\[
 w_i(T)=T\quad(i\in F),\qquad w_i(T)=1\quad(i\notin F),\qquad T\ge1
 \tag{5}
\]
satisfies
\[
 \lambda(M,a,w(T))=\Theta_{M,a}(T^{-1})
 \quad(T\to\infty).
 \tag{6}
\]
Thus the order in (4) cannot be improved to a uniform positive bound, or even to a uniform \(o(T)\) inverse bound, on any fixed connected nonuniform matroid. The same conclusion on the normalized gap holds for an arbitrary matroid having a nonuniform connected component by applying the field only to a flat of that component. The latter assertion does not require the fixed coefficients to factor over components.

The result applies to all finite matroids, with no representability, negative-association, or real-stability hypothesis. For nonuniform matroids the covariance need not be a graph Laplacian with nonnegative edge weights; the definition (2) uses its actual positive semidefinite covariance matrix, not such a Laplacian assumption.

## 2. Fundamental exchange graph and exact kernel

Fix any base \(B_0\). Define its fundamental exchange graph \(G_{B_0}\) on \(E\): it has an edge between \(i\in B_0\) and \(j\notin B_0\) precisely when \(B_0-i+j\) is a base. We recall and justify the fact that its connected components are exactly the matroid components, including isolated loops and coloops.

An exchange edge \(ij\) places \(i,j\) in a common matroid component: if \(j\notin B_0\) is not a loop, then \(B_0+j\) has a unique fundamental circuit, and \(B_0-i+j\) is a base exactly for the elements \(i\in B_0\) of that circuit. Thus every graph component lies in a matroid component.

Conversely, let \(S\) be a component of \(G_{B_0}\). Every \(j\in S\setminus B_0\) is in the closure of \(S\cap B_0\): this is immediate for a loop, and otherwise follows from its fundamental circuit, whose other elements are all graph neighbors in \(S\cap B_0\). A loop is itself a singleton graph component, so the assertion also holds if \(S\cap B_0=\varnothing\). The set \(S\cap B_0\) is independent, hence \(r_M(S)=|S\cap B_0|\). Summing over graph components gives \(\sum_S r_M(S)=r_M(E)\). This rank additivity forces the matroid to be the direct sum of its restrictions to these sets. Here is an explicit justification of that standard rank criterion: choose a basis of each restriction. Their union spans each restriction, hence the whole ground set, and has cardinality exactly \(r_M(E)\); consequently it is a basis. Any independent set in each restriction can be extended to such a basis, so the independent sets factor as a direct sum. Thus distinct graph components cannot lie in a single matroid component. This proves the claimed equality of partitions.

A vector \(z\) has zero variance of \(z^{\mathsf T}X\) if and only if its value on every base is constant, because every base has positive probability. In that case comparison of \(B_0\) with every neighbor \(B_0-i+j\) implies \(z_i=z_j\) on every edge of \(G_{B_0}\). Hence \(z\) is constant on each matroid component. Conversely every such \(z\) has constant value on the bases because each base contains exactly \(r_M(C)\) elements of component \(C\). This establishes
\[
 \ker\Sigma=\operatorname{span}\{1_C:C\in\mathcal C\}.
 \tag{7}
\]
The same characterization holds for the zero set of \(Q_D\), since each nonsingleton connected component has no loops or coloops and therefore \(v_i>0\) throughout it; deterministic singleton coordinates are unrestricted.

Both numerator and denominator in (2) are unchanged by addition of componentwise constants. Choose the unique representative with \(\sum_{i\in C}v_i z_i=0\) on each nondeterministic component, omitting deterministic singleton coordinates entirely. Then \(Q_D(z)=z^{\mathsf T}Dz\). The vector \(D^{1/2}z\) is orthogonal to the kernel vectors \(D^{1/2}1_C\) of the normalized covariance matrix. This proves the spectral interpretation of (2) by the ordinary Rayleigh minimum principle, including the precise weighted rather than Euclidean centering.

## 3. General weight-ratio lower bound

Choose \(B_0\) maximizing \(\Pr_w(B)\); let its probability be \(p_0\). Since probabilities sum to one, \(p_0\ge1/b_M\). For every exchange edge \(ij\) of \(G_{B_0}\), oriented with \(i\in B_0\), \(j\notin B_0\), the neighbor \(B'=B_0-i+j\) has probability
\[
 \frac{p_{B'}}{p_0}=\frac{a_{B'}}{a_{B_0}}\frac{w_j}{w_i}
 \ge\frac{a_-}{a_+W}.
\]
Different exchange edges give different neighbor bases. Using two independent base draws, the exact variance identity is
\[
 z^{\mathsf T}\Sigma z=\frac12\sum_{B,B'\in\mathcal B}
       p_Bp_{B'}\bigl(z^{\mathsf T}(1_B-1_{B'})\bigr)^2.
\]
Retaining only the unordered pairs formed by \(B_0\) and its exchange neighbors gives
\[
 z^{\mathsf T}\Sigma z
 \ge \frac{a_-}{a_+b_M^2W}\sum_{ij\in E(G_{B_0})}(z_i-z_j)^2.
 \tag{8}
\]

For any graph component \(C\) of size \(m_C\ge2\), put \(\overline z_C=m_C^{-1}\sum_{i\in C}z_i\). The elementary connected-graph bound
\[
 \sum_{ij\in E(G_{B_0}|_C)}(z_i-z_j)^2
 \ge\frac{2}{(m_C-1)^2}\sum_{i\in C}(z_i-\overline z_C)^2
 \tag{9}
\]
follows directly by choosing a simple path of length at most \(m_C-1\) for each vertex pair. By Cauchy–Schwarz, the squared difference for each pair is at most \((m_C-1)\) times the sum of all squared edge differences in the component. Sum over the \(\binom{m_C}{2}\) pairs and use the exact identity \(\sum_{i<j\in C}(z_i-z_j)^2=m_C\sum_{i\in C}(z_i-\overline z_C)^2\). Singleton components contribute zero. Since \(m_C\le n\) and \(v_i\le1/4\), (1) gives
\[
 Q_D(z)\le \frac14\sum_C\sum_{i\in C}(z_i-\overline z_C)^2.
 \tag{10}
\]
Combining (8), (9), and (10) proves (4). This proof uses the global maximum-probability base, not a maximizer in a randomly selected restriction. It does not assume that the law factors across the components.

## 4. Sufficiency of uniform connected components

Assume that \(M\) is a direct sum of uniform matroids. First take all base coefficients equal to one and denote the corresponding field law by \(P\). The distribution of the base factors over the matroid components, because the external-field weights factor and the base family itself is a Cartesian product. A nondeterministic component of size \(d\) and rank \(m\) has \(1\le m\le d-1\), and its distribution is exactly
\[
 P(S)=\frac{\prod_{i\in S}w_i}{e_m(w_C)}
 \qquad(|S|=m,\ S\subseteq C).
\]
Theorem 1.1 of Cesari and Colomboni, *Sharp Normalized Covariance Bounds and Constant-Stretch Correlated Sampling on the Hypersimplex*, arXiv:2607.13990v2, directly proves for this law \(\Sigma_C\succeq D_C-v_Cv_C^{\mathsf T}/V_C\). This is the coefficient-one normalized covariance inequality answering Anari–Haqi–Ma's Conjecture 3. We use it as an established input. Summing these component inequalities and using the product covariance (\(\Sigma_{C,C'}=0\) for \(C\ne C'\)) proves
\[
 \operatorname{Var}_P(z^{\mathsf T}X)\ge Q_{D_P}(z).
 \tag{11}
\]

Now restore arbitrary positive coefficients \(a_B\) and denote the actual law by \(R\). On the finite base family,
\[
 \frac{dR}{dP}(B)=a_B/\mathbb E_P a_B,
\]
which lies between \(c=a_-/\mathbb E_Pa_B\) and \(C=a_+/\mathbb E_Pa_B\). For any real random variable \(Y\) on the base family, its variance is \(\inf_u\mathbb E[(Y-u)^2]\), with the infimum over constants \(u\). The density comparison therefore gives
\[
 c\operatorname{Var}_P(Y)\le \operatorname{Var}_R(Y)
          \le C\operatorname{Var}_P(Y).
\]
In particular \(v_{i,R}\le C v_{i,P}\) for every coordinate, whence \(Q_{D_R}(z)\le C Q_{D_P}(z)\) by minimizing over componentwise constants in (1). Applying (11) yields
\[
 \operatorname{Var}_R(z^{\mathsf T}X)
 \ge c\operatorname{Var}_P(z^{\mathsf T}X)
 \ge c Q_{D_P}(z)\ge(c/C)Q_{D_R}(z).
\]
Thus \(\lambda\ge a_-/a_+\), even though the coefficient-weighted distribution need not factor across the components. This proves the affirmative direction of (3).

## 5. A proper circuit flat in every connected nonuniform matroid

Suppose \(M\) is connected and nonuniform, with rank \(r\) and ground set \(E\). It is necessarily nonsingleton, loopless and coloopless. Since \(M\) is not the uniform rank-\(r\) matroid, there is a dependent \(r\)-element set, containing a circuit \(C_0\) of size at most \(r\). The circuit has size at least two by looplessness. Set
\[
 F=\operatorname{cl}_M(C_0).
\]
It is a nonempty proper flat with \(1\le r_M(F)=|C_0|-1<r\).

The restriction \(M|F\) has at least one nondeterministic coordinate under any strictly positive base law: for \(e\in C_0\), the singleton \(\{e\}\) is independent and extends to a basis containing \(e\); the independent set \(C_0\setminus\{e\}\) is already a basis of \(F\), omitting \(e\).

The contraction \(M/F\) on \(E\setminus F\) has positive rank, and is loopless because \(F\) is a flat. It too has a nondeterministic coordinate. Otherwise every element would be a coloop of the contraction, so \(r_M(E)=r_M(F)+|E\setminus F|\). Every basis of \(M\) would then have to contain all elements outside \(F\), contradicting colooplessness in the connected nonsingleton matroid. Thus at least one outside element is a nonloop noncoloop of \(M/F\) and occurs in some of its bases but not others.

The bases \(B\) maximizing \(|B\cap F|\) are exactly those with \(|B\cap F|=r_M(F)\), and are precisely the unions of a basis of \(M|F\) with a basis of \(M/F\). The latter is the standard restriction–contraction basis rule: a basis \(A\) of \(F\) spans \(F\), so for \(S\subseteq E\setminus F\) the rank equality \(r_M(A\cup S)=r_M(F\cup S)=r_M(F)+r_{M/F}(S)\) gives independence and the total base cardinality equivalence. This rule verifies both directions and also exhibits at least one maximizing base.

## 6. Two-level degeneration and sharp rate

Use (5) for the flat from Section 5, with the coefficients \(a_B>0\) fixed. Put \(r_F=r_M(F)\) and \(S(B)=|B\cap F|\). Then
\[
 \Pr_T(B)=\frac{a_B T^{S(B)-r_F}}{\sum_A a_A T^{S(A)-r_F}}.
\]
Since \(S(B)\le r_F\) for each base, the probability tends pointwise to the positive-coefficient law supported on *all* maximizing bases of Section 5. In the ordinary case that limit factors into the uniform laws of restriction and contraction. For arbitrary coefficients it need not factor, but it still has strictly positive mass on every such pair of bases. Consequently the limiting total variances
\[
 V_F^\infty=\lim_{T\to\infty}\sum_{i\in F}v_i,\qquad
 V_{E\setminus F}^\infty=\lim_{T\to\infty}\sum_{i\notin F}v_i
\]
both exist and are strictly positive, by the fluctuating coordinates proved in Section 5.

For the test vector \(z=1_F\), formula (1) for connected \(M\) gives
\[
 Q_D(1_F)=\frac{V_F V_{E\setminus F}}{V_F+V_{E\setminus F}}
 \longrightarrow \frac{V_F^\infty V_{E\setminus F}^\infty}
                         {V_F^\infty+V_{E\setminus F}^\infty}>0.
 \tag{12}
\]
This is equivalent to subtracting the exact varying \(D\)-weighted mean of \(1_F\); it does not confuse Euclidean and normalized orthogonality.

Let \(A_\ell=\sum_{B:r_F-S(B)=\ell}a_B\) for \(\ell\ge0\). The finite normalizer is \(A_0+A_1/T+A_2/T^2+\cdots\), with \(A_0>0\). In fact \(A_1>0\). To see this, take one maximizing base \(B_0\); its connected fundamental exchange graph has an edge crossing the nonempty proper cut \(F,E\setminus F\). The exchange cannot increase \(S(B_0)\), which is already maximum, so its neighboring base has deficit exactly one. That neighbor has positive coefficient. Hence
\[
 \mathbb E_T[r_F-S]=\frac{A_1}{A_0T}+O(T^{-2}),\qquad
 \mathbb E_T[(r_F-S)^2]=\frac{A_1}{A_0T}+O(T^{-2}),
\]
and thus
\[
 \operatorname{Var}_T(S)=\frac{A_1}{A_0T}+O(T^{-2}).
 \tag{13}
\]
All error constants concern this fixed finite matroid and coefficient law. Combining (12), (13), and (2),
\[
 \lambda(M,a,w(T))
 \le\frac{\operatorname{Var}_T(S)}{Q_D(1_F)}
 =\frac1T\left(\frac{A_1}{A_0}
           \left(\frac1{V_F^\infty}+\frac1{V_{E\setminus F}^\infty}\right)
           +o(1)\right).
 \tag{14}
\]
The opposite bound of order \(1/T\) is (4), because the full external weight ratio is exactly \(W=T\). This proves (6). Formula (14) is an exact leading coefficient of the specified *test Rayleigh quotient*; it is not asserted to be the leading coefficient of the smallest eigenvalue itself.

If \(M\) is not connected and has a nonuniform component \(C\), carry out the same construction on \(M|C\) and extend the field by ones on all other components. Full support on the limiting maximum face again follows from positivity of all coefficients: the choice of base in each other component is unrestricted, and the selected component's maximum-face choices are unrestricted. The two variance masses within \(C\) therefore have strictly positive limits by the same argument. For \(z=1_F\), all other components contribute zero to (1); equations (12)–(14) apply unchanged with \(C\setminus F\) replacing \(E\setminus F\). The proof that \(A_1>0\) uses the fundamental graph component \(C\) and is unchanged. The global weight-ratio lower bound (4) still applies, even with nonproduct coefficients. Thus the gap tends to zero at order \(1/T\). Necessity of the direct-sum-of-uniforms criterion follows, completing the theorem.

## 7. What the classification says and does not say

The appropriate lower bound for an arbitrary matroid must use the component-centered quadratic form (1), not the single global centered form \(D-vv^{\mathsf T}/V\), since a disconnected matroid has additional exact null directions. The result distinguishes degeneracy caused by such fixed exact constraints from degeneracy that develops under extreme but strictly positive external weights in a connected nonuniform component.

For a connected nonuniform matroid, any conjectural inequality
\[
 \Sigma\succeq c_M(D-vv^{\mathsf T}/V)
\]
with \(c_M>0\) independent of the positive external field is false, even if \(c_M\) may depend arbitrarily on the entire fixed matroid and the fixed positive coefficients. For a direct sum of uniform components, the componentwise counterpart holds with coefficient one for the ordinary external-field law, and with the positive explicit coefficient \(a_-/a_+\) for every fixed positive-coefficient law.

The equivalent pseudoinverse formulation is also exact. On the nondeterministic coordinates, for \(y\) orthogonal to all component indicator vectors, the bound \(\lambda\ge c\) is equivalent to
\[
 y^{\mathsf T}\Sigma^\dagger y
 \le c^{-1}\sum_i y_i^2/v_i.
\]
Indeed \(D^{-1/2}y\) is orthogonal to all \(D^{1/2}1_C\); inversion on that orthogonal subspace gives the inequality after substituting \(u=D^{1/2}z\) in the linear system \(\Sigma z=y\). Conversely the inverse inequality on the same subspace inverts back to the direct spectral bound. Thus connected nonuniform matroids also obstruct any external-field-independent constant in this full normalized pseudoinverse estimate. We make no assertion that a particular coordinate-pair resistance bound fails, or that alternative correlated-rounding algorithms lack constant stretch.

## References and exact scope

* Nima Anari, Alireza Haqi and Eric Ma, *On Rounding on the Hypersimplex*, arXiv:2606.00996v2, https://arxiv.org/abs/2606.00996, Conjecture 3. Their stated conjecture concerns the uniform-matroid hypersimplex, not arbitrary matroids.
* Tommaso Cesari and Roberto Colomboni, *Sharp Normalized Covariance Bounds and Constant-Stretch Correlated Sampling on the Hypersimplex*, arXiv:2607.13990v2 (8 September 2026), https://arxiv.org/html/2607.13990v2, Theorem 1.1 and Corollary 1.2. The theorem proves coefficient one for *all* positive fixed-rank external-field weights and resolves the source conjecture. Version 1 had a weaker factor-two relaxation; its status is superseded by the actual version 2 theorem. The ordinary uniform-matroid bound is used directly in Section 4, not presented as a new proof or solution here.
* The fundamental circuit, rank-additivity/direct-sum criterion, and restriction–contraction basis rule are standard elementary matroid facts; the instances needed are justified above. The variance identity, comparison of measures, and Rayleigh principle are classical.

The distinct result is the exact all-matroid structural boundary for the positive normalized covariance property, its persistence for arbitrary fixed positive base coefficients, and the matching reciprocal weight-ratio degeneration on every nonuniform connected component. It does not solve the already resolved uniform-matroid conjecture anew, and it does not identify optimal constants for each fixed uniform rank and size.
